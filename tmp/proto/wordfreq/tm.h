#include <stdio.h>
__declspec(dllimport) int __stdcall QueryPerformanceCounter(long long *);
__declspec(dllimport) int __stdcall QueryPerformanceFrequency(long long *);
static long long tm_t0;
static void tm_start(void) { QueryPerformanceCounter(&tm_t0); }
static void tm_end(void) { long long t, f; QueryPerformanceCounter(&t); QueryPerformanceFrequency(&f); fprintf(stderr, "%.2f\n", (t - tm_t0) * 1000.0 / f); }
