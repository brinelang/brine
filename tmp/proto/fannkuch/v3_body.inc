/* v3: as v2, plus idiom recognition: the swap loop is reverse(perm[0..k]) and the
   shift loop is rotate_left(perm1[0..r]); on 16-byte padded byte arrays each becomes
   one load, one pshufb with a mask from a 16-entry table, one store. The copy is a
   16-byte load and store. */
#include <tmmintrin.h>
#include "masks.inc"
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }

    _Alignas(16) uint8_t perm1[16] = {0}, perm[16];
    int64_t count[16];
    for (int64_t i = 0; i < n; i++) perm1[i] = (uint8_t)i;
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        _mm_store_si128((__m128i *)perm, _mm_load_si128((__m128i *)perm1));
        int64_t flips = 0;
        int64_t k = perm[0];
        while (k != 0) {
            __m128i p = _mm_load_si128((__m128i *)perm);
            _mm_store_si128((__m128i *)perm, _mm_shuffle_epi8(p, _mm_load_si128((__m128i *)br_rev16[k])));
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
                __m128i p = _mm_load_si128((__m128i *)perm1);
                _mm_store_si128((__m128i *)perm1, _mm_shuffle_epi8(p, _mm_load_si128((__m128i *)br_rotl16[r])));
                count[r] -= 1;
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
}
