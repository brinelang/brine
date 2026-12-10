/* V10: V9 (U=16) compiled three times, picked by CPUID (portable binary). */
/* V9 (generated, U=16): version n <= 2^14 && len(out) >= n; i32 ops; i loop unrolled-and-jammed by 16. */
static void main__mul_av_base(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_av_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_av_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = (i + 0) + j; int32_t d = (t * (t + 1) >> 1) + (i + 0) + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 1) + j; int32_t d = (t * (t + 1) >> 1) + (i + 1) + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 2) + j; int32_t d = (t * (t + 1) >> 1) + (i + 2) + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 3) + j; int32_t d = (t * (t + 1) >> 1) + (i + 3) + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 4) + j; int32_t d = (t * (t + 1) >> 1) + (i + 4) + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 5) + j; int32_t d = (t * (t + 1) >> 1) + (i + 5) + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 6) + j; int32_t d = (t * (t + 1) >> 1) + (i + 6) + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 7) + j; int32_t d = (t * (t + 1) >> 1) + (i + 7) + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 8) + j; int32_t d = (t * (t + 1) >> 1) + (i + 8) + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 9) + j; int32_t d = (t * (t + 1) >> 1) + (i + 9) + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 10) + j; int32_t d = (t * (t + 1) >> 1) + (i + 10) + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 11) + j; int32_t d = (t * (t + 1) >> 1) + (i + 11) + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 12) + j; int32_t d = (t * (t + 1) >> 1) + (i + 12) + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 13) + j; int32_t d = (t * (t + 1) >> 1) + (i + 13) + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 14) + j; int32_t d = (t * (t + 1) >> 1) + (i + 14) + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 15) + j; int32_t d = (t * (t + 1) >> 1) + (i + 15) + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = i + j; int32_t d = (t * (t + 1) >> 1) + i + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}
static void main__mul_atv_base(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_atv_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_atv_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = j + (i + 0); int32_t d = (t * (t + 1) >> 1) + j + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 1); int32_t d = (t * (t + 1) >> 1) + j + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 2); int32_t d = (t * (t + 1) >> 1) + j + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 3); int32_t d = (t * (t + 1) >> 1) + j + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 4); int32_t d = (t * (t + 1) >> 1) + j + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 5); int32_t d = (t * (t + 1) >> 1) + j + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 6); int32_t d = (t * (t + 1) >> 1) + j + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 7); int32_t d = (t * (t + 1) >> 1) + j + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 8); int32_t d = (t * (t + 1) >> 1) + j + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 9); int32_t d = (t * (t + 1) >> 1) + j + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 10); int32_t d = (t * (t + 1) >> 1) + j + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 11); int32_t d = (t * (t + 1) >> 1) + j + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 12); int32_t d = (t * (t + 1) >> 1) + j + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 13); int32_t d = (t * (t + 1) >> 1) + j + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 14); int32_t d = (t * (t + 1) >> 1) + j + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 15); int32_t d = (t * (t + 1) >> 1) + j + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = j + i; int32_t d = (t * (t + 1) >> 1) + j + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}

