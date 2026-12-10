#ifdef P_HASHB
/* the first 8 bytes as single-byte loads: each forwards from the byte store
   that `+=` just made, where one 8-byte load would wait for all of them */
static inline uint64_t brine_ld8b(const char *p) {
    const volatile unsigned char *q = (const volatile unsigned char *)p;
    return (uint64_t)q[0] | (uint64_t)q[1] << 8 | (uint64_t)q[2] << 16 | (uint64_t)q[3] << 24 | (uint64_t)q[4] << 32 |
           (uint64_t)q[5] << 40 | (uint64_t)q[6] << 48 | (uint64_t)q[7] << 56;
}
#define BRINE_HLD brine_ld8b
#else
#define BRINE_HLD brine_ld8
#endif
