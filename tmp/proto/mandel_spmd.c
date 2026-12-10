#include <stdio.h>
#include <stdint.h>
#ifndef W
#define W 4
#endif
typedef double vd __attribute__((vector_size(W*8)));
typedef int64_t vi __attribute__((vector_size(W*8)));
int main(void) {
    int n = 4000;
    long long count = 0;
    for (int py = 0; py < n; py++) {
        double ci = 2.0 * (double)py / (double)n - 1.0;
        int px = 0;
        for (; px + W <= n; px += W) {
            vd cr, zr = {0}, zi = {0}, civ;
            for (int l = 0; l < W; l++) { cr[l] = 2.0 * (double)(px + l) / (double)n - 1.5; civ[l] = ci; }
            vi active = ~(vi){0};  /* all -1 */
            for (int i = 0; i < 50; i++) {
                vd tr = zr * zr - zi * zi + cr;
                vd nzi = 2.0 * zr * zi + civ;
                zr = (vd)(((vi)tr & active) | ((vi)zr & ~active)); 
                zi = (vd)(((vi)nzi & active) | ((vi)zi & ~active));
                vi out = (zr * zr + zi * zi > 4.0);
                active &= ~out;
                long long any = 0; for (int l = 0; l < W; l++) any |= active[l];
                if (!any) break;
            }
            for (int l = 0; l < W; l++) count += active[l] != 0;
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
    printf("%lld\n", count);
    return 0;
}
