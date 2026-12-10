/* V8: V2 + `#pragma omp simd` on the i loop (brine proves the i iterations independent);
   gcc does outer-loop vectorization: lane = one i, each lane sums j in order.
   (was V2 = V1 with int32 narrowing (n <= 2^14): loop versioning. Interval arithmetic with i,j in [0,n-1], n <= 2^30 proves
   no overflow in the inlined a(); fast copy has no checks (out[i] check stays). */
#define AFAST(i, j) ({ int32_t i_ = (int32_t)(i), s_ = (int32_t)(i) + (int32_t)(j); 1.0 / (double)((s_ * (s_ + 1) >> 1) + i_ + 1); })
static void main__mul_av(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    if (BR_UNLIKELY(n > (1LL << 14))) { main__mul_av_slow(v0, v1); return; }
    const double *vd = BR_LDP((char *)v0 + 48);
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (olen >= n) {
#pragma omp simd
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += AFAST(i, j) * vd[j];
        od[i] = s;
    }
    return; }
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += AFAST(i, j) * vd[j];
        if (BR_UNLIKELY((uint64_t)i >= (uint64_t)olen)) brine_panic_idx(i, olen, (void *)&br_ca501ededcea7ca3f);
        od[i] = s;
    }
}
static void main__mul_atv(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    if (BR_UNLIKELY(n > (1LL << 14))) { main__mul_atv_slow(v0, v1); return; }
    const double *vd = BR_LDP((char *)v0 + 48);
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    if (olen >= n) {
#pragma omp simd
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += AFAST(j, i) * vd[j];
        od[i] = s;
    }
    return; }
    for (int64_t i = 0; i < n; i++) {
        double s = 0.0;
        for (int64_t j = 0; j < n; j++) s += AFAST(j, i) * vd[j];
        if (BR_UNLIKELY((uint64_t)i >= (uint64_t)olen)) brine_panic_idx(i, olen, (void *)&br_cdae487d569913496);
        od[i] = s;
    }
}
