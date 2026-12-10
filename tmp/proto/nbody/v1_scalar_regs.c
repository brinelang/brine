/* V1: length specialized to 5, advance inlined into the step loop, every field in a local
   (scalar replacement across the whole loop); same scalar ops in the same order. */
#include <stdlib.h>
#include "common.h"
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    double x[N], y[N], z[N], vx[N], vy[N], vz[N], m[N];
    for (int i = 0; i < N; i++) { x[i] = bs[i].x; y[i] = bs[i].y; z[i] = bs[i].z; vx[i] = bs[i].vx; vy[i] = bs[i].vy; vz[i] = bs[i].vz; m[i] = bs[i].mass; }
    for (long k = 0; k < steps; k++) {
#pragma GCC unroll 8
        for (int i = 0; i < N; i++) {
#pragma GCC unroll 8
            for (int j = i + 1; j < N; j++) {
                double dx = x[i] - x[j], dy = y[i] - y[j], dz = z[i] - z[j];
                double d2 = dx * dx + dy * dy + dz * dz;
                double mag = dt / (d2 * sqrt(d2));
                double mi = m[i] * mag, mj = m[j] * mag;
                vx[i] -= dx * mj; vy[i] -= dy * mj; vz[i] -= dz * mj;
                vx[j] += dx * mi; vy[j] += dy * mi; vz[j] += dz * mi;
            }
        }
#pragma GCC unroll 8
        for (int i = 0; i < N; i++) { x[i] += dt * vx[i]; y[i] += dt * vy[i]; z[i] += dt * vz[i]; }
    }
    for (int i = 0; i < N; i++) { bs[i].x = x[i]; bs[i].y = y[i]; bs[i].z = z[i]; bs[i].vx = vx[i]; bs[i].vy = vy[i]; bs[i].vz = vz[i]; }
}
