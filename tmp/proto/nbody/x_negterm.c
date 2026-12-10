/* V3: as V2, but the second pair group (p8, p9) is also an 8-lane vector (lanes repeat p8,p9),
   so nothing goes through memory: a divider op costs the same at any width. */
#include <stdlib.h>
#include "common.h"
typedef double v8 __attribute__((vector_size(64)));
typedef long long m8 __attribute__((vector_size(64)));
static inline v8 sq8(v8 a) { v8 r; for (int l = 0; l < 8; l++) r[l] = __builtin_sqrt(a[l]); return r; }
static inline v8 addsub(m8 add, v8 a, v8 b) { m8 p = (m8)(a + b), q = (m8)(a - b); return (v8)((p & add) | (q & ~add)); }
#define SH(a, b, ...) __builtin_shufflevector(a, b, __VA_ARGS__)
/* pairs p0..p9 = 01 02 03 04 12 13 14 23 24 34; A = p0..p7, B = p8,p9 repeated */
#define PIA(a) SH(a, a, 0, 0, 0, 0, 1, 1, 1, 2)
#define PJA(a) SH(a, a, 1, 2, 3, 4, 2, 3, 4, 3)
#define PIB(a) SH(a, a, 2, 3, 2, 3, 2, 3, 2, 3)
#define PJB(a) SH(a, a, 4, 4, 4, 4, 4, 4, 4, 4)
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    v8 X = {0}, Y = {0}, Z = {0}, VX = {0}, VY = {0}, VZ = {0}, M = {0};
    for (int i = 0; i < N; i++) { X[i] = bs[i].x; Y[i] = bs[i].y; Z[i] = bs[i].z; VX[i] = bs[i].vx; VY[i] = bs[i].vy; VZ[i] = bs[i].vz; M[i] = bs[i].mass; }
    const v8 dtv = {dt, dt, dt, dt, dt, dt, dt, dt};
    const m8 add0 = {0, -1, -1, -1, -1, 0, 0, 0}, add1 = {0, 0, -1, -1, -1, 0, 0, 0}, add2 = {0, 0, 0, -1, -1, 0, 0, 0}, add3 = {0, 0, 0, 0, -1, 0, 0, 0};
    const v8 MO0 = {M[1], M[0], M[0], M[0], M[0], 0, 0, 0};
    const v8 MO1 = {M[2], M[2], M[1], M[1], M[1], 0, 0, 0};
    const v8 MO2 = {M[3], M[3], M[3], M[2], M[2], 0, 0, 0};
    const v8 MO3 = {M[4], M[4], M[4], M[4], M[3], 0, 0, 0};
    for (long s = 0; s < steps; s++) {
        v8 dxa = PIA(X) - PJA(X), dya = PIA(Y) - PJA(Y), dza = PIA(Z) - PJA(Z);
        v8 dxb = PIB(X) - PJB(X), dyb = PIB(Y) - PJB(Y), dzb = PIB(Z) - PJB(Z);
        v8 d2a = dxa * dxa + dya * dya + dza * dza;
        v8 d2b = dxb * dxb + dyb * dyb + dzb * dzb;
        v8 maga = dtv / (d2a * sq8(d2a));
        v8 magb = dtv / (d2b * sq8(d2b));
#define ROUND(i0, i1, i2, i3, i4, ADD, MO) { \
            v8 f = MO * SH(maga, magb, i0, i1, i2, i3, i4, 0, 0, 0); \
            v8 tx = SH(dxa, dxb, i0, i1, i2, i3, i4, 0, 0, 0) * f, ty = SH(dya, dyb, i0, i1, i2, i3, i4, 0, 0, 0) * f, tz = SH(dza, dzb, i0, i1, i2, i3, i4, 0, 0, 0) * f; \
            VX = VX + (v8)((m8)tx ^ (~ADD & (m8){1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63})); VY = VY + (v8)((m8)ty ^ (~ADD & (m8){1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63})); VZ = VZ + (v8)((m8)tz ^ (~ADD & (m8){1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63,1LL<<63})); }
        ROUND(0, 0, 1, 2, 3, add0, MO0)
        ROUND(1, 4, 4, 5, 6, add1, MO1)
        ROUND(2, 5, 7, 7, 8, add2, MO2)
        ROUND(3, 6, 8, 9, 9, add3, MO3)
        X = X + dtv * VX; Y = Y + dtv * VY; Z = Z + dtv * VZ;
    }
    for (int i = 0; i < N; i++) { bs[i].x = X[i]; bs[i].y = Y[i]; bs[i].z = Z[i]; bs[i].vx = VX[i]; bs[i].vy = VY[i]; bs[i].vz = VZ[i]; }
}
