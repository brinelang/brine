#ifdef P_ADDB
__attribute__((noinline)) static void br_str_add_byte_gen(brine_str **ps, uint8_t c) {
    brine_str *a = *ps;
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1) {
        brine_str_append(ps, (brine_str *)&brine_bytes[c]); /* grows the block */
        return;
    }
    int64_t la = a->len;
    brine_str *s = br_str_alloc(la + 1);
    if (la < 8)
        brine_st8(s->data, (brine_ld8(a->data) & brine_lowmask((uint64_t)la)) | ((uint64_t)c << (8 * la)));
    else {
        br_copy(s->data, a->data, la);
        s->data[la] = (char)c;
    }
    if (la == 7) s->data[8] = 0;
    brine_str_release(a);
    *ps = s;
}
/* the usual way here: the first `+=` to a short literal (`var w = ""`) */
void brine_str_add_byte_slow(brine_str **ps, uint8_t c) {
    brine_str *a = *ps;
    uint64_t la = (uint64_t)a->len;
    if (__atomic_load_n(&a->rc, __ATOMIC_RELAXED) < 0 && la < 8 && BR_LIKELY(!br_leakcheck)) {
        brine_str *s = (brine_str *)br_alloc(32);
        s->rc = 1;
        s->len = (int64_t)la + 1;
        brine_st8(s->data, (brine_ld8(a->data) & brine_lowmask(la)) | ((uint64_t)c << (8 * la)));
        s->data[8] = 0;
        *ps = s;
        return;
    }
    br_str_add_byte_gen(ps, c);
}
#endif
