// fasta: generate DNA sequences by copying and by weighted random selection.
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <string>
#include <string_view>
#include <vector>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

constexpr int LINE = 60;

constexpr std::string_view alu =
    "GGCCGGGCGCGGTGGCTCACGCCTGTAATCCCAGCACTTTGG"
    "GAGGCCGAGGCGGGCGGATCACCTGAGGTCAGGAGTTCGAGA"
    "CCAGCCTGGCCAACATGGTGAAACCCCGTCTCTACTAAAAAT"
    "ACAAAAATTAGCCGGGCGTGGTGGCGCGCGCCTGTAATCCCA"
    "GCTACTCGGGAGGCTGAGGCAGGAGAATCGCTTGAACCCGGG"
    "AGGCGGAGGTTGCAGTGAGCCGAGATCGCGCCACTGCACTCC"
    "AGCCTGGGCGACAGAGCGAGACTCCGTCTCAAAAA";

struct Freq {
    char c;
    double p;
};

const std::vector<Freq> iub = {
    {'a', 0.27}, {'c', 0.12}, {'g', 0.12}, {'t', 0.27},
    {'B', 0.02}, {'D', 0.02}, {'H', 0.02}, {'K', 0.02},
    {'M', 0.02}, {'N', 0.02}, {'R', 0.02}, {'S', 0.02},
    {'V', 0.02}, {'W', 0.02}, {'Y', 0.02},
};

const std::vector<Freq> homosapiens = {
    {'a', 0.3029549426680}, {'c', 0.1979883004921},
    {'g', 0.1975473066391}, {'t', 0.3015094502008},
};

class Random {
public:
    double next() {
        seed_ = (seed_ * IA + IC) % IM;
        return 1.0 * seed_ / IM;
    }

private:
    static constexpr int IM = 139968, IA = 3877, IC = 29573;
    int seed_ = 42;
};

static void write_line(const std::string &line) {
    std::fwrite(line.data(), 1, line.size(), stdout);
}

static void repeat_fasta(std::string_view s, int n) {
    const int len = static_cast<int>(s.size());
    std::string doubled(s);
    doubled += s.substr(0, LINE);
    std::string line;
    line.reserve(LINE + 1);
    int pos = 0;
    while (n > 0) {
        const int count = std::min(n, LINE);
        line.assign(doubled, pos, count);
        line += '\n';
        write_line(line);
        pos += count;
        if (pos > len)
            pos -= len;
        n -= count;
    }
}

static void random_fasta(Random &rng, const std::vector<Freq> &table, int n) {
    std::vector<double> cum;
    cum.reserve(table.size());
    double p = 0.0;
    for (const Freq &f : table) {
        p += f.p;
        cum.push_back(p);
    }
    const int last = static_cast<int>(table.size()) - 1;
    std::string line;
    line.reserve(LINE + 1);
    while (n > 0) {
        const int count = std::min(n, LINE);
        line.clear();
        for (int i = 0; i < count; i++) {
            const double r = rng.next();
            int j = 0;
            while (j < last && r >= cum[j])
                j++;
            line += table[j].c;
        }
        line += '\n';
        write_line(line);
        n -= count;
    }
}

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    std::setvbuf(stdout, nullptr, _IOFBF, 1 << 16);
    const int n = argc > 1 ? std::atoi(argv[1]) : 1000;
    Random rng;
    std::fputs(">ONE Homo sapiens alu\n", stdout);
    repeat_fasta(alu, n * 2);
    std::fputs(">TWO IUB ambiguity codes\n", stdout);
    random_fasta(rng, iub, n * 3);
    std::fputs(">THREE Homo sapiens frequency\n", stdout);
    random_fasta(rng, homosapiens, n * 5);
    return 0;
}
