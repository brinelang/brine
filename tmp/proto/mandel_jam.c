#include <stdio.h>
#include <stdint.h>
#include <stdbool.h>
#ifndef W
#define W 4
#endif
int main(void) {
    int64_t n = 4000;
    int64_t count = 0;
    for (int64_t py = 0; py < n; py++) {
        double ci = 2.0 * (double)py / (double)n - 1.0;
        int64_t px = 0;
        for (; px + W <= n; px += W) {
            double cr[W], zr[W], zi[W]; bool act[W]; int64_t it[W];
            for (int l = 0; l < W; l++) { cr[l] = 2.0 * (double)(px + l) / (double)n - 1.5; zr[l] = 0; zi[l] = 0; act[l] = 1; it[l] = 0; }
            for (;;) {
                bool any = 0;
                for (int l = 0; l < W; l++) {
                    bool a = act[l] && it[l] < 50;
                    double tr = zr[l] * zr[l] - zi[l] * zi[l] + cr[l];
                    double nzi = 2.0 * zr[l] * zi[l] + ci;
                    zr[l] = a ? tr : zr[l];
                    zi[l] = a ? nzi : zi[l];
                    bool out = a && (zr[l] * zr[l] + zi[l] * zi[l] > 4.0);
                    act[l] = act[l] && !out;
                    it[l] += a && !out;
                    any |= a && !out && it[l] < 50;
                }
                if (!any) break;
            }
            for (int l = 0; l < W; l++) count += act[l];
        }
        for (; px < n; px++) {
            double cr = 2.0 * (double)px / (double)n - 1.5;
            double zr = 0.0, zi = 0.0; int inside = 1;
            for (int i = 0; i < 50; i++) {
                double tr = zr * zr - zi * zi + cr; zi = 2.0 * zr * zi + ci; zr = tr;
                if (zr * zr + zi * zi > 4.0) { inside = 0; break; }
            }
            if (inside) count++;
        }
    }
    printf("%lld\n", (long long)count);
    return 0;
}
