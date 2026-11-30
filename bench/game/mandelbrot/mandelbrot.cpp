// mandelbrot: the Mandelbrot set as a 1-bit portable bitmap.
#include <cstdio>
#include <cstdlib>
#include <vector>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    const int n = argc > 1 ? std::atoi(argv[1]) : 200;
    const int w = n, h = n;
    const int row_bytes = (w + 7) / 8;
    std::vector<unsigned char> out;
    out.reserve(static_cast<std::size_t>(row_bytes) * h);
    for (int y = 0; y < h; y++) {
        const double ci = 2.0 * y / h - 1.0;
        int byte = 0, bits = 0;
        for (int x = 0; x < w; x++) {
            const double cr = 2.0 * x / w - 1.5;
            double zr = 0.0, zi = 0.0, tr = 0.0, ti = 0.0;
            int i = 0;
            while (i < 50 && tr + ti <= 4.0) {
                zi = (zr + zr) * zi + ci;
                zr = tr - ti + cr;
                tr = zr * zr;
                ti = zi * zi;
                i++;
            }
            byte = (byte << 1) | (tr + ti <= 4.0);
            if (++bits == 8) {
                out.push_back(static_cast<unsigned char>(byte));
                byte = 0;
                bits = 0;
            }
        }
        if (bits)
            out.push_back(static_cast<unsigned char>(byte << (8 - bits)));
    }
    std::printf("P4\n%d %d\n", w, h);
    std::fwrite(out.data(), 1, out.size(), stdout);
    return 0;
}
