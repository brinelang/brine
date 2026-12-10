#ifdef P_SSO
/* experiment: strings of up to 7 bytes live in the pointer itself:
   bit 0 set, length in bits 1..3, bytes in bits 8..63 */
static inline void brine_str_add_byte_sso(brine_str **ps, uint8_t c) {
    uintptr_t w = (uintptr_t)*ps;
    if (BR_LIKELY(w & 1)) {
        uint64_t len = (w >> 1) & 7;
        if (BR_LIKELY(len < 7)) {
            *ps = (brine_str *)(w + 2 + ((uint64_t)c << (8 + 8 * len)));
            return;
        }
    }
    brine_str_add_byte(ps, c);
}
static inline uint64_t brine_hash_str_sso(brine_str *s) {
    uintptr_t w = (uintptr_t)s;
    if (BR_LIKELY(w & 1)) return brine_mum((w >> 8) ^ BRINE_H0, ((w >> 1) & 7) ^ BRINE_H1);
    return brine_hash_str(s);
}
static inline bool brine_str_eq_sso(brine_str *a, brine_str *b) {
    if (a == b) return true;
    if (((uintptr_t)a | (uintptr_t)b) & 1) return false;
    return brine_str_eq(a, b);
}
#endif
