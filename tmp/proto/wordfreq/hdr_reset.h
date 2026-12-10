#ifdef P_RESET
/* `s = lit` for a variable reassigned each loop iteration: keeps s's block
   when nothing else holds it, instead of a free now and an allocation at the
   next `+=` (lit is an immortal literal) */
static inline void brine_str_reset(brine_str **ps, brine_str *lit) {
    brine_str *a = *ps;
    int64_t n = lit->len;
    if (BRINE_SSO(a) == 0 && __atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && n <= 7 && n <= brine_str_room(a->len)) {
        a->len = n;
        brine_st8(a->data, brine_ld8(lit->data) & brine_lowmask((uint64_t)n));
        return;
    }
    brine_str_release(a);
    *ps = lit;
}
#endif
