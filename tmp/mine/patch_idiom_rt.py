import io
NL = chr(92) + 'n'

def patch(p, pairs):
    s = io.open(p, encoding='utf-8', newline='').read()
    for a, b in pairs:
        assert s.count(a) == 1, (p, s.count(a), a[:70])
        s = s.replace(a, b)
    io.open(p, 'w', encoding='utf-8', newline='').write(s)

H = r'''void brine_arr_unique(brine_arr **pa);
'''
H2 = r'''void brine_arr_unique(brine_arr **pa);

/* Loops the compiler recognizes (lower.br's idioms), done in one step when
   every element they touch is in bounds. They return false, having changed
   nothing, when the caller must run the loop as written instead (so a panic
   happens where it would have). Arrays of at most 16 bytes of data get room
   for 16 (see brine_arr_new), which the byte paths read and write whole. */
typedef unsigned __int128 br_u128x;
static inline br_u128x br_low_bytes(int64_t n) { return n >= 16 ? ~(br_u128x)0 : (((br_u128x)1 << (8 * n)) - 1); }
static inline br_u128x br_bswap128(br_u128x x) {
    return ((br_u128x)__builtin_bswap64((uint64_t)x) << 64) | __builtin_bswap64((uint64_t)(x >> 64));
}
static inline bool br_arr_mine(brine_arr **pa) {
    if (BR_UNLIKELY(__atomic_load_n(&(*pa)->rc, __ATOMIC_ACQUIRE) != 1)) brine_arr_unique(pa);
    return true;
}
/* while i < j: a[i], a[j] = a[j], a[i]; i += 1; j -= 1 */
static inline bool brine_arr_rev(brine_arr **pa, int64_t *pi, int64_t *pj) {
    int64_t i = *pi, j = *pj;
    if (i >= j) return true;
    if (i < 0 || j >= (*pa)->len || (*pa)->esz == 0) return false;
    br_arr_mine(pa);
    brine_arr *a = *pa;
    int64_t c = (j - i + 1) / 2;
    if (a->esz == 1 && j - i < 16 && i + 16 <= a->cap) {
        /* the bytes i..j reversed in a 128-bit register, the rest kept */
        int64_t k = j - i;
        br_u128x x;
        __builtin_memcpy(&x, a->data + i, 16);
        br_u128x m = br_low_bytes(k + 1);
        x = ((br_bswap128(x) >> (8 * (15 - k))) & m) | (x & ~m);
        __builtin_memcpy(a->data + i, &x, 16);
    } else if (a->esz == 8) {
        int64_t *d = (int64_t *)a->data;
        for (int64_t p = i, q = j; p < q; p++, q--) {
            int64_t t = d[p];
            d[p] = d[q];
            d[q] = t;
        }
    } else {
        int64_t e = a->esz;
        char *d = a->data;
        for (int64_t p = i, q = j; p < q; p++, q--)
            for (int64_t b = 0; b < e; b++) {
                char t = d[p * e + b];
                d[p * e + b] = d[q * e + b];
                d[q * e + b] = t;
            }
    }
    *pi = i + c;
    *pj = j - c;
    return true;
}
/* for i in lo..hi: a[i] = a[i + 1] */
static inline bool brine_arr_shl(brine_arr **pa, int64_t lo, int64_t hi) {
    if (lo >= hi) return true;
    if (lo < 0 || hi >= (*pa)->len || (*pa)->esz == 0) return false;
    br_arr_mine(pa);
    brine_arr *a = *pa;
    int64_t e = a->esz;
    __builtin_memmove(a->data + lo * e, a->data + (lo + 1) * e, (size_t)((hi - lo) * e));
    return true;
}
/* for i in lo..hi: b[i] = a[i], b and a different variables (so different
   arrays once b is unique) */
static inline bool brine_arr_copy(brine_arr **pb, brine_arr *a, int64_t lo, int64_t hi) {
    if (lo >= hi) return true;
    if (lo < 0 || hi > a->len || hi > (*pb)->len || a->esz != (*pb)->esz || a->esz == 0) return false;
    br_arr_mine(pb);
    brine_arr *b = *pb;
    int64_t e = a->esz;
    if (e == 1 && hi == b->len && hi - lo <= 16 && lo + 16 <= a->cap && lo + 16 <= b->cap)
        /* whole 16 bytes, so a 16-byte read of b right after gets the store */
        __builtin_memcpy(b->data + lo, a->data + lo, 16);
    else
        __builtin_memcpy(b->data + lo * e, a->data + lo * e, (size_t)((hi - lo) * e));
    return true;
}
'''
patch('runtime/brine_rt.h', [(H, H2)])

patch('runtime/brine_rt.c', [
('''    a->rc = 1;
    a->len = len;
    a->cap = len;
    a->esz = esz;
    a->retain = rt;
    a->release = rl;
    a->data = (char *)calloc(len > 0 ? (size_t)len : 1, (size_t)esz);''',
'''    a->rc = 1;
    a->len = len;
    a->cap = br_arr_room(len, esz);
    a->esz = esz;
    a->retain = rt;
    a->release = rl;
    a->data = (char *)calloc((size_t)a->cap, (size_t)esz);'''),
('''/* ============================================================ arrays */
''', '''/* ============================================================ arrays */
/* The capacity for `len` elements: room for 16 bytes at least, which the
   byte paths of brine_arr_rev and brine_arr_copy use. */
static int64_t br_arr_room(int64_t len, int64_t esz) {
    if (esz > 0 && esz <= 16 && len * esz < 16) return (16 + esz - 1) / esz;
    return len > 0 ? len : 1;
}
'''),
('''    n->rc = 1;
    n->cap = a->len;
    int64_t bytes = a->esz ? a->len * a->esz : (a->len / 64 + 1) * 8;
    n->data = (char *)brine_alloc(bytes);
    memcpy(n->data, a->data, (size_t)bytes);''',
'''    n->rc = 1;
    int64_t bytes = a->esz ? a->len * a->esz : (a->len / 64 + 1) * 8;
    n->cap = a->esz ? br_arr_room(a->len, a->esz) : a->len;
    n->data = (char *)brine_alloc(a->esz ? n->cap * a->esz : bytes);
    memcpy(n->data, a->data, (size_t)bytes);'''),
('''bool brine_x_map_has(brine_map *m, const void *k) { return brine_map_has(m, k); }
''', '''bool brine_x_map_has(brine_map *m, const void *k) { return brine_map_has(m, k); }
bool brine_x_arr_rev(brine_arr **pa, int64_t *pi, int64_t *pj) { return brine_arr_rev(pa, pi, pj); }
bool brine_x_arr_shl(brine_arr **pa, int64_t lo, int64_t hi) { return brine_arr_shl(pa, lo, hi); }
bool brine_x_arr_copy(brine_arr **pb, brine_arr *a, int64_t lo, int64_t hi) { return brine_arr_copy(pb, a, lo, hi); }
'''),
])
print('ok')
