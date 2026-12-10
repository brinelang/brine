/* v5 (baseline x86-64, no SSSE3): byte arrays of length <= 16 kept in a 128-bit
   GPR pair; reverse(perm[0..k]) = bswap128, shift right by 8*(15-k), merge with
   the bytes above k. rotate_left(perm1[0..r]) likewise with shifts and masks. */
typedef unsigned __int128 u128;
static inline u128 br_bswap128(u128 x) {
    return ((u128)__builtin_bswap64((uint64_t)x) << 64) | __builtin_bswap64((uint64_t)(x >> 64));
}
static inline u128 br_lowmask(int64_t nbytes) { /* nbytes in [1,16] */
    return nbytes >= 16 ? ~(u128)0 : (((u128)1 << (8 * nbytes)) - 1);
}
static inline u128 br_rev_prefix(u128 x, int64_t k) {
    u128 m = br_lowmask(k + 1);
    return ((br_bswap128(x) >> (8 * (15 - k))) & m) | (x & ~m);
}
static inline u128 br_rotl_prefix(u128 x, int64_t r) { /* perm1[0..r] <- perm1[1..r], perm1[0] */
    u128 m = br_lowmask(r + 1);
    u128 rot = ((x >> 8) & br_lowmask(r)) | ((x & 0xff) << (8 * r));
    return (rot & m) | (x & ~m);
}
/* v5h: the baseline (SSE2-only) bodies of the same helpers as v7b, on heap arrays. */
static inline void brine_rev_prefix_u8x16(uint8_t *d, int64_t k) {
    u128 x; __builtin_memcpy(&x, d, 16); x = br_rev_prefix(x, k); __builtin_memcpy(d, &x, 16);
}
static inline void brine_rotl_prefix_u8x16(uint8_t *d, int64_t r) {
    u128 x; __builtin_memcpy(&x, d, 16); x = br_rotl_prefix(x, r); __builtin_memcpy(d, &x, 16);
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
        __builtin_memcpy(perm, perm1, 16); /* padded: copy 16 */                     /* for i in 0..n: perm[i] = perm1[i] */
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
