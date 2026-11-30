// n-body: integrate the orbits of the Jovian planets.
#include <array>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <numbers>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

constexpr double PI = std::numbers::pi;
constexpr double SOLAR_MASS = 4 * PI * PI;
constexpr double DAYS_PER_YEAR = 365.24;

struct Body {
    double x, y, z, vx, vy, vz, mass;
};

class System {
public:
    void advance(double dt) {
        for (std::size_t i = 0; i < bodies_.size(); i++) {
            Body &b = bodies_[i];
            for (std::size_t j = i + 1; j < bodies_.size(); j++) {
                Body &c = bodies_[j];
                const double dx = b.x - c.x, dy = b.y - c.y, dz = b.z - c.z;
                const double d2 = dx * dx + dy * dy + dz * dz;
                const double mag = dt / (d2 * std::sqrt(d2));
                const double bm = b.mass * mag, cm = c.mass * mag;
                b.vx -= dx * cm;
                b.vy -= dy * cm;
                b.vz -= dz * cm;
                c.vx += dx * bm;
                c.vy += dy * bm;
                c.vz += dz * bm;
            }
        }
        for (Body &b : bodies_) {
            b.x += dt * b.vx;
            b.y += dt * b.vy;
            b.z += dt * b.vz;
        }
    }

    double energy() const {
        double e = 0.0;
        for (std::size_t i = 0; i < bodies_.size(); i++) {
            const Body &b = bodies_[i];
            e += 0.5 * b.mass * (b.vx * b.vx + b.vy * b.vy + b.vz * b.vz);
            for (std::size_t j = i + 1; j < bodies_.size(); j++) {
                const Body &c = bodies_[j];
                const double dx = b.x - c.x, dy = b.y - c.y, dz = b.z - c.z;
                e -= (b.mass * c.mass) / std::sqrt(dx * dx + dy * dy + dz * dz);
            }
        }
        return e;
    }

    void offset_momentum() {
        double px = 0.0, py = 0.0, pz = 0.0;
        for (const Body &b : bodies_) {
            px += b.vx * b.mass;
            py += b.vy * b.mass;
            pz += b.vz * b.mass;
        }
        bodies_[0].vx = -px / SOLAR_MASS;
        bodies_[0].vy = -py / SOLAR_MASS;
        bodies_[0].vz = -pz / SOLAR_MASS;
    }

private:
    std::array<Body, 5> bodies_{{
        {0, 0, 0, 0, 0, 0, SOLAR_MASS},
        {4.84143144246472090e+00, -1.16032004402742839e+00, -1.03622044471123109e-01,
         1.66007664274403694e-03 * DAYS_PER_YEAR, 7.69901118419740425e-03 * DAYS_PER_YEAR,
         -6.90460016972063023e-05 * DAYS_PER_YEAR, 9.54791938424326609e-04 * SOLAR_MASS},
        {8.34336671824457987e+00, 4.12479856412430479e+00, -4.03523417114321381e-01,
         -2.76742510726862411e-03 * DAYS_PER_YEAR, 4.99852801234917238e-03 * DAYS_PER_YEAR,
         2.30417297573763929e-05 * DAYS_PER_YEAR, 2.85885980666130812e-04 * SOLAR_MASS},
        {1.28943695621391310e+01, -1.51111514016986312e+01, -2.23307578892655734e-01,
         2.96460137564761618e-03 * DAYS_PER_YEAR, 2.37847173959480950e-03 * DAYS_PER_YEAR,
         -2.96589568540237556e-05 * DAYS_PER_YEAR, 4.36624404335156298e-05 * SOLAR_MASS},
        {1.53796971148509165e+01, -2.59193146099879641e+01, 1.79258772950371181e-01,
         2.68067772490389322e-03 * DAYS_PER_YEAR, 1.62824170038242295e-03 * DAYS_PER_YEAR,
         -9.51592254519715870e-05 * DAYS_PER_YEAR, 5.15138902046611451e-05 * SOLAR_MASS},
    }};
};

int main(int argc, char **argv) {
#ifdef _WIN32
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    const int n = argc > 1 ? std::atoi(argv[1]) : 1000;
    System system;
    system.offset_momentum();
    std::printf("%.9f\n", system.energy());
    for (int i = 0; i < n; i++)
        system.advance(0.01);
    std::printf("%.9f\n", system.energy());
    return 0;
}
