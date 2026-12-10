/* V6: what loop distribution alone gives gcc: state in locals (as V1), the pair loop split in
   (a) all 10 pair terms dx, dy, dz, mag into small arrays (they read only x, y, z, which the pair
   loop never writes) and (b) the velocity updates in the original order. gcc's basic-block SLP
   vectorizer is left to vectorize (a) by itself (no explicit vectors). */
#include <stdlib.h>
#include "common.h"
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    double x[N], y[N], z[N], vx[N], vy[N], vz[N], m[N];
    for (int i = 0; i < N; i++) { x[i] = bs[i].x; y[i] = bs[i].y; z[i] = bs[i].z; vx[i] = bs[i].vx; vy[i] = bs[i].vy; vz[i] = bs[i].vz; m[i] = bs[i].mass; }
    static const int PI[10] = {0, 0, 0, 0, 1, 1, 1, 2, 2, 3}, PJ[10] = {1, 2, 3, 4, 2, 3, 4, 3, 4, 4};
    for (long k = 0; k < steps; k++) {
        double DX[10], DY[10], DZ[10], MAG[10];
#pragma GCC unroll 16
        for (int p = 0; p < 10; p++) { DX[p] = x[PI[p]] - x[PJ[p]]; DY[p] = y[PI[p]] - y[PJ[p]]; DZ[p] = z[PI[p]] - z[PJ[p]]; }
#pragma GCC unroll 16
        for (int p = 0; p < 10; p++) { double d2 = DX[p] * DX[p] + DY[p] * DY[p] + DZ[p] * DZ[p]; MAG[p] = dt / (d2 * sqrt(d2)); }
#pragma GCC unroll 16
        for (int p = 0; p < 10; p++) {
            int i = PI[p], j = PJ[p];
            double mi = m[i] * MAG[p], mj = m[j] * MAG[p];
            vx[i] -= DX[p] * mj; vy[i] -= DY[p] * mj; vz[i] -= DZ[p] * mj;
            vx[j] += DX[p] * mi; vy[j] += DY[p] * mi; vz[j] += DZ[p] * mi;
        }
#pragma GCC unroll 8
        for (int i = 0; i < N; i++) { x[i] += dt * vx[i]; y[i] += dt * vy[i]; z[i] += dt * vz[i]; }
    }
    for (int i = 0; i < N; i++) { bs[i].x = x[i]; bs[i].y = y[i]; bs[i].z = z[i]; bs[i].vx = vx[i]; bs[i].vy = vy[i]; bs[i].vz = vz[i]; }
}
