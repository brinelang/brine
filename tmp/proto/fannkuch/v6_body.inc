/* v6 (AVX-512F only, no narrowing): int64 arrays of length <= 16 kept in two zmm
   registers; reverse(perm[0..k]) and rotate_left(perm1[0..r]) are two vpermt2q
   each with an index vector computed from k (or r). Needs only n <= 16, not a
   proof about the values. */
#include <immintrin.h>
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }
    const __m512i iota_lo = _mm512_setr_epi64(0, 1, 2, 3, 4, 5, 6, 7);
    const __m512i iota_hi = _mm512_setr_epi64(8, 9, 10, 11, 12, 13, 14, 15);
    const __m512i one = _mm512_set1_epi64(1);
    _Alignas(64) int64_t init[16] = {0};
    int64_t count[16];
    for (int64_t i = 0; i < n; i++) init[i] = i;
    __m512i p1lo = _mm512_load_si512(init), p1hi = _mm512_load_si512(init + 8);
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        __m512i lo = p1lo, hi = p1hi;
        int64_t flips = 0;
        int64_t k = _mm_cvtsi128_si64(_mm512_castsi512_si128(lo));
        while (k != 0) {
            __m512i kv = _mm512_broadcastq_epi64(_mm512_castsi512_si128(lo));
            /* index i -> k - i for i <= k, else i */
            __m512i ilo = _mm512_mask_sub_epi64(iota_lo, _mm512_cmple_epi64_mask(iota_lo, kv), kv, iota_lo);
            __m512i ihi = _mm512_mask_sub_epi64(iota_hi, _mm512_cmple_epi64_mask(iota_hi, kv), kv, iota_hi);
            __m512i nlo = _mm512_permutex2var_epi64(lo, ilo, hi);
            __m512i nhi = _mm512_permutex2var_epi64(lo, ihi, hi);
            lo = nlo; hi = nhi;
            if (BR_UNLIKELY(__builtin_add_overflow(flips, 1, &flips))) brine_panic_ovf("addition", (void *)br_c6871a66c799af751);
            k = _mm_cvtsi128_si64(_mm512_castsi512_si128(lo));
        }
        max_flips = max_flips > flips ? max_flips : flips;
        if ((perm_count & 1) == 0) { if (BR_UNLIKELY(__builtin_add_overflow(checksum, flips, &checksum))) brine_panic_ovf("addition", (void *)br_c2893e4e322cb54d0); }
        else { if (BR_UNLIKELY(__builtin_sub_overflow(checksum, flips, &checksum))) brine_panic_ovf("subtraction", (void *)br_cc9a16cb30712cee2); }
        bool more = true;
        while (more) {
            if (r == n) { done = true; more = false; }
            else {
                /* index i -> i + 1 for i < r, 0 for i == r, else i */
                __m512i rv = _mm512_set1_epi64(r);
                __m512i ilo = _mm512_mask_add_epi64(iota_lo, _mm512_cmplt_epi64_mask(iota_lo, rv), iota_lo, one);
                __m512i ihi = _mm512_mask_add_epi64(iota_hi, _mm512_cmplt_epi64_mask(iota_hi, rv), iota_hi, one);
                ilo = _mm512_mask_mov_epi64(ilo, _mm512_cmpeq_epi64_mask(iota_lo, rv), _mm512_setzero_si512());
                ihi = _mm512_mask_mov_epi64(ihi, _mm512_cmpeq_epi64_mask(iota_hi, rv), _mm512_setzero_si512());
                __m512i nlo = _mm512_permutex2var_epi64(p1lo, ilo, p1hi);
                __m512i nhi = _mm512_permutex2var_epi64(p1lo, ihi, p1hi);
                p1lo = nlo; p1hi = nhi;
                count[r] -= 1;
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
}
