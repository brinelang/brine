#include <stdio.h>
#include <windows.h>
static double now(void) { LARGE_INTEGER f, c; QueryPerformanceFrequency(&f); QueryPerformanceCounter(&c); return (double)c.QuadPart / f.QuadPart; }
#define ITERS 100000000L
static double cyc;
#define BENCH(name, body) do { double t0 = now(); for (long i = 0; i < ITERS; i++) { __asm__ volatile(body ::: "xmm0","xmm1","xmm2","xmm3","xmm8","xmm9","memory"); } double t = now() - t0; printf("%-34s %6.2f cycles/iter\n", name, t / ITERS / cyc); } while (0)
#define X4(s) s "\n" s "\n" s "\n" s "\n"
int main(void) {
    double t0 = now(); long x = 0;
    for (long i = 0; i < ITERS; i++) __asm__ volatile("add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0" : "+r"(x));
    cyc = (now() - t0) / ITERS / 10;
    __asm__ volatile("vpxord %%zmm0,%%zmm0,%%zmm0; vpxord %%zmm9,%%zmm9,%%zmm9; vpxord %%zmm8,%%zmm8,%%zmm8" ::: "xmm0","xmm8","xmm9");
    BENCH("vpermpd zmm (idx reg) lat x4", X4("vpermpd %%zmm0,%%zmm9,%%zmm0"));
    BENCH("vpermt2pd zmm lat x4", X4("vpermt2pd %%zmm8,%%zmm9,%%zmm0"));
    BENCH("vpermpd ymm imm lat x4", X4("vpermpd $0x1b,%%ymm0,%%ymm0"));
    BENCH("vperm2f128 ymm lat x4", X4("vperm2f128 $0x21,%%ymm8,%%ymm0,%%ymm0"));
    BENCH("vshufpd ymm lat x4", X4("vshufpd $5,%%ymm8,%%ymm0,%%ymm0"));
    BENCH("unpcklpd xmm lat x4", X4("unpcklpd %%xmm8,%%xmm0"));
    BENCH("shufpd xmm lat x4", X4("shufpd $1,%%xmm8,%%xmm0"));
    BENCH("vaddpd zmm lat x4", X4("vaddpd %%zmm8,%%zmm0,%%zmm0"));
    BENCH("addpd xmm lat x4", X4("addpd %%xmm8,%%xmm0"));
    BENCH("vmulpd ymm lat x4", X4("vmulpd %%ymm8,%%ymm0,%%ymm0"));
    BENCH("store xmm/load xmm fwd x4", X4("movapd %%xmm0,(%%rsp)\n movapd (%%rsp),%%xmm0"));
    BENCH("store ymm/load ymm fwd x4", X4("vmovupd %%ymm0,-64(%%rsp)\n vmovupd -64(%%rsp),%%ymm0"));
    return 0;
}
