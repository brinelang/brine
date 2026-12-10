#ifdef P_TAG
/* an index slot holds the entry number (low 40 bits) and the top 23 bits of
   its hash, so most mismatches are rejected without touching the entry */
#define BRINE_IX(e, h) ((int64_t)((((uint64_t)(h) >> 41) << 40) | (uint64_t)(e)))
#define BRINE_IX_E(s) ((s) & (int64_t)0xffffffffff)
#define BRINE_IX_HIT(s, h) ((s) >= 0 && ((uint64_t)(s) >> 40) == ((uint64_t)(h) >> 41))
#else
#define BRINE_IX(e, h) (e)
#define BRINE_IX_E(s) (s)
#define BRINE_IX_HIT(s, h) ((s) >= 0 && m->hashes[s] == (h))
#endif
