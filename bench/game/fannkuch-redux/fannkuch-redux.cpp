// fannkuch-redux: the most pancake flips over all permutations of 0..n-1.
#include <algorithm>
#include <array>
#include <cstdio>
#include <cstdlib>
#include <numeric>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

struct Result {
    int checksum;
    int max_flips;
};

static Result fannkuch(int n) {
    std::array<int, 16> perm{}, perm1{}, count{};
    int max_flips = 0, perm_count = 0, checksum = 0, r = n;
    std::iota(perm1.begin(), perm1.begin() + n, 0);
    for (;;) {
        while (r != 1) {
            count[r - 1] = r;
            r--;
        }
        perm = perm1;
        int flips = 0;
        for (int k; (k = perm[0]) != 0; flips++)
            std::reverse(perm.begin(), perm.begin() + k + 1);
        max_flips = std::max(max_flips, flips);
        checksum += perm_count % 2 == 0 ? flips : -flips;
        for (;;) {
            if (r == n)
                return {checksum, max_flips};
            std::rotate(perm1.begin(), perm1.begin() + 1, perm1.begin() + r + 1);
            if (--count[r] > 0)
                break;
            r++;
        }
        perm_count++;
    }
}

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    const int n = argc > 1 ? std::atoi(argv[1]) : 7;
    const auto [checksum, max_flips] = fannkuch(n);
    std::printf("%d\nPfannkuchen(%d) = %d\n", checksum, n, max_flips);
    return 0;
}
