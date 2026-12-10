/* micro-benchmarks: latency and throughput of sqrt/div at each width, in core cycles (calibrated by a 1-cycle add chain) */
#include <stdio.h>
#include <stdint.h>
#include <windows.h>
static double now(void) { LARGE_INTEGER f, c; QueryPerformanceFrequency(&f); QueryPerformanceCounter(&c); return (double)c.QuadPart / f.QuadPart; }
#define ITERS 100000000L
static double cyc;
#define BENCH(name, setup, body) do { setup; double t0 = now(); for (long i = 0; i < ITERS; i++) { __asm__ volatile(body ::: "xmm0","xmm1","xmm2","xmm3","xmm4","xmm5","xmm6","xmm7","xmm8","xmm9","xmm10","xmm11", "memory"); } double t = now() - t0; printf("%-28s %6.2f cycles/iter\n", name, t / ITERS / cyc); } while (0)
int main(void) {
    double t0 = now();
    long x = 0;
    for (long i = 0; i < ITERS; i++) __asm__ volatile("add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0\n add $1,%0" : "+r"(x));
    cyc = (now() - t0) / ITERS / 10;  /* ~ seconds per cycle (plus loop overhead hidden) */
    printf("clock ~ %.2f GHz\n", 1e-9 / cyc);
    __asm__ volatile("vxorpd %%xmm0,%%xmm0,%%xmm0; mov $0x4000000000000000,%%rax; vmovq %%rax,%%xmm0; vbroadcastsd %%xmm0,%%zmm0; vmovapd %%zmm0,%%zmm1; vmovapd %%zmm0,%%zmm2;vmovapd %%zmm0,%%zmm3;vmovapd %%zmm0,%%zmm4;vmovapd %%zmm0,%%zmm5;vmovapd %%zmm0,%%zmm6;vmovapd %%zmm0,%%zmm7; vmovapd %%zmm0,%%zmm8" ::: "rax","xmm0","xmm1","xmm2","xmm3","xmm4","xmm5","xmm6","xmm7","xmm8");
    /* latency: sqrt of a value into itself keeps it ~1-2; use x=sqrt(x) chain (converges to 1, never denormal) */
    BENCH("sqrtsd lat (x4)", , "vsqrtsd %%xmm0,%%xmm0,%%xmm0\n vsqrtsd %%xmm0,%%xmm0,%%xmm0\n vsqrtsd %%xmm0,%%xmm0,%%xmm0\n vsqrtsd %%xmm0,%%xmm0,%%xmm0");
    BENCH("sqrtsd tput (x8 indep)", , "vsqrtsd %%xmm8,%%xmm8,%%xmm0\n vsqrtsd %%xmm8,%%xmm8,%%xmm1\n vsqrtsd %%xmm8,%%xmm8,%%xmm2\n vsqrtsd %%xmm8,%%xmm8,%%xmm3\n vsqrtsd %%xmm8,%%xmm8,%%xmm4\n vsqrtsd %%xmm8,%%xmm8,%%xmm5\n vsqrtsd %%xmm8,%%xmm8,%%xmm6\n vsqrtsd %%xmm8,%%xmm8,%%xmm7");
    BENCH("sqrtpd xmm tput (x8)", , "vsqrtpd %%xmm8,%%xmm0\n vsqrtpd %%xmm8,%%xmm1\n vsqrtpd %%xmm8,%%xmm2\n vsqrtpd %%xmm8,%%xmm3\n vsqrtpd %%xmm8,%%xmm4\n vsqrtpd %%xmm8,%%xmm5\n vsqrtpd %%xmm8,%%xmm6\n vsqrtpd %%xmm8,%%xmm7");
    BENCH("sqrtpd ymm tput (x8)", , "vsqrtpd %%ymm8,%%ymm0\n vsqrtpd %%ymm8,%%ymm1\n vsqrtpd %%ymm8,%%ymm2\n vsqrtpd %%ymm8,%%ymm3\n vsqrtpd %%ymm8,%%ymm4\n vsqrtpd %%ymm8,%%ymm5\n vsqrtpd %%ymm8,%%ymm6\n vsqrtpd %%ymm8,%%ymm7");
    BENCH("sqrtpd zmm tput (x8)", , "vsqrtpd %%zmm8,%%zmm0\n vsqrtpd %%zmm8,%%zmm1\n vsqrtpd %%zmm8,%%zmm2\n vsqrtpd %%zmm8,%%zmm3\n vsqrtpd %%zmm8,%%zmm4\n vsqrtpd %%zmm8,%%zmm5\n vsqrtpd %%zmm8,%%zmm6\n vsqrtpd %%zmm8,%%zmm7");
    BENCH("sqrtpd zmm lat (x4)", , "vsqrtpd %%zmm0,%%zmm0\n vsqrtpd %%zmm0,%%zmm0\n vsqrtpd %%zmm0,%%zmm0\n vsqrtpd %%zmm0,%%zmm0");
    /* div: x = x / 1 chain; zmm8 = 2.0 stays 2.0 under x=x/x? use divisor zmm9=1.0 */
    __asm__ volatile("mov $0x3ff0000000000000,%%rax; vmovq %%rax,%%xmm9; vbroadcastsd %%xmm9,%%zmm9" ::: "rax","xmm9");
    BENCH("divsd lat (x4)", , "vdivsd %%xmm9,%%xmm0,%%xmm0\n vdivsd %%xmm9,%%xmm0,%%xmm0\n vdivsd %%xmm9,%%xmm0,%%xmm0\n vdivsd %%xmm9,%%xmm0,%%xmm0");
    BENCH("divsd tput (x8)", , "vdivsd %%xmm9,%%xmm8,%%xmm0\n vdivsd %%xmm9,%%xmm8,%%xmm1\n vdivsd %%xmm9,%%xmm8,%%xmm2\n vdivsd %%xmm9,%%xmm8,%%xmm3\n vdivsd %%xmm9,%%xmm8,%%xmm4\n vdivsd %%xmm9,%%xmm8,%%xmm5\n vdivsd %%xmm9,%%xmm8,%%xmm6\n vdivsd %%xmm9,%%xmm8,%%xmm7");
    BENCH("divpd xmm tput (x8)", , "vdivpd %%xmm9,%%xmm8,%%xmm0\n vdivpd %%xmm9,%%xmm8,%%xmm1\n vdivpd %%xmm9,%%xmm8,%%xmm2\n vdivpd %%xmm9,%%xmm8,%%xmm3\n vdivpd %%xmm9,%%xmm8,%%xmm4\n vdivpd %%xmm9,%%xmm8,%%xmm5\n vdivpd %%xmm9,%%xmm8,%%xmm6\n vdivpd %%xmm9,%%xmm8,%%xmm7");
    BENCH("divpd ymm tput (x8)", , "vdivpd %%ymm9,%%ymm8,%%ymm0\n vdivpd %%ymm9,%%ymm8,%%ymm1\n vdivpd %%ymm9,%%ymm8,%%ymm2\n vdivpd %%ymm9,%%ymm8,%%ymm3\n vdivpd %%ymm9,%%ymm8,%%ymm4\n vdivpd %%ymm9,%%ymm8,%%ymm5\n vdivpd %%ymm9,%%ymm8,%%ymm6\n vdivpd %%ymm9,%%ymm8,%%ymm7");
    BENCH("divpd zmm tput (x8)", , "vdivpd %%zmm9,%%zmm8,%%zmm0\n vdivpd %%zmm9,%%zmm8,%%zmm1\n vdivpd %%zmm9,%%zmm8,%%zmm2\n vdivpd %%zmm9,%%zmm8,%%zmm3\n vdivpd %%zmm9,%%zmm8,%%zmm4\n vdivpd %%zmm9,%%zmm8,%%zmm5\n vdivpd %%zmm9,%%zmm8,%%zmm6\n vdivpd %%zmm9,%%zmm8,%%zmm7");
    BENCH("divpd zmm lat (x4)", , "vdivpd %%zmm9,%%zmm0,%%zmm0\n vdivpd %%zmm9,%%zmm0,%%zmm0\n vdivpd %%zmm9,%%zmm0,%%zmm0\n vdivpd %%zmm9,%%zmm0,%%zmm0");
    BENCH("sqrtsd+divsd mixed tput x4+4", , "vsqrtsd %%xmm8,%%xmm8,%%xmm0\n vdivsd %%xmm9,%%xmm8,%%xmm1\n vsqrtsd %%xmm8,%%xmm8,%%xmm2\n vdivsd %%xmm9,%%xmm8,%%xmm3\n vsqrtsd %%xmm8,%%xmm8,%%xmm4\n vdivsd %%xmm9,%%xmm8,%%xmm5\n vsqrtsd %%xmm8,%%xmm8,%%xmm6\n vdivsd %%xmm9,%%xmm8,%%xmm7");
    BENCH("addpd lat (x8)", , "vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0\n vaddpd %%zmm9,%%zmm0,%%zmm0");
    BENCH("mulpd lat (x8)", , "vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0\n vmulpd %%zmm9,%%zmm0,%%zmm0");
    return 0;
}
