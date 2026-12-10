/* V5 (AVX2 layout): bodies 0..3 struct-of-arrays in one 4-lane vector per field; body 4, the
   odd one out, packed as {x,y,z,_} and {vx,vy,vz,_} (8 state registers instead of 12, so
   nothing spills with 16 ymm registers). Pair groups G0 = 01 02 03 04, G1 = 12 13 14 23,
   G2 = 24 34 (24 34 repeated). Same IEEE ops per value as the scalar code, same order. */
#include <stdlib.h>
#include "common.h"
typedef double v __attribute__((vector_size(32)));
#define SH(a, b, ...) __builtin_shufflevector(a, b, __VA_ARGS__)
static inline v SQ(v a) { v r; for (int l = 0; l < 4; l++) r[l] = __builtin_sqrt(a[l]); return r; }
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    double m[N];
    for (int i = 0; i < N; i++) m[i] = bs[i].mass;
    v X = {bs[0].x, bs[1].x, bs[2].x, bs[3].x}, Y = {bs[0].y, bs[1].y, bs[2].y, bs[3].y}, Z = {bs[0].z, bs[1].z, bs[2].z, bs[3].z};
    v VX = {bs[0].vx, bs[1].vx, bs[2].vx, bs[3].vx}, VY = {bs[0].vy, bs[1].vy, bs[2].vy, bs[3].vy}, VZ = {bs[0].vz, bs[1].vz, bs[2].vz, bs[3].vz};
    v P4 = {bs[4].x, bs[4].y, bs[4].z, 0}, V4 = {bs[4].vx, bs[4].vy, bs[4].vz, 0};
    const v dtv = {dt, dt, dt, dt};
    /* round r, lane k (k < 4): r < k -> pair (r,k), += dx*(m[r]*mag); else pair (k,r+1), += dx*((-m[r+1])*mag) */
    const v MO0 = {-m[1], m[0], m[0], m[0]}, MO1 = {-m[2], -m[2], m[1], m[1]}, MO2 = {-m[3], -m[3], -m[3], m[2]}, MO3 = {-m[4], -m[4], -m[4], -m[4]};
    const v M40 = {m[0], m[0], m[0], m[0]}, M41 = {m[1], m[1], m[1], m[1]}, M42 = {m[2], m[2], m[2], m[2]}, M43 = {m[3], m[3], m[3], m[3]};
    for (long s = 0; s < steps; s++) {
        /* lanes 0..3 of (A, P4) = bodies 0..3, lane 4+c = body 4's component c */
#define G0I(A) SH(A, A, 0, 0, 0, 0)
#define G0J(A, c) SH(A, P4, 1, 2, 3, 4 + c)
#define G1I(A) SH(A, A, 1, 1, 1, 2)
#define G1J(A, c) SH(A, P4, 2, 3, 4 + c, 3)
#define G2I(A) SH(A, A, 2, 3, 2, 3)
#define G2J(c) SH(P4, P4, c, c, c, c)
        v dx0 = G0I(X) - G0J(X, 0), dy0 = G0I(Y) - G0J(Y, 1), dz0 = G0I(Z) - G0J(Z, 2);
        v dx1 = G1I(X) - G1J(X, 0), dy1 = G1I(Y) - G1J(Y, 1), dz1 = G1I(Z) - G1J(Z, 2);
        v dx2 = G2I(X) - G2J(0), dy2 = G2I(Y) - G2J(1), dz2 = G2I(Z) - G2J(2);
        v d20 = dx0 * dx0 + dy0 * dy0 + dz0 * dz0, d21 = dx1 * dx1 + dy1 * dy1 + dz1 * dz1, d22 = dx2 * dx2 + dy2 * dy2 + dz2 * dz2;
        v mag0 = dtv / (d20 * SQ(d20)), mag1 = dtv / (d21 * SQ(d21)), mag2 = dtv / (d22 * SQ(d22));
        /* bodies 0..3. pair lanes: p0..p3 = G0[0..3], p4..p7 = G1[0..3], p8, p9 = G2[0, 1] */
        /* round 0: p0 p0 p1 p2 (all G0) */
        { v f = MO0 * SH(mag0, mag0, 0, 0, 1, 2);
          VX = VX + SH(dx0, dx0, 0, 0, 1, 2) * f; VY = VY + SH(dy0, dy0, 0, 0, 1, 2) * f; VZ = VZ + SH(dz0, dz0, 0, 0, 1, 2) * f; }
        /* round 1: p1 p4 p4 p5 */
        { v f = MO1 * SH(mag0, mag1, 1, 4, 4, 5);
          VX = VX + SH(dx0, dx1, 1, 4, 4, 5) * f; VY = VY + SH(dy0, dy1, 1, 4, 4, 5) * f; VZ = VZ + SH(dz0, dz1, 1, 4, 4, 5) * f; }
        /* round 2: p2 p5 p7 p7 */
        { v f = MO2 * SH(mag0, mag1, 2, 5, 7, 7);
          VX = VX + SH(dx0, dx1, 2, 5, 7, 7) * f; VY = VY + SH(dy0, dy1, 2, 5, 7, 7) * f; VZ = VZ + SH(dz0, dz1, 2, 5, 7, 7) * f; }
        /* round 3: p3 p6 p8 p9 = G0[3] G1[2] G2[0] G2[1] */
        { v g = SH(mag0, mag1, 3, 6, 0, 0); g = SH(g, mag2, 0, 1, 4, 5); v f = MO3 * g;
          v tx = SH(dx0, dx1, 3, 6, 0, 0); tx = SH(tx, dx2, 0, 1, 4, 5);
          v ty = SH(dy0, dy1, 3, 6, 0, 0); ty = SH(ty, dy2, 0, 1, 4, 5);
          v tz = SH(dz0, dz1, 3, 6, 0, 0); tz = SH(tz, dz2, 0, 1, 4, 5);
          VX = VX + tx * f; VY = VY + ty * f; VZ = VZ + tz * f; }
        /* body 4: pairs 04 14 24 34 = G0[3] G1[2] G2[0] G2[1], each += d*(m[r]*mag), components packed */
#define B4(DX, DY, DZ, MAG, l, MR) { v d = SH(DX, DY, l, 4 + l, l, l); d = SH(d, DZ, 0, 1, 4 + l, 3); v f = MR * SH(MAG, MAG, l, l, l, l); V4 = V4 + d * f; }
        B4(dx0, dy0, dz0, mag0, 3, M40)
        B4(dx1, dy1, dz1, mag1, 2, M41)
        B4(dx2, dy2, dz2, mag2, 0, M42)
        B4(dx2, dy2, dz2, mag2, 1, M43)
        X = X + dtv * VX; Y = Y + dtv * VY; Z = Z + dtv * VZ; P4 = P4 + dtv * V4;
    }
    for (int i = 0; i < 4; i++) { bs[i].x = X[i]; bs[i].y = Y[i]; bs[i].z = Z[i]; bs[i].vx = VX[i]; bs[i].vy = VY[i]; bs[i].vz = VZ[i]; }
    bs[4].x = P4[0]; bs[4].y = P4[1]; bs[4].z = P4[2]; bs[4].vx = V4[0]; bs[4].vy = V4[1]; bs[4].vz = V4[2];
}
