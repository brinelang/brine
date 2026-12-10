#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(void) {
    long long n = 100000000;
    uint64_t *a = malloc((n / 64 + 1) * 8);
    for (long long k = 0; k <= n / 64; k++) a[k] = ~0ULL;
    a[0] &= ~3ULL;
    for (long long i = 2; i * i <= n; i++)
        if (a[i >> 6] >> (i & 63) & 1)
            for (long long j = i * i; j <= n; j += i) a[j >> 6] &= ~(1ULL << (j & 63));
    long long count = 0;
    for (long long k = 0; k <= n; k++) count += a[k >> 6] >> (k & 63) & 1;
    printf("%lld\n", count);
    return 0;
}
