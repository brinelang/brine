/* v7: what a generic runtime helper for `reverse(a[lo..=hi])` on a u8 array with
   capacity >= 16 could look like: one entry point for any k (k is an ordinary
   scalar), heap arrays, 16-byte load/shuffle/store. The k broadcast is taken from
   lane 0 when k == a[0] (a predicted branch, off the dependency chain), else from k. */
#include <smmintrin.h>
#include "masks.inc"
static inline void brine_rev_prefix_u8x16(uint8_t *d, int64_t k) { /* 0 <= k < 16 */
    const __m128i iota = _mm_setr_epi8(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15);
    __m128i p = _mm_loadu_si128((__m128i *)d);
    __m128i kv;
    if (__builtin_expect(k == d[0], 1)) kv = _mm_shuffle_epi8(p, _mm_setzero_si128());
    else kv = _mm_set1_epi8((char)k);
    __m128i m = _mm_sub_epi8(kv, iota);
    __m128i above = _mm_cmpgt_epi8(iota, kv);
    _mm_storeu_si128((__m128i *)d, _mm_blendv_epi8(_mm_shuffle_epi8(p, m), p, above));
}
static inline void brine_rotl_prefix_u8x16(uint8_t *d, int64_t r) { /* d[0..=r] rotated left by 1, 0 <= r < 16 */
    __m128i p = _mm_loadu_si128((__m128i *)d);
    _mm_storeu_si128((__m128i *)d, _mm_shuffle_epi8(p, _mm_load_si128((__m128i *)br_rotl16[r])));
}
static brine_arr *br_arr_new_pad16(int64_t len, int64_t esz) {
    brine_arr *a = brine_arr_new(16, esz, 0, 0, "x");
    a->len = len;
    return a;
}
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }
    brine_arr *A1 = br_arr_new_pad16(n, 1), *A = br_arr_new_pad16(n, 1), *C = br_arr_new_pad16(n, 8);
    uint8_t *perm1 = (uint8_t *)A1->data, *perm = (uint8_t *)A->data;
    int64_t *count = (int64_t *)C->data;
    for (int64_t i = 0; i < n; i++) perm1[i] = (uint8_t)i;
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        _mm_storeu_si128((__m128i *)perm, _mm_loadu_si128((__m128i *)perm1)); /* padded: copy 16 */                     /* for i in 0..n: perm[i] = perm1[i] */
        int64_t flips = 0;
        int64_t k = perm[0];
        while (k != 0) {
            if (0 < k) brine_rev_prefix_u8x16(perm, k);        /* i = 0, j = k: while i < j: swap */
            if (BR_UNLIKELY(__builtin_add_overflow(flips, 1, &flips))) brine_panic_ovf("addition", (void *)br_c6871a66c799af751);
            k = perm[0];
        }
        max_flips = max_flips > flips ? max_flips : flips;
        if ((perm_count & 1) == 0) { if (BR_UNLIKELY(__builtin_add_overflow(checksum, flips, &checksum))) brine_panic_ovf("addition", (void *)br_c2893e4e322cb54d0); }
        else { if (BR_UNLIKELY(__builtin_sub_overflow(checksum, flips, &checksum))) brine_panic_ovf("subtraction", (void *)br_cc9a16cb30712cee2); }
        bool more = true;
        while (more) {
            if (r == n) { done = true; more = false; }
            else {
                brine_rotl_prefix_u8x16(perm1, r);                 /* perm0 = perm1[0]; shift; perm1[r] = perm0 */
                count[r] -= 1;
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
    brine_arr_release(C); brine_arr_release(A); brine_arr_release(A1);
}
