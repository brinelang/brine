#ifdef P_ADD
/* a + b for a result of at most 8 bytes, built in one word */
static brine_str *br_str_concat8(brine_str *a, brine_str *b) {
    uint64_t la = (uint64_t)a->len, lb = (uint64_t)b->len, n = la + lb;
    brine_str *s = (brine_str *)brine_alloc((int64_t)br_str_size((int64_t)n));
    BR_LIVE(1);
    s->rc = 1;
    s->len = (int64_t)n;
    uint64_t w = brine_ld8(a->data) & brine_lowmask(la);
    if (lb) w |= (brine_ld8(b->data) & brine_lowmask(lb)) << (8 * la); /* la < 8 here */
    brine_st8(s->data, w);
    if (n == 8) brine_st8(s->data + 8, 0);
    return s;
}
#endif
void brine_str_append(brine_str **ps, brine_str *b) {
    brine_str *a = *ps;
    if (b->len == 0) return;
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) != 1) {
#ifdef P_ADD
        *ps = a->len + b->len <= 8 ? br_str_concat8(a, b) : brine_str_concat(a, b);
#else
        *ps = brine_str_concat(a, b);
#endif
