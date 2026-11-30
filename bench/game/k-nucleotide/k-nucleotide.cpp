// k-nucleotide: count every k-nucleotide of the third sequence, k = 1 2 3 4 6 12 18.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <iostream>
#include <iterator>
#include <string>
#include <string_view>
#include <unordered_map>
#include <utility>
#include <vector>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

// std::hash<uint64_t> is the identity on libstdc++ and FNV-1a on MSVC; the
// other languages' tables use a multiplicative hash, so this one does too.
struct MulHash {
    std::size_t operator()(std::uint64_t key) const noexcept {
        const std::uint64_t h = key * 0x9E3779B97F4A7C15ull;
        return static_cast<std::size_t>(h ^ (h >> 32));
    }
};

using Counts = std::unordered_map<std::uint64_t, std::uint32_t, MulHash>;

static std::uint64_t code_of(char c) {
    switch (c) {
    case 'A': return 0;
    case 'C': return 1;
    case 'G': return 2;
    default:  return 3;
    }
}

constexpr std::string_view letters = "ACGT";

static Counts count_all(std::string_view seq, int k) {
    Counts counts;
    const std::uint64_t mask = k == 32 ? ~0ull : (1ull << (2 * k)) - 1;
    std::uint64_t key = 0;
    for (int i = 0; i < k - 1; i++)
        key = (key << 2) | code_of(seq[i]);
    for (std::size_t i = k - 1; i < seq.size(); i++) {
        key = ((key << 2) | code_of(seq[i])) & mask;
        ++counts[key];
    }
    return counts;
}

static void write_frequencies(std::string_view seq, int k) {
    const Counts counts = count_all(seq, k);
    std::vector<std::pair<std::uint64_t, std::uint32_t>> entries(counts.begin(), counts.end());
    std::sort(entries.begin(), entries.end(), [](const auto &x, const auto &y) {
        if (x.second != y.second)
            return x.second > y.second;
        return x.first < y.first;
    });
    const std::size_t total = seq.size() - k + 1;
    for (const auto &[key, count] : entries) {
        std::string name(k, ' ');
        for (int j = 0; j < k; j++)
            name[j] = letters[(key >> (2 * (k - 1 - j))) & 3];
        std::printf("%s %.3f\n", name.c_str(), 100.0 * count / total);
    }
    std::printf("\n");
}

static void write_count(std::string_view seq, std::string_view frag) {
    const int k = static_cast<int>(frag.size());
    const Counts counts = count_all(seq, k);
    std::uint64_t key = 0;
    for (char c : frag)
        key = (key << 2) | code_of(c);
    const auto it = counts.find(key);
    const std::uint32_t count = it == counts.end() ? 0 : it->second;
    std::printf("%u\t%.*s\n", count, k, frag.data());
}

int main() {
#ifdef _WIN32
    _setmode(_fileno(stdin), _O_BINARY);
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    std::ios::sync_with_stdio(false);
    std::string in{std::istreambuf_iterator<char>(std::cin), std::istreambuf_iterator<char>()};
    // the sequence after the ">THREE" header line, upper-cased, newlines dropped
    std::size_t i = 0;
    while (in.compare(i, 6, ">THREE") != 0)
        i = in.find('\n', i) + 1;
    i = in.find('\n', i) + 1;
    std::size_t n = 0;
    for (; i < in.size(); i++)
        if (in[i] != '\n')
            in[n++] = static_cast<char>(in[i] & ~0x20);
    in.resize(n);

    write_frequencies(in, 1);
    write_frequencies(in, 2);
    for (std::string_view frag : {"GGT", "GGTA", "GGTATT", "GGTATTTTAATT", "GGTATTTTAATTTATAGT"})
        write_count(in, frag);
    return 0;
}
