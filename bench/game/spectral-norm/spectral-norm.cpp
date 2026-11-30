// spectral-norm: the spectral norm of an infinite matrix, by the power method.
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

using Vec = std::vector<double>;

static double a(int i, int j) {
    return 1.0 / ((i + j) * (i + j + 1) / 2 + i + 1);
}

static void mult_av(const Vec &v, Vec &av) {
    const int n = static_cast<int>(v.size());
    for (int i = 0; i < n; i++) {
        double sum = 0.0;
        for (int j = 0; j < n; j++)
            sum += a(i, j) * v[j];
        av[i] = sum;
    }
}

static void mult_atv(const Vec &v, Vec &atv) {
    const int n = static_cast<int>(v.size());
    for (int i = 0; i < n; i++) {
        double sum = 0.0;
        for (int j = 0; j < n; j++)
            sum += a(j, i) * v[j];
        atv[i] = sum;
    }
}

static void mult_atav(const Vec &v, Vec &atav, Vec &tmp) {
    mult_av(v, tmp);
    mult_atv(tmp, atav);
}

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    const int n = argc > 1 ? std::atoi(argv[1]) : 100;
    Vec u(n, 1.0), v(n), tmp(n);
    for (int i = 0; i < 10; i++) {
        mult_atav(u, v, tmp);
        mult_atav(v, u, tmp);
    }
    double vbv = 0.0, vv = 0.0;
    for (int i = 0; i < n; i++) {
        vbv += u[i] * v[i];
        vv += v[i] * v[i];
    }
    std::printf("%.9f\n", std::sqrt(vbv / vv));
    return 0;
}
