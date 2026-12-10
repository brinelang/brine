/* v2: n in [1,16] version; perm1/perm/count are non-escaping, so they live on the
   stack; perm1/perm hold values in [0,n) so they are narrowed to bytes; checks that
   the ranges prove are gone. Scalar loops. */
static void main__fannkuch(void *v0, int64_t n) {
    if (BR_UNLIKELY(n < 1 || n > 16)) { main__fannkuch_generic(v0, n); return; }
    _Alignas(16) uint8_t perm1[16], perm[16];
    int64_t count[16];
    for (int64_t i = 0; i < n; i++) perm1[i] = (uint8_t)i;
    int64_t max_flips = 0, checksum = 0, r = n, perm_count = 0;
    bool done = false;
    while (!done) {
        while (r != 1) { count[r - 1] = r; r -= 1; }
        for (int64_t i = 0; i < n; i++) perm[i] = perm1[i];
        int64_t flips = 0;
        int64_t k = perm[0];
        while (k != 0) {
            int64_t i = 0, j = k;
            while (i < j) { uint8_t t = perm[i]; perm[i] = perm[j]; perm[j] = t; i++; j--; }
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
                uint8_t perm0 = perm1[0];
                for (int64_t i = 0; i < r; i++) perm1[i] = perm1[i + 1];
                perm1[r] = perm0;
                count[r] -= 1;   /* count[r] >= 1 here: no overflow */
                if (count[r] > 0) more = false; else r += 1;
            }
        }
        if (BR_UNLIKELY(__builtin_add_overflow(perm_count, 1, &perm_count))) brine_panic_ovf("addition", (void *)br_c4c08da3d1009cc8e);
    }
    ((int64_t *)v0)[0] = checksum; ((int64_t *)v0)[1] = max_flips;
}
