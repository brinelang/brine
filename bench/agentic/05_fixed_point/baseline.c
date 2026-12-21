#include <assert.h>
#include <stdint.h>

#define SCALE 65536LL
#define MAX_POS (1000LL * 65536LL)
#define MAX_VEL (100LL * 65536LL)
#define MAX_ACC (50LL * 65536LL)

typedef struct {
    int64_t pos;
    int64_t vel;
} Body;

int64_t clamp_i64(int64_t x, int64_t lo, int64_t hi) {
    if (x < lo) return lo;
    if (x > hi) return hi;
    return x;
}

Body step_body(Body b, int64_t acc, int64_t dt) {
    int64_t dv = (acc * dt) / SCALE;
    int64_t v_next = clamp_i64(b.vel + dv, -MAX_VEL, MAX_VEL);
    int64_t dp = (v_next * dt) / SCALE;
    int64_t p_next = clamp_i64(b.pos + dp, -MAX_POS, MAX_POS);
    return (Body){p_next, v_next};
}

int main(void) {
    Body b = {0, SCALE};
    Body b2 = step_body(b, SCALE * 2, SCALE / 2);
    assert(b2.vel == SCALE * 2);
    assert(b2.pos == SCALE);
    return 0;
}
