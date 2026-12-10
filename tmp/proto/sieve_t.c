#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
static double now(){struct timespec t; clock_gettime(CLOCK_MONOTONIC,&t); return t.tv_sec+t.tv_nsec*1e-9;}
int main(void) {
    long long n = 100000000;
    double t0=now();
    bool *is_prime = malloc(n + 1);
    for (long long k = 0; k <= n; k++) is_prime[k] = true;
    double t1=now();
    is_prime[0] = is_prime[1] = false;
    for (long long i = 2; i * i <= n; i++)
        if (is_prime[i])
            for (long long j = i * i; j <= n; j += i) is_prime[j] = false;
    double t2=now();
    long long count = 0;
    for (long long k = 0; k <= n; k++) count += is_prime[k];
    double t3=now();
    printf("%lld init %.3f sieve %.3f count %.3f\n", count, t1-t0,t2-t1,t3-t2);
    return 0;
}
