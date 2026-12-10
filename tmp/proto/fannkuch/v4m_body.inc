/* v4: as v3, but the reverse mask is computed in registers from k (broadcast k,
   k - iota, keep the bytes above k): no GPR round trip or table load on the
   flip chain. Needs SSE4.1 (pblendvb) or a pand/pandn/por triple on SSSE3. */
#include <immintrin.h>
#include "masks.inc"
static inline __m128i br_rev_prefix16(__m128i p, __m128i kv, __m128i iota) {
    __m128i m = _mm_sub_epi8(kv, iota);            /* k - i: >= 0 for i <= k */
    __m128i above = _mm_cmpgt_epi8(iota, kv);       /* i > k */
#ifdef __AVX512BW__
    (void)above; return _mm_mask_shuffle_epi8(p, _mm_cmple_epu8_mask(iota, kv), p, m);
#else
    return _mm_blendv_epi8(_mm_shuffle_epi8(p, m), p, above);
#endif
}
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }
    const __m128i iota = _mm_setr_epi8(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15);
    const __m128i zero = _mm_setzero_si128();
    _Alignas(16) uint8_t perm1_init[16] = {0};
    int64_t count[16];
    for (int64_t i = 0; i < n; i++) perm1_init[i] = (uint8_t)i;
    __m128i perm1 = _mm_load_si128((__m128i *)perm1_init);
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        __m128i perm = perm1;
        int64_t flips = 0;
        int64_t k = (uint8_t)_mm_cvtsi128_si32(perm);
        while (k != 0) {
            /* broadcast(extract(perm, 0)) == pshufb(perm, 0) */
            perm = br_rev_prefix16(perm, _mm_shuffle_epi8(perm, zero), iota);
            if (BR_UNLIKELY(__builtin_add_overflow(flips, 1, &flips))) brine_panic_ovf("addition", (void *)br_c6871a66c799af751);
            k = (uint8_t)_mm_cvtsi128_si32(perm);
        }
        max_flips = max_flips > flips ? max_flips : flips;
        if ((perm_count & 1) == 0) { if (BR_UNLIKELY(__builtin_add_overflow(checksum, flips, &checksum))) brine_panic_ovf("addition", (void *)br_c2893e4e322cb54d0); }
        else { if (BR_UNLIKELY(__builtin_sub_overflow(checksum, flips, &checksum))) brine_panic_ovf("subtraction", (void *)br_cc9a16cb30712cee2); }
        bool more = true;
        while (more) {
            if (r == n) { done = true; more = false; }
            else {
                perm1 = _mm_shuffle_epi8(perm1, _mm_load_si128((__m128i *)br_rotl16[r]));
                count[r] -= 1;
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
}
