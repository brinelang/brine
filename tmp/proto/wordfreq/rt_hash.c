#ifdef P_HASHI
/* longer strings: 16 bytes per folded multiply (wyhash's scheme), then the
   last 1..16 bytes as two masked words */
uint64_t brine_hash_long(const char *p, uint64_t n) {
    uint64_t seed = BRINE_H0 ^ n, len = n;
    while (n > 16) {
        seed = brine_mum(brine_ld8(p) ^ BRINE_H1, brine_ld8(p + 8) ^ seed);
        p += 16;
        n -= 16;
    }
    uint64_t a = brine_ld8(p), b = 0;
    if (n < 8)
        a &= brine_lowmask(n);
    else if (n > 8)
        b = brine_ld8(p + 8) & brine_lowmask(n - 8);
    return brine_mum(BRINE_H1 ^ len, brine_mum(a ^ BRINE_H1, b ^ seed));
}
uint64_t brine_x_hash_str(brine_str *s) { return brine_hash_str(s); }
#elif defined(P_HASH)
