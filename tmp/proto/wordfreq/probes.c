#include "brine_rt.h"
#include <stdio.h>
#include <string.h>
static uint64_t fnv(brine_str *s) { uint64_t h = 0xcbf29ce484222325ULL; for (int64_t i = 0; i < s->len; i++) { h ^= (unsigned char)s->data[i]; h *= 0x100000001b3ULL; } return brine_hash_u64(h ^ (uint64_t)s->len); }
int main(int c, char **v) {
    brine_rt_init(c, v);
    static char words[600][8]; static int lens[600]; int nw = 0;
    long long seed = 42;
    static long long cnt[600];
    for (long long k = 0; k < 3000000; k++) {
        seed = (seed * 1103515245 + 12345) % 2147483648LL; int n = 3 + seed % 4; char w[8] = {0};
        for (int i = 0; i < n; i++) { seed = (seed * 1103515245 + 12345) % 2147483648LL; w[i] = "abcdefgh"[seed / 65536 % 8]; }
        int j; for (j = 0; j < nw; j++) if (lens[j] == n && !memcmp(words[j], w, 8)) break;
        if (j == nw) { memcpy(words[nw], w, 8); lens[nw++] = n; } cnt[j]++;
    }
    for (int which = 0; which < 2; which++) {
        static int64_t ix[2048]; memset(ix, -1, sizeof ix); double tot = 0, wt = 0;
        for (int j = 0; j < nw; j++) {
            brine_str *s = brine_str_new(words[j], lens[j]);
            uint64_t h = which ? brine_hash_str(s) : fnv(s); uint64_t i = h & 2047; int p = 1;
            while (ix[i] != -1) { i = (i + 1) & 2047; p++; }
            ix[i] = j; tot += p; wt += p * (double)cnt[j];
        }
        printf("%s: %d words, avg probes %.3f, weighted by lookups %.3f\n", which ? "new" : "fnv", nw, tot / nw, wt / 3e6);
    }
}
