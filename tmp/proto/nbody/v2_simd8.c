/* V2: whole state in SIMD registers, struct-of-arrays (lane k = body k, lanes 5..7 unused);
   the 10 pair terms computed as 8 + 2 lanes (pairs gathered with constant shuffles);
   the velocity updates done as 4 rounds over the 5 bodies, each body's updates in the
   original order. Every lane does the same IEEE ops as the scalar code. */
#include <stdlib.h>
#include "common.h"
typedef double v8 __attribute__((vector_size(64)));
typedef long long m8 __attribute__((vector_size(64)));
typedef double v2 __attribute__((vector_size(16)));
static inline v8 sq8(v8 a) { v8 r; for (int l = 0; l < 8; l++) r[l] = __builtin_sqrt(a[l]); return r; }
static inline v2 sq2(v2 a) { v2 r; for (int l = 0; l < 2; l++) r[l] = __builtin_sqrt(a[l]); return r; }
/* exact select between a+b and a-b (keeps NaN signs as the scalar code would) */
static inline v8 addsub(m8 add, v8 a, v8 b) { m8 p = (m8)(a + b), q = (m8)(a - b); return (v8)((p & add) | (q & ~add)); }
#define SH(a, b, ...) __builtin_shufflevector(a, b, __VA_ARGS__)
/* pairs p0..p9 = 01 02 03 04 12 13 14 23 24 34; A = p0..p7, B = p8,p9 */
static inline v8 pi_a(v8 a) { return SH(a, a, 0, 0, 0, 0, 1, 1, 1, 2); }
static inline v8 pj_a(v8 a) { return SH(a, a, 1, 2, 3, 4, 2, 3, 4, 3); }
static inline v2 pi_b(v8 a) { return SH(a, a, 2, 3); }
static inline v2 pj_b(v8 a) { return SH(a, a, 4, 4); }
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    v8 X = {0}, Y = {0}, Z = {0}, VX = {0}, VY = {0}, VZ = {0}, M = {0};
    for (int i = 0; i < N; i++) { X[i] = bs[i].x; Y[i] = bs[i].y; Z[i] = bs[i].z; VX[i] = bs[i].vx; VY[i] = bs[i].vy; VZ[i] = bs[i].vz; M[i] = bs[i].mass; }
    /* masses of the "other" body for each pair, as the scalar code multiplies them */
    const v8 MiA = pi_a(M), MjA = pj_a(M);
    const v2 MiB = pi_b(M), MjB = pj_b(M);
    const v8 dtv = {dt, dt, dt, dt, dt, dt, dt, dt};
    const v2 dt2 = {dt, dt};
    /* round r, lane k: r < k -> pair (r,k) as j: v += dx*mi;  else pair (k,r+1) as i: v -= dx*mj.
       sel lanes index into the 16-lane concat [A(8) | B(2) ...]. the "other" mass for that role. */
    const m8 add0 = {0, -1, -1, -1, -1, 0, 0, 0}, add1 = {0, 0, -1, -1, -1, 0, 0, 0}, add2 = {0, 0, 0, -1, -1, 0, 0, 0}, add3 = {0, 0, 0, 0, -1, 0, 0, 0};
    const v8 MO0 = {M[1], M[0], M[0], M[0], M[0], 0, 0, 0};  /* r0: k0 p01 mj=M1; k1 p01 mi=M0; k2 p02 mi=M0; k3 p03 M0; k4 p04 M0 */
    const v8 MO1 = {M[2], M[2], M[1], M[1], M[1], 0, 0, 0};  /* r1: k0 p02 mj=M2; k1 p12 mj=M2; k2 p12 mi=M1; k3 p13 M1; k4 p14 M1 */
    const v8 MO2 = {M[3], M[3], M[3], M[2], M[2], 0, 0, 0};  /* r2: k0 p03 M3; k1 p13 M3; k2 p23 mj=M3; k3 p23 mi=M2; k4 p24 M2 */
    const v8 MO3 = {M[4], M[4], M[4], M[4], M[3], 0, 0, 0};  /* r3: k0 p04 M4; k1 p14 M4; k2 p24 M4; k3 p34 mj=M4; k4 p34 mi=M3 */
    (void)MiA; (void)MjA; (void)MiB; (void)MjB;
    for (long s = 0; s < steps; s++) {
        v8 dxa = pi_a(X) - pj_a(X), dya = pi_a(Y) - pj_a(Y), dza = pi_a(Z) - pj_a(Z);
        v2 dxb = pi_b(X) - pj_b(X), dyb = pi_b(Y) - pj_b(Y), dzb = pi_b(Z) - pj_b(Z);
        v8 d2a = dxa * dxa + dya * dya + dza * dza;
        v2 d2b = dxb * dxb + dyb * dyb + dzb * dzb;
        v8 maga = dtv / (d2a * sq8(d2a));
        v2 magb = dt2 / (d2b * sq2(d2b));
        v8 bx = SH(dxb, dxb, 0, 1, 0, 1, 0, 1, 0, 1), by = SH(dyb, dyb, 0, 1, 0, 1, 0, 1, 0, 1), bz = SH(dzb, dzb, 0, 1, 0, 1, 0, 1, 0, 1), bm = SH(magb, magb, 0, 1, 0, 1, 0, 1, 0, 1);
        /* gather per round: index into concat(a, b8) where b8 lanes 8,9 = p8,p9 */
#define ROUND(r, i0, i1, i2, i3, i4, ADD, MO) { \
            v8 g = SH(maga, bm, i0, i1, i2, i3, i4, 0, 0, 0); v8 f = MO * g; \
            v8 tx = SH(dxa, bx, i0, i1, i2, i3, i4, 0, 0, 0) * f, ty = SH(dya, by, i0, i1, i2, i3, i4, 0, 0, 0) * f, tz = SH(dza, bz, i0, i1, i2, i3, i4, 0, 0, 0) * f; \
            VX = addsub(ADD, VX, tx); VY = addsub(ADD, VY, ty); VZ = addsub(ADD, VZ, tz); }
        ROUND(0, 0, 0, 1, 2, 3, add0, MO0)
        ROUND(1, 1, 4, 4, 5, 6, add1, MO1)
        ROUND(2, 2, 5, 7, 7, 8, add2, MO2)
        ROUND(3, 3, 6, 8, 9, 9, add3, MO3)
        X = X + dtv * VX; Y = Y + dtv * VY; Z = Z + dtv * VZ;
    }
    for (int i = 0; i < N; i++) { bs[i].x = X[i]; bs[i].y = Y[i]; bs[i].z = Z[i]; bs[i].vx = VX[i]; bs[i].vy = VY[i]; bs[i].vz = VZ[i]; }
}