#pragma GCC push_options
#pragma GCC target("arch=x86-64-v3")
/* V9 (generated, U=16): version n <= 2^14 && len(out) >= n; i32 ops; i loop unrolled-and-jammed by 16. */
static void main__mul_av_v3(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_av_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_av_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = (i + 0) + j; int32_t d = (t * (t + 1) >> 1) + (i + 0) + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 1) + j; int32_t d = (t * (t + 1) >> 1) + (i + 1) + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 2) + j; int32_t d = (t * (t + 1) >> 1) + (i + 2) + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 3) + j; int32_t d = (t * (t + 1) >> 1) + (i + 3) + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 4) + j; int32_t d = (t * (t + 1) >> 1) + (i + 4) + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 5) + j; int32_t d = (t * (t + 1) >> 1) + (i + 5) + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 6) + j; int32_t d = (t * (t + 1) >> 1) + (i + 6) + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 7) + j; int32_t d = (t * (t + 1) >> 1) + (i + 7) + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 8) + j; int32_t d = (t * (t + 1) >> 1) + (i + 8) + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 9) + j; int32_t d = (t * (t + 1) >> 1) + (i + 9) + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 10) + j; int32_t d = (t * (t + 1) >> 1) + (i + 10) + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 11) + j; int32_t d = (t * (t + 1) >> 1) + (i + 11) + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 12) + j; int32_t d = (t * (t + 1) >> 1) + (i + 12) + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 13) + j; int32_t d = (t * (t + 1) >> 1) + (i + 13) + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 14) + j; int32_t d = (t * (t + 1) >> 1) + (i + 14) + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 15) + j; int32_t d = (t * (t + 1) >> 1) + (i + 15) + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = i + j; int32_t d = (t * (t + 1) >> 1) + i + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}
static void main__mul_atv_v3(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_atv_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_atv_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = j + (i + 0); int32_t d = (t * (t + 1) >> 1) + j + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 1); int32_t d = (t * (t + 1) >> 1) + j + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 2); int32_t d = (t * (t + 1) >> 1) + j + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 3); int32_t d = (t * (t + 1) >> 1) + j + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 4); int32_t d = (t * (t + 1) >> 1) + j + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 5); int32_t d = (t * (t + 1) >> 1) + j + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 6); int32_t d = (t * (t + 1) >> 1) + j + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 7); int32_t d = (t * (t + 1) >> 1) + j + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 8); int32_t d = (t * (t + 1) >> 1) + j + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 9); int32_t d = (t * (t + 1) >> 1) + j + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 10); int32_t d = (t * (t + 1) >> 1) + j + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 11); int32_t d = (t * (t + 1) >> 1) + j + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 12); int32_t d = (t * (t + 1) >> 1) + j + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 13); int32_t d = (t * (t + 1) >> 1) + j + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 14); int32_t d = (t * (t + 1) >> 1) + j + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 15); int32_t d = (t * (t + 1) >> 1) + j + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = j + i; int32_t d = (t * (t + 1) >> 1) + j + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}

