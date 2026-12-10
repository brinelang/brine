/* V11: the same plan as gen2 (pairs in groups, rounds over bodies, sign in the mass constant)
   but written without vector types: fixed-length lane loops over local arrays with constant
   index tables, to see whether gcc vectorizes it by itself (no vector kinds in brine's IR). */
#include <stdlib.h>
#include "common.h"
#define L 8
#define NP 16
static void __attribute__((noinline)) simulate(Body *bs, long steps, double dt) {
    static const int PI[NP] = {0, 0, 0, 0, 1, 1, 1, 2, 2, 3, 3, 3, 3, 3, 3, 3}, PJ[NP] = {1, 2, 3, 4, 2, 3, 4, 3, 4, 4, 4, 4, 4, 4, 4, 4};
    /* round r, body k: pair index and signed mass of the other body */
    static const int RP[4][L] = {{0, 0, 1, 2, 3, 0, 0, 0}, {1, 4, 4, 5, 6, 0, 0, 0}, {2, 5, 7, 7, 8, 0, 0, 0}, {3, 6, 8, 9, 9, 0, 0, 0}};
    double m[N]; for (int i = 0; i < N; i++) m[i] = bs[i].mass;
    double MO[4][L] = {{0}};
    for (int r = 0; r < 4; r++) for (int k = 0; k < N; k++) MO[r][k] = r < k ? m[r] : -m[r + 1];
    double X[L] = {0}, Y[L] = {0}, Z[L] = {0}, VX[L] = {0}, VY[L] = {0}, VZ[L] = {0};
    for (int i = 0; i < N; i++) { X[i] = bs[i].x; Y[i] = bs[i].y; Z[i] = bs[i].z; VX[i] = bs[i].vx; VY[i] = bs[i].vy; VZ[i] = bs[i].vz; }
    for (long s = 0; s < steps; s++) {
        double DX[NP], DY[NP], DZ[NP], MAG[NP];
        for (int p = 0; p < NP; p++) { DX[p] = X[PI[p]] - X[PJ[p]]; DY[p] = Y[PI[p]] - Y[PJ[p]]; DZ[p] = Z[PI[p]] - Z[PJ[p]]; }
        for (int p = 0; p < NP; p++) { double d2 = DX[p] * DX[p] + DY[p] * DY[p] + DZ[p] * DZ[p]; MAG[p] = dt / (d2 * __builtin_sqrt(d2)); }
        for (int r = 0; r < 4; r++)
            for (int k = 0; k < L; k++) { double f = MO[r][k] * MAG[RP[r][k]]; VX[k] += DX[RP[r][k]] * f; VY[k] += DY[RP[r][k]] * f; VZ[k] += DZ[RP[r][k]] * f; }
        for (int k = 0; k < L; k++) { X[k] += dt * VX[k]; Y[k] += dt * VY[k]; Z[k] += dt * VZ[k]; }
    }
    for (int i = 0; i < N; i++) { bs[i].x = X[i]; bs[i].y = Y[i]; bs[i].z = Z[i]; bs[i].vx = VX[i]; bs[i].vy = VY[i]; bs[i].vz = VZ[i]; }
}
