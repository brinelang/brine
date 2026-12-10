#ifdef P_HASHI
static inline uint64_t brine_mum(uint64_t a, uint64_t b) {
    __extension__ unsigned __int128 r = (unsigned __int128)a * b;
    return (uint64_t)r ^ (uint64_t)(r >> 64);
}
#define BRINE_H0 0xa0761d6478bd642fULL
#define BRINE_H1 0xe7037ed1a0b428dbULL
uint64_t brine_hash_long(const char *p, uint64_t n);
/* a folded multiply of the (masked) first word for strings up to 8 bytes */
static inline uint64_t brine_hash_str(brine_str *s) {
    uint64_t n = (uint64_t)s->len;
    if (BR_LIKELY(n <= 8)) return brine_mum((brine_ld8(s->data) & brine_lowmask(n)) ^ BRINE_H0, n ^ BRINE_H1);
    return brine_hash_long(s->data, n);
}
#else
uint64_t brine_hash_str(brine_str *s);
#endif
#ifdef P_FIND
/* brine_map_find with the key's hash and equality known (inlined by the C backend) */
static inline int64_t brine_map_probe(const brine_map *m, const void *k, uint64_t h, void *keqp, int64_t ksz) {
    brine_eq_fn keq = (brine_eq_fn)keqp;
    if (m->len == 0) return -1;
    uint64_t mask = (uint64_t)(m->nidx - 1);
    const int64_t *ix = m->index;
    for (uint64_t i = h & mask;; i = (i + 1) & mask) {
        int64_t e = ix[i];
        if (e == -1) return -1;
        if (e >= 0 && m->hashes[e] == h && keq(m->keys + e * ksz, k)) return e;
    }
}
#endif
/* the value of entry e (from brine_map_find), after making the map unique */
void *brine_map_val_mut(brine_map **pm, int64_t e, const void *k);
