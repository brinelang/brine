    /* MM2 UI=2 UK=4 KC=128 */
    {
    const int64_t n = v110;
    const double *__restrict A = v114; const double *__restrict B = v122; double *__restrict C = v118;
    for (int64_t kk = 0; kk < n; kk += 128) {
    const int64_t ke = kk + 128 < n ? kk + 128 : n;
    int64_t i = 0;
    for (; i + 2 <= n; i += 2) {
        int64_t k = kk;
        for (; k + 4 <= ke; k += 4) {
            const double a0_0 = A[(i + 0) * n + k + 0];
            const double a0_1 = A[(i + 0) * n + k + 1];
            const double a0_2 = A[(i + 0) * n + k + 2];
            const double a0_3 = A[(i + 0) * n + k + 3];
            const double a1_0 = A[(i + 1) * n + k + 0];
            const double a1_1 = A[(i + 1) * n + k + 1];
            const double a1_2 = A[(i + 1) * n + k + 2];
            const double a1_3 = A[(i + 1) * n + k + 3];
            const double *__restrict b0 = B + (k + 0) * n;
            const double *__restrict b1 = B + (k + 1) * n;
            const double *__restrict b2 = B + (k + 2) * n;
            const double *__restrict b3 = B + (k + 3) * n;
            double *__restrict c0 = C + (i + 0) * n;
            double *__restrict c1 = C + (i + 1) * n;
            for (int64_t j = 0; j < n; j++) {
                const double y0 = b0[j];
                const double y1 = b1[j];
                const double y2 = b2[j];
                const double y3 = b3[j];
                c0[j] = ((((c0[j] + a0_0 * y0) + a0_1 * y1) + a0_2 * y2) + a0_3 * y3);
                c1[j] = ((((c1[j] + a1_0 * y0) + a1_1 * y1) + a1_2 * y2) + a1_3 * y3);
            }
        }
        for (; k < ke; k++) {
            { const double aik = A[(i + 0) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 0) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 1) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 1) * n + j] += aik * B[k * n + j]; }
        }
    }
    for (; i < n; i++) for (int64_t k = kk; k < ke; k++) { const double aik = A[i * n + k]; for (int64_t j = 0; j < n; j++) C[i * n + j] += aik * B[k * n + j]; }
    }
    }
