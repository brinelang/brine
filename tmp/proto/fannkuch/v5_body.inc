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
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }
    int64_t count[16];
    u128 perm1 = 0;
    for (int64_t i = 0; i < n; i++) perm1 |= (u128)i << (8 * i);
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        u128 perm = perm1;
        int64_t flips = 0;
        int64_t k = (uint8_t)perm;
        while (k != 0) {
            perm = br_rev_prefix(perm, k);
            if (BR_UNLIKELY(__builtin_add_overflow(flips, 1, &flips))) brine_panic_ovf("addition", (void *)br_c6871a66c799af751);
            k = (uint8_t)perm;
        }
        max_flips = max_flips > flips ? max_flips : flips;
        if ((perm_count & 1) == 0) { if (BR_UNLIKELY(__builtin_add_overflow(checksum, flips, &checksum))) brine_panic_ovf("addition", (void *)br_c2893e4e322cb54d0); }
        else { if (BR_UNLIKELY(__builtin_sub_overflow(checksum, flips, &checksum))) brine_panic_ovf("subtraction", (void *)br_cc9a16cb30712cee2); }
        bool more = true;
        while (more) {
            if (r == n) { done = true; more = false; }
            else {
                perm1 = br_rotl_prefix(perm1, r);
                count[r] -= 1;
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
}
