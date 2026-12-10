/* tiny sampling profiler: a thread suspends the main thread every ~20us and records RIP */
#include <windows.h>
#include <stdio.h>
static HANDLE smp_main; static volatile int smp_stop; static DWORD64 *smp_buf; static long smp_n, smp_cap = 1 << 22;
static DWORD WINAPI smp_thread(LPVOID x) {
    LARGE_INTEGER f, t0, t; QueryPerformanceFrequency(&f);
    while (!smp_stop) {
        QueryPerformanceCounter(&t0);
        do QueryPerformanceCounter(&t); while ((t.QuadPart - t0.QuadPart) * 1000000 / f.QuadPart < 20);
        if (SuspendThread(smp_main) == (DWORD)-1) continue;
        CONTEXT c; c.ContextFlags = CONTEXT_CONTROL;
        if (GetThreadContext(smp_main, &c) && smp_n < smp_cap) smp_buf[smp_n++] = c.Rip;
        ResumeThread(smp_main);
    }
    return 0;
}
static HANDLE smp_th;
static void smp_begin(void) {
    smp_buf = malloc(sizeof(DWORD64) * smp_cap);
    DuplicateHandle(GetCurrentProcess(), GetCurrentThread(), GetCurrentProcess(), &smp_main, 0, FALSE, DUPLICATE_SAME_ACCESS);
    smp_th = CreateThread(NULL, 0, smp_thread, NULL, 0, NULL);
}
static void smp_end(void) {
    smp_stop = 1; WaitForSingleObject(smp_th, INFINITE);
    FILE *o = fopen("samples.txt", "w");
    for (long i = 0; i < smp_n; i++) fprintf(o, "%llx\n", (unsigned long long)(smp_buf[i] - (DWORD64)GetModuleHandle(NULL) + 0x140000000ULL));
    fclose(o);
    fprintf(stderr, "%ld samples\n", smp_n);
}
