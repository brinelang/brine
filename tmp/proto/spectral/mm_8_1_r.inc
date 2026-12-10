    /* MM UI=8 UK=1 restrict=True */
    {
    const int64_t n = v110;
    const double *__restrict A = v114; const double *__restrict B = v122; double *__restrict C = v118;
    int64_t i = 0;
    for (; i + 8 <= n; i += 8) {
        int64_t k = 0;
        for (; k + 1 <= n; k += 1) {
            const double a0_0 = A[(i + 0) * n + k + 0];
            const double a1_0 = A[(i + 1) * n + k + 0];
            const double a2_0 = A[(i + 2) * n + k + 0];
            const double a3_0 = A[(i + 3) * n + k + 0];
            const double a4_0 = A[(i + 4) * n + k + 0];
            const double a5_0 = A[(i + 5) * n + k + 0];
            const double a6_0 = A[(i + 6) * n + k + 0];
            const double a7_0 = A[(i + 7) * n + k + 0];
            const double *__restrict b0 = B + (k + 0) * n;
            double *__restrict c0 = C + (i + 0) * n;
            double *__restrict c1 = C + (i + 1) * n;
            double *__restrict c2 = C + (i + 2) * n;
            double *__restrict c3 = C + (i + 3) * n;
            double *__restrict c4 = C + (i + 4) * n;
            double *__restrict c5 = C + (i + 5) * n;
            double *__restrict c6 = C + (i + 6) * n;
            double *__restrict c7 = C + (i + 7) * n;
            for (int64_t j = 0; j < n; j++) {
                const double y0 = b0[j];
                c0[j] = (c0[j] + a0_0 * y0);
                c1[j] = (c1[j] + a1_0 * y0);
                c2[j] = (c2[j] + a2_0 * y0);
                c3[j] = (c3[j] + a3_0 * y0);
                c4[j] = (c4[j] + a4_0 * y0);
                c5[j] = (c5[j] + a5_0 * y0);
                c6[j] = (c6[j] + a6_0 * y0);
                c7[j] = (c7[j] + a7_0 * y0);
            }
        }
        for (; k < n; k++) {
            { const double aik = A[(i + 0) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 0) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 1) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 1) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 2) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 2) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 3) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 3) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 4) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 4) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 5) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 5) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 6) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 6) * n + j] += aik * B[k * n + j]; }
            { const double aik = A[(i + 7) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 7) * n + j] += aik * B[k * n + j]; }
        }
    }
    for (; i < n; i++) for (int64_t k = 0; k < n; k++) { const double aik = A[i * n + k]; for (int64_t j = 0; j < n; j++) C[i * n + j] += aik * B[k * n + j]; }
    }
