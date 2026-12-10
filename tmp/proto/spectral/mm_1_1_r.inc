    /* MM UI=1 UK=1 restrict=True */
    {
    const int64_t n = v110;
    const double *__restrict A = v114; const double *__restrict B = v122; double *__restrict C = v118;
    int64_t i = 0;
    for (; i + 1 <= n; i += 1) {
        int64_t k = 0;
        for (; k + 1 <= n; k += 1) {
            const double a0_0 = A[(i + 0) * n + k + 0];
            const double *__restrict b0 = B + (k + 0) * n;
            double *__restrict c0 = C + (i + 0) * n;
            for (int64_t j = 0; j < n; j++) {
                const double y0 = b0[j];
                c0[j] = (c0[j] + a0_0 * y0);
            }
        }
        for (; k < n; k++)
            { const double aik = A[(i + 0) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + 0) * n + j] += aik * B[k * n + j]; }
    }
    for (; i < n; i++) for (int64_t k = 0; k < n; k++) { const double aik = A[i * n + k]; for (int64_t j = 0; j < n; j++) C[i * n + j] += aik * B[k * n + j]; }
    }
