/* the reference: bench/nbody.c's advance */
#include <stdlib.h>
#include "common.h"
static void advance(Body *bs, double dt) {
    for (int i = 0; i < N; i++) {
        for (int j = i + 1; j < N; j++) {
            double dx = bs[i].x - bs[j].x, dy = bs[i].y - bs[j].y, dz = bs[i].z - bs[j].z;
            double d2 = dx * dx + dy * dy + dz * dz;
            double mag = dt / (d2 * sqrt(d2));
            double mi = bs[i].mass * mag, mj = bs[j].mass * mag;
            bs[i].vx -= dx * mj; bs[i].vy -= dy * mj; bs[i].vz -= dz * mj;
            bs[j].vx += dx * mi; bs[j].vy += dy * mi; bs[j].vz += dz * mi;
        }
    }
    for (int i = 0; i < N; i++) { bs[i].x += dt * bs[i].vx; bs[i].y += dt * bs[i].vy; bs[i].z += dt * bs[i].vz; }
}
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) { for (long k = 0; k < steps; k++) advance(bs, dt); }
