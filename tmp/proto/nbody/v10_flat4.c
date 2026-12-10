/* V10: for any n: the pair loop distributed; (a) the triangular (i, j) space flattened into
   pairs p and vectorized densely, W pairs per vector (positions gathered from the AoS array),
   terms written to stack arrays; (b) the velocity updates in the original order, scalar. */
#include <stdlib.h>
#include "common.h"
#ifndef W
#define W 4
#endif
typedef double v __attribute__((vector_size(8 * W)));
static inline v SQ(v a) { v r; for (int l = 0; l < W; l++) r[l] = __builtin_sqrt(a[l]); return r; }
#define MAXP 64
static void __attribute__((noinline)) advance(Body *bs, int n, double dt) {
    int np = n * (n - 1) / 2;
    if (np > MAXP) abort();
    _Alignas(64) double DX[MAXP + W], DY[MAXP + W], DZ[MAXP + W], MAG[MAXP + W];
    int PI[MAXP + W], PJ[MAXP + W];
    int p = 0;
    for (int i = 0; i < n; i++) for (int j = i + 1; j < n; j++) { PI[p] = i; PJ[p] = j; p++; }
    for (; p < np + W; p++) { PI[p] = 0; PJ[p] = n - 1; }
    v dtv; for (int l = 0; l < W; l++) dtv[l] = dt;
    for (int p0 = 0; p0 < np; p0 += W) {
        v xi, yi, zi, xj, yj, zj;
        for (int l = 0; l < W; l++) { const Body *a = &bs[PI[p0 + l]], *b = &bs[PJ[p0 + l]]; xi[l] = a->x; yi[l] = a->y; zi[l] = a->z; xj[l] = b->x; yj[l] = b->y; zj[l] = b->z; }
        v dx = xi - xj, dy = yi - yj, dz = zi - zj;
        v d2 = dx * dx + dy * dy + dz * dz;
        v mag = dtv / (d2 * SQ(d2));
        __builtin_memcpy(&DX[p0], &dx, sizeof dx); __builtin_memcpy(&DY[p0], &dy, sizeof dy); __builtin_memcpy(&DZ[p0], &dz, sizeof dz); __builtin_memcpy(&MAG[p0], &mag, sizeof mag);
    }
    p = 0;
    for (int i = 0; i < n; i++) {
        for (int j = i + 1; j < n; j++, p++) {
            double mi = bs[i].mass * MAG[p], mj = bs[j].mass * MAG[p];
            bs[i].vx -= DX[p] * mj; bs[i].vy -= DY[p] * mj; bs[i].vz -= DZ[p] * mj;
            bs[j].vx += DX[p] * mi; bs[j].vy += DY[p] * mi; bs[j].vz += DZ[p] * mi;
        }
    }
    for (int i = 0; i < n; i++) { bs[i].x += dt * bs[i].vx; bs[i].y += dt * bs[i].vy; bs[i].z += dt * bs[i].vz; }
}
static int nb = N;
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) { for (long k = 0; k < steps; k++) advance(bs, nb, dt); }
