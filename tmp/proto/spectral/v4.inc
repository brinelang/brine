/* V4 (int32 narrowing, version n <= 2^14) + V3: V1 + unroll-and-jam of the i loop by U: U independent in-order sums
   (each out[i] still sums j = 0..n-1 in order). Remainder rows use the plain loop. */
#ifndef U
#define U 4
#endif
#define AFAST(i, j) ({ int32_t i_ = (int32_t)(i), s_ = (int32_t)(i) + (int32_t)(j); 1.0 / (double)((s_ * (s_ + 1) >> 1) + i_ + 1); })
#define MULBODY(IJ, LOC) \
    int64_t n = *(int64_t *)((char *)v0 + 8); \
    const double *vd = BR_LDP((char *)v0 + 48); \
    brine_arr_unique(v1); \
    void *o = BR_LDP((char *)v1 + 0); \
    int64_t olen = *(int64_t *)((char *)o + 8); \
    double *od = BR_LDP((char *)o + 48); \
    int64_t i = 0; \
    if (olen >= n) /* stores can't fail: version 2 */ \
    for (; i + U <= n; i += U) { \
        double s[U]; \
        for (int u = 0; u < U; u++) s[u] = 0.0; \
        for (int64_t j = 0; j < n; j++) { \
            double x = vd[j]; \
            for (int u = 0; u < U; u++) { int64_t ii = i + u; s[u] += IJ * x; } \
        } \
        for (int u = 0; u < U; u++) od[i + u] = s[u]; \
    } \
    for (; i < n; i++) { \
        double s = 0.0; \
        for (int64_t j = 0; j < n; j++) { int64_t ii = i; s += IJ * vd[j]; } \
        if (BR_UNLIKELY((uint64_t)i >= (uint64_t)olen)) brine_panic_idx(i, olen, (void *)&LOC); \
        od[i] = s; \
    }
static void main__mul_av(void *v0, void *v1) {
    if (BR_UNLIKELY(*(int64_t *)((char *)v0 + 8) > (1LL << 14))) { main__mul_av_slow(v0, v1); return; }
    MULBODY(AFAST(ii, j), br_ca501ededcea7ca3f)
}
static void main__mul_atv(void *v0, void *v1) {
    if (BR_UNLIKELY(*(int64_t *)((char *)v0 + 8) > (1LL << 14))) { main__mul_atv_slow(v0, v1); return; }
    MULBODY(AFAST(j, ii), br_cdae487d569913496)
}
