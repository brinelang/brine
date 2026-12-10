/* V9: plain loop vectorization of the inner j loop, for any n (no specialization, state in
   the AoS array as brine has it). For each i: lanes = W consecutive j's (the last vector padded
   by repeating j = n-1, pure lanes only). Per lane the same IEEE ops as the scalar code:
     S1  dx..mag, mi, mj                      (vector; reads x, y, z, mass, never written here)
     S2b bs[j].v += d*mi                      (vector over distinct j's: gather / add / scatter)
     S2a bs[i].v -= d*mj                      (an ordered fold-left reduction over j, scalar)
   Legal because S2a writes body i, S2b bodies j > i, S1 reads no velocity. */
#include <stdlib.h>
#include "common.h"
#ifndef W
#define W 8
#endif
typedef double v __attribute__((vector_size(8 * W)));
static inline v SQ(v a) { v r; for (int l = 0; l < W; l++) r[l] = __builtin_sqrt(a[l]); return r; }
static void __attribute__((noinline)) advance(Body *bs, int n, double dt) {
    for (int i = 0; i < n; i++) {
        const double xi = bs[i].x, yi = bs[i].y, zi = bs[i].z, mi_ = bs[i].mass;
        for (int j0 = i + 1; j0 < n; j0 += W) {
            int cnt = n - j0 < W ? n - j0 : W;
            v xj, yj, zj, mj_, dtv;
            for (int l = 0; l < W; l++) { int j = j0 + (l < cnt ? l : cnt - 1); xj[l] = bs[j].x; yj[l] = bs[j].y; zj[l] = bs[j].z; mj_[l] = bs[j].mass; dtv[l] = dt; }
            v dx = xi - xj, dy = yi - yj, dz = zi - zj;
            v d2 = dx * dx + dy * dy + dz * dz;
            v mag = dtv / (d2 * SQ(d2));
            v mi = mi_ * mag, mj = mj_ * mag;
            v tix = dx * mj, tiy = dy * mj, tiz = dz * mj;
            v tjx = dx * mi, tjy = dy * mi, tjz = dz * mi;
            double vxi = bs[i].vx, vyi = bs[i].vy, vzi = bs[i].vz;
            for (int l = 0; l < cnt; l++) { vxi -= tix[l]; vyi -= tiy[l]; vzi -= tiz[l]; }
            bs[i].vx = vxi; bs[i].vy = vyi; bs[i].vz = vzi;
            for (int l = 0; l < cnt; l++) { int j = j0 + l; bs[j].vx += tjx[l]; bs[j].vy += tjy[l]; bs[j].vz += tjz[l]; }
        }
    }
    for (int i = 0; i < n; i++) { bs[i].x += dt * bs[i].vx; bs[i].y += dt * bs[i].vy; bs[i].z += dt * bs[i].vz; }
}
static int nb = N;
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) { for (long k = 0; k < steps; k++) advance(bs, nb, dt); }
