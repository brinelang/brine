/* V6: sticky flag with vectorizable checks: add overflow via sign bits of wrapping result,
   mul overflow conservatively via |operands| < 2^31 (if that fails, the exact checked path decides). */
#define ADDV(a, b, r) ({ uint64_t r__ = (uint64_t)(a) + (uint64_t)(b); r = (int64_t)r__;     bad |= ((uint64_t)(a) ^ r__) & ((uint64_t)(b) ^ r__); })
#define MULV(a, b, r) ({ bad |= (uint64_t)-(int64_t)(((uint64_t)(a) + 0x80000000ULL > 0xFFFFFFFFULL) | ((uint64_t)(b) + 0x80000000ULL > 0xFFFFFFFFULL));     r = (int64_t)((uint64_t)(a) * (uint64_t)(b)); })
#define ASTICKY(i, j) ({ int64_t s_, t_, p_, q_, r_; ADDV(i, j, s_); ADDV(s_, 1, t_); MULV(s_, t_, p_);     ADDV(p_ >> 1, i, q_); ADDV(q_, 1, r_); 1.0 / (double)r_; })
/* (was V5) sticky overflow flag instead of versioning: checked ops OR their overflow bit into
   `bad`; the j loop has no side effects, so if bad is set we redo the rows with the checked
   code (which panics at the same place with the same message). Jam by U. */
#ifndef U
#define U 8
#endif
static void main__mul_av(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    int64_t i = 0;
    if (olen >= n)
    for (; i + U <= n; i += U) {
        double s[U]; uint64_t bad = 0;
        for (int u = 0; u < U; u++) s[u] = 0.0;
        for (int64_t j = 0; j < n; j++) { double x = vd[j];
            for (int u = 0; u < U; u++) { int64_t ii = i + u; s[u] += ASTICKY(ii, j) * x; } }
        if (BR_UNLIKELY((int64_t)bad < 0 || (bad & 1))) { main__mul_av_slow(v0, v1); return; } /* real compiler: redo from row i */
        for (int u = 0; u < U; u++) od[i + u] = s[u];
    }
    if (i < n) main__mul_av_slow(v0, v1);
}
static void main__mul_atv(void *v0, void *v1) {
    int64_t n = *(int64_t *)((char *)v0 + 8);
    const double *vd = BR_LDP((char *)v0 + 48);
    brine_arr_unique(v1);
    void *o = BR_LDP((char *)v1 + 0);
    int64_t olen = *(int64_t *)((char *)o + 8);
    double *od = BR_LDP((char *)o + 48);
    int64_t i = 0;
    if (olen >= n)
    for (; i + U <= n; i += U) {
        double s[U]; uint64_t bad = 0;
        for (int u = 0; u < U; u++) s[u] = 0.0;
        for (int64_t j = 0; j < n; j++) { double x = vd[j];
            for (int u = 0; u < U; u++) { int64_t ii = i + u; s[u] += ASTICKY(j, ii) * x; } }
        if (BR_UNLIKELY((int64_t)bad < 0 || (bad & 1))) { main__mul_atv_slow(v0, v1); return; }
        for (int u = 0; u < U; u++) od[i + u] = s[u];
    }
    if (i < n) main__mul_atv_slow(v0, v1);
}
