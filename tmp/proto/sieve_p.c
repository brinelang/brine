#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#ifndef D
#define D 8
#endif
int main(void) {
    long long n = 100000000;
    bool *is_prime = malloc(n + 1);
    for (long long k = 0; k <= n; k++) is_prime[k] = true;
    is_prime[0] = is_prime[1] = false;
    for (long long i = 2; i * i <= n; i++)
        if (is_prime[i]) {
            long long j = i * i;
            for (; j + D * i <= n; j += i) { __builtin_prefetch(&is_prime[j + D * i], 1, 3); is_prime[j] = false; }
            for (; j <= n; j += i) is_prime[j] = false;
        }
    long long count = 0;
    for (long long k = 0; k <= n; k++) count += is_prime[k];
    printf("%lld\n", count);
    return 0;
}
