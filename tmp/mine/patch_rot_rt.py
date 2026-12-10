import io
p = 'runtime/brine_rt.h'
s = io.open(p, encoding='utf-8', newline='').read()
def rep(a, b, n=1):
    global s
    assert s.count(a) == n, (s.count(a), a[:70])
    s = s.replace(a, b)

rep('''    __builtin_memcpy(b->data + lo * e, a->data + lo * e, (size_t)((hi - lo) * e));
    return true;
}
''', '''    __builtin_memcpy(b->data + lo * e, a->data + lo * e, (size_t)((hi - lo) * e));
    return true;
}
/* x = a[lo]; for i in lo..hi: a[i] = a[i + 1]; a[hi] = x */
static inline bool brine_arr_rotl(brine_arr **pa, int64_t lo, int64_t hi) {
    if (lo > hi || lo < 0 || hi >= (*pa)->len || (*pa)->esz == 0 || (*pa)->esz > 64) return false;
    br_arr_mine(pa);
    brine_arr *a = *pa;
    int64_t e = a->esz;
    char x[64];
    __builtin_memcpy(x, a->data + lo * e, (size_t)e);
    __builtin_memmove(a->data + lo * e, a->data + (lo + 1) * e, (size_t)((hi - lo) * e));
    __builtin_memcpy(a->data + hi * e, x, (size_t)e);
    return true;
}
''')
rep('''typedef unsigned __int128 br_u128x;
static inline br_u128x br_low_bytes(int64_t n) { return n >= 16 ? ~(br_u128x)0 : (((br_u128x)1 << (8 * n)) - 1); }
''', '''typedef unsigned __int128 br_u128x;
/* the low n bytes set, n in 0..=16: a table, as a variable 128-bit shift is
   a chain of dependent instructions */
static const uint64_t br_low_tab[17][2] = {
    {0, 0}, {0xff, 0}, {0xffff, 0}, {0xffffff, 0}, {0xffffffffULL, 0}, {0xffffffffffULL, 0},
    {0xffffffffffffULL, 0}, {0xffffffffffffffULL, 0}, {~0ULL, 0}, {~0ULL, 0xff}, {~0ULL, 0xffff},
    {~0ULL, 0xffffff}, {~0ULL, 0xffffffffULL}, {~0ULL, 0xffffffffffULL}, {~0ULL, 0xffffffffffffULL},
    {~0ULL, 0xffffffffffffffULL}, {~0ULL, ~0ULL}};
static inline br_u128x br_low_bytes(int64_t n) { return ((br_u128x)br_low_tab[n][1] << 64) | br_low_tab[n][0]; }
''')
# rev: only the register case, so a loop around it holds no other path
rep('''/* while i < j: a[i], a[j] = a[j], a[i]; i += 1; j -= 1 */
static inline bool brine_bytes_rev(char *d, int64_t n, int64_t *pi, int64_t *pj) {
    int64_t i = *pi, j = *pj;
    if (i >= j) return true;
    if (i < 0 || j >= n) return false;
    int64_t c = (j - i + 1) / 2;
    if (j - i < 16) {
        /* bytes i..j reversed in place, the rest of the 16 kept */
        int64_t k = j - i;
        br_u128x x = br_ld128(d + i);
        br_u128x m = br_low_bytes(k + 1);
        br_st128(d + i, ((br_bswap128(x) >> (8 * (15 - k))) & m) | (x & ~m));
    } else {
        for (int64_t p = i, q = j; p < q; p++, q--) {
            char t = d[p];
            d[p] = d[q];
            d[q] = t;
        }
    }
    *pi = i + c;
    *pj = j - c;
    return true;
}''', '''/* while i < j: a[i], a[j] = a[j], a[i]; i += 1; j -= 1. Only 16 bytes at
   most: longer ones gain little over the loop, and a loop around this one
   then holds nothing else, so the C compiler can keep the bytes in registers. */
static inline bool brine_bytes_rev(char *d, int64_t n, int64_t *pi, int64_t *pj) {
    int64_t i = *pi, j = *pj;
    if (i >= j) return true;
    if (i < 0 || j >= n || j - i >= 16) return false;
    /* bytes i..j reversed in place, the rest of the 16 kept */
    int64_t k = j - i;
    br_u128x x = br_ld128(d + i);
    br_u128x m = br_low_bytes(k + 1);
    br_st128(d + i, ((br_bswap128(x) >> (8 * (15 - k))) & m) | (x & ~m));
    *pi = i + (k + 1) / 2;
    *pj = j - (k + 1) / 2;
    return true;
}
/* x = a[lo]; for i in lo..hi: a[i] = a[i + 1]; a[hi] = x */
static inline bool brine_bytes_rotl(char *d, int64_t n, int64_t lo, int64_t hi) {
    if (lo > hi || lo < 0 || hi >= n) return false;
    int64_t k = hi - lo;
    if (k < 16) {
        br_u128x x = br_ld128(d + lo);
        br_u128x rot = ((x >> 8) & br_low_bytes(k)) | ((x & 0xff) << (8 * k));
        br_u128x m = br_low_bytes(k + 1);
        br_st128(d + lo, (rot & m) | (x & ~m));
    } else {
        char x = d[lo];
        __builtin_memmove(d + lo, d + lo + 1, (size_t)k);
        d[hi] = x;
    }
    return true;
}''')
rep('''brine_arr *brine_bytes_new(int64_t len, const char *loc);''', '''brine_arr *brine_bytes_new(int64_t len, const char *loc);''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)

p = 'runtime/brine_rt.c'
s = io.open(p, encoding='utf-8', newline='').read()
rep('''bool brine_x_bytes_shl(char *d, int64_t n, int64_t lo, int64_t hi) { return brine_bytes_shl(d, n, lo, hi); }
''', '''bool brine_x_bytes_shl(char *d, int64_t n, int64_t lo, int64_t hi) { return brine_bytes_shl(d, n, lo, hi); }
bool brine_x_bytes_rotl(char *d, int64_t n, int64_t lo, int64_t hi) { return brine_bytes_rotl(d, n, lo, hi); }
bool brine_x_arr_rotl(brine_arr **pa, int64_t lo, int64_t hi) { return brine_arr_rotl(pa, lo, hi); }
''')
io.open(p, 'w', encoding='utf-8', newline='').write(s)
print('ok')
