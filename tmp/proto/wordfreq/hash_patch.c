#ifdef P_HASH
/* wyhash-style: short strings in one 64x64->128 multiply, overlapping loads
   so we never read outside the string */
static inline uint64_t br_r8(const char *p) { uint64_t v; memcpy(&v, p, 8); return v; }
static inline uint64_t br_r4(const char *p) { uint32_t v; memcpy(&v, p, 4); return v; }
static inline uint64_t br_mum(uint64_t a, uint64_t b) {
    unsigned __int128 r = (unsigned __int128)a * b;
    return (uint64_t)r ^ (uint64_t)(r >> 64);
}
#define BR_S0 0xa0761d6478bd642fULL
#define BR_S1 0xe7037ed1a0b428dbULL
#define BR_S2 0x8ebc6af09c88c6e3ULL
uint64_t brine_hash_str(brine_str *s) {
    const char *p = s->data;
    uint64_t n = (uint64_t)s->len, a, b, seed = BR_S0;
    if (BR_LIKELY(n <= 16)) {
        if (n >= 4) {
            uint64_t d = (n >> 3) << 2;
            a = (br_r4(p) << 32) | br_r4(p + d);
            b = (br_r4(p + n - 4) << 32) | br_r4(p + n - 4 - d);
        } else if (n > 0) {
            a = ((uint64_t)(unsigned char)p[0] << 16) | ((uint64_t)(unsigned char)p[n >> 1] << 8) | (unsigned char)p[n - 1];
            b = 0;
        } else
            a = b = 0;
    } else {
        uint64_t i = n;
        while (i > 16) {
            seed = br_mum(br_r8(p) ^ BR_S1, br_r8(p + 8) ^ seed);
            p += 16;
            i -= 16;
        }
        a = br_r8(p + i - 16);
        b = br_r8(p + i - 8);
    }
    return br_mum(BR_S1 ^ n, br_mum(a ^ BR_S1, b ^ seed));
}
#else
