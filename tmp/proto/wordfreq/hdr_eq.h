#ifdef P_EQ
/* String data starts 8-byte aligned (after the 16-byte header) and every
   string block has room up to the end of the 8-byte word holding its NUL, so
   whole words can be read and the bytes past len masked off. */
static inline uint64_t brine_ld8(const char *p) {
    uint64_t v;
    __builtin_memcpy(&v, p, 8);
    return v;
}
/* the low n bytes of a word, for 0 <= n <= 8 */
static inline uint64_t brine_lowmask(uint64_t n) { return n >= 8 ? ~0ULL : ~(~0ULL << (n * 8)); }
bool brine_str_eq_long(brine_str *a, brine_str *b);
static inline bool brine_str_eq(brine_str *a, brine_str *b) {
    if (a == b) return true;
    uint64_t n = (uint64_t)a->len;
    if (n != (uint64_t)b->len) return false;
    if (BR_LIKELY(n <= 8)) return ((brine_ld8(a->data) ^ brine_ld8(b->data)) & brine_lowmask(n)) == 0;
    return brine_str_eq_long(a, b);
}
#else
bool brine_str_eq(brine_str *a, brine_str *b);
#endif
