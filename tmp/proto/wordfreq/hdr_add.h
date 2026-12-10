/* String data starts 8-byte aligned (after the 16-byte header) and every
   string block has room up to the end of the 8-byte word holding its NUL, so
   whole words can be read and the bytes past len masked off. */
static inline uint64_t brine_ld8(const char *p) {
    uint64_t v;
    __builtin_memcpy(&v, p, 8);
    return v;
}
static inline void brine_st8(char *p, uint64_t v) { __builtin_memcpy(p, &v, 8); }
/* the low n bytes of a word, for 0 <= n <= 8 */
static inline uint64_t brine_lowmask(uint64_t n) { return n >= 8 ? ~0ULL : ~(~0ULL << (n * 8)); }
#ifdef P_ADD
/* writes the lb <= 8 bytes of word bw (masked) at s->data[la], with the NUL
   after them, as whole-word stores (so later word loads forward from them) */
static inline void brine_str_put8(brine_str *s, uint64_t la, uint64_t bw, uint64_t lb) {
    char *base = s->data + (la & ~(uint64_t)7);
    uint64_t off = la & 7;
    brine_st8(base, (brine_ld8(base) & brine_lowmask(off)) | (bw << (8 * off)));
    if (off + lb >= 8) brine_st8(base + 8, off ? bw >> (64 - 8 * off) : 0);
}
/* `s += t`: in place when s is unshared and its block has room */
static inline void brine_str_add(brine_str **ps, brine_str *b) {
    brine_str *a = *ps;
    int64_t la = a->len, lb = b->len, n = la + lb;
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && brine_str_size(n) == brine_str_size(la)) {
        if (BR_LIKELY(lb <= 8))
            brine_str_put8(a, (uint64_t)la, brine_ld8(b->data) & brine_lowmask((uint64_t)lb), (uint64_t)lb);
        else {
            __builtin_memcpy(a->data + la, b->data, (size_t)lb);
            a->data[n] = 0;
        }
        a->len = n;
        return;
    }
    brine_str_append(ps, b);
}
#else
