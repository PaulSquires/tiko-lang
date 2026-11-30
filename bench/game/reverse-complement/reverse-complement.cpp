// reverse-complement: write the reverse complement of each DNA sequence.
#include <array>
#include <cstdio>
#include <iostream>
#include <iterator>
#include <numeric>
#include <string>
#include <string_view>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

constexpr std::size_t LINE = 60;

class Complement {
public:
    Complement() {
        std::iota(table_.begin(), table_.end(), 0);
        constexpr std::string_view from = "ACBDGHKMNSRUTWVYacbdghkmnsrutwvy";
        constexpr std::string_view to = "TGVHCDMKNSYAAWBRTGVHCDMKNSYAAWBR";
        for (std::size_t i = 0; i < from.size(); i++)
            table_[static_cast<unsigned char>(from[i])] = to[i];
    }

    char operator()(char c) const { return table_[static_cast<unsigned char>(c)]; }

private:
    std::array<char, 256> table_{};
};

int main() {
#ifdef _WIN32
    _setmode(_fileno(stdin), _O_BINARY);
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    std::ios::sync_with_stdio(false);
    const Complement comp;
    const std::string in{std::istreambuf_iterator<char>(std::cin), std::istreambuf_iterator<char>()};
    const std::size_t len = in.size();
    std::string seq, out;
    seq.reserve(len);
    out.reserve(len + len / LINE + 2);
    std::size_t i = 0;
    while (i < len) {
        // header line, copied as is
        const std::size_t start = i;
        while (i < len && in[i] != '\n')
            i++;
        out.append(in, start, i - start);
        out += '\n';
        i++;
        // sequence lines up to the next header, newlines dropped
        seq.clear();
        while (i < len && in[i] != '>') {
            if (in[i] != '\n')
                seq += in[i];
            i++;
        }
        // reversed and complemented, LINE to a line
        std::size_t col = 0;
        for (auto it = seq.rbegin(); it != seq.rend(); ++it) {
            out += comp(*it);
            if (++col == LINE) {
                out += '\n';
                col = 0;
            }
        }
        if (col > 0)
            out += '\n';
    }
    std::fwrite(out.data(), 1, out.size(), stdout);
    return 0;
}
