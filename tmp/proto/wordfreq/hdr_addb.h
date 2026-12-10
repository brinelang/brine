#ifdef P_ADDB
/* `s += t[i]`: one byte, in place when s is unshared and has room */
void brine_str_add_byte_slow(brine_str **ps, uint8_t c);
static inline void brine_str_add_byte(brine_str **ps, uint8_t c) {
    brine_str *a = *ps;
    int64_t la = a->len;
    if (BR_LIKELY(__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && la + 1 <= brine_str_room(la))) {
#ifdef P_ADDB_W
        if (la < 8) {
            /* within the first word: rewrite the word, so the hash's word load forwards */
            uint64_t sh = (uint64_t)la * 8;
            brine_st8(a->data, (brine_ld8(a->data) & ~(~0ULL << sh)) | ((uint64_t)c << sh));
            if (la == 7) a->data[8] = 0;
        } else
#endif
        {
            a->data[la] = (char)c;
            a->data[la + 1] = 0;
        }
        a->len = la + 1;
        return;
    }
    brine_str_add_byte_slow(ps, c);
}
#endif