#pragma GCC pop_options
#pragma GCC push_options
#pragma GCC target("arch=x86-64-v4")
/* V9 (generated, U=16): version n <= 2^14 && len(out) >= n; i32 ops; i loop unrolled-and-jammed by 16. */
static void main__mul_av_v4(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_av_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_av_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = (i + 0) + j; int32_t d = (t * (t + 1) >> 1) + (i + 0) + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 1) + j; int32_t d = (t * (t + 1) >> 1) + (i + 1) + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 2) + j; int32_t d = (t * (t + 1) >> 1) + (i + 2) + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 3) + j; int32_t d = (t * (t + 1) >> 1) + (i + 3) + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 4) + j; int32_t d = (t * (t + 1) >> 1) + (i + 4) + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 5) + j; int32_t d = (t * (t + 1) >> 1) + (i + 5) + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 6) + j; int32_t d = (t * (t + 1) >> 1) + (i + 6) + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 7) + j; int32_t d = (t * (t + 1) >> 1) + (i + 7) + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 8) + j; int32_t d = (t * (t + 1) >> 1) + (i + 8) + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 9) + j; int32_t d = (t * (t + 1) >> 1) + (i + 9) + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 10) + j; int32_t d = (t * (t + 1) >> 1) + (i + 10) + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 11) + j; int32_t d = (t * (t + 1) >> 1) + (i + 11) + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 12) + j; int32_t d = (t * (t + 1) >> 1) + (i + 12) + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 13) + j; int32_t d = (t * (t + 1) >> 1) + (i + 13) + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 14) + j; int32_t d = (t * (t + 1) >> 1) + (i + 14) + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = (i + 15) + j; int32_t d = (t * (t + 1) >> 1) + (i + 15) + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = i + j; int32_t d = (t * (t + 1) >> 1) + i + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}
static void main__mul_atv_v4(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    if (BR_UNLIKELY(n > 16384)) { main__mul_atv_slow(v0, v1); return; }
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (BR_UNLIKELY(olen < n)) { main__mul_atv_slow(v0, v1); return; }
    int32_t n32 = (int32_t)n, i = 0;
    for (; i <= n32 - 16; i += 16) {
        double s0 = 0.0; double s1 = 0.0; double s2 = 0.0; double s3 = 0.0; double s4 = 0.0; double s5 = 0.0; double s6 = 0.0; double s7 = 0.0; double s8 = 0.0; double s9 = 0.0; double s10 = 0.0; double s11 = 0.0; double s12 = 0.0; double s13 = 0.0; double s14 = 0.0; double s15 = 0.0;
        for (int32_t j = 0; j < n32; j++) {
            double x = vd[j];
            { int32_t t = j + (i + 0); int32_t d = (t * (t + 1) >> 1) + j + 1; s0 = s0 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 1); int32_t d = (t * (t + 1) >> 1) + j + 1; s1 = s1 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 2); int32_t d = (t * (t + 1) >> 1) + j + 1; s2 = s2 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 3); int32_t d = (t * (t + 1) >> 1) + j + 1; s3 = s3 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 4); int32_t d = (t * (t + 1) >> 1) + j + 1; s4 = s4 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 5); int32_t d = (t * (t + 1) >> 1) + j + 1; s5 = s5 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 6); int32_t d = (t * (t + 1) >> 1) + j + 1; s6 = s6 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 7); int32_t d = (t * (t + 1) >> 1) + j + 1; s7 = s7 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 8); int32_t d = (t * (t + 1) >> 1) + j + 1; s8 = s8 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 9); int32_t d = (t * (t + 1) >> 1) + j + 1; s9 = s9 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 10); int32_t d = (t * (t + 1) >> 1) + j + 1; s10 = s10 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 11); int32_t d = (t * (t + 1) >> 1) + j + 1; s11 = s11 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 12); int32_t d = (t * (t + 1) >> 1) + j + 1; s12 = s12 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 13); int32_t d = (t * (t + 1) >> 1) + j + 1; s13 = s13 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 14); int32_t d = (t * (t + 1) >> 1) + j + 1; s14 = s14 + (1.0 / (double)d) * x; }
            { int32_t t = j + (i + 15); int32_t d = (t * (t + 1) >> 1) + j + 1; s15 = s15 + (1.0 / (double)d) * x; }
        }
        od[i + 0] = s0;
        od[i + 1] = s1;
        od[i + 2] = s2;
        od[i + 3] = s3;
        od[i + 4] = s4;
        od[i + 5] = s5;
        od[i + 6] = s6;
        od[i + 7] = s7;
        od[i + 8] = s8;
        od[i + 9] = s9;
        od[i + 10] = s10;
        od[i + 11] = s11;
        od[i + 12] = s12;
        od[i + 13] = s13;
        od[i + 14] = s14;
        od[i + 15] = s15;
    }
    for (; i < n32; i++) {
        double s = 0.0;
        for (int32_t j = 0; j < n32; j++) { int32_t t = j + i; int32_t d = (t * (t + 1) >> 1) + j + 1; s = s + (1.0 / (double)d) * vd[j]; }
        od[i] = s;
    }
}

#pragma GCC pop_options
static int br_isa = -1;
static int br_isa_get(void) { if (br_isa < 0) { __builtin_cpu_init(); br_isa = __builtin_cpu_supports("x86-64-v4") ? 2 : __builtin_cpu_supports("x86-64-v3") ? 1 : 0; } return br_isa; }
static void main__mul_av(void *v0, void *v1) { switch (br_isa_get()) { case 2: main__mul_av_v4(v0, v1); break; case 1: main__mul_av_v3(v0, v1); break; default: main__mul_av_base(v0, v1); } }
static void main__mul_atv(void *v0, void *v1) { switch (br_isa_get()) { case 2: main__mul_atv_v4(v0, v1); break; case 1: main__mul_atv_v3(v0, v1); break; default: main__mul_atv_base(v0, v1); } }