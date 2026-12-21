#include <assert.h>
#include <stddef.h>
#include <stdint.h>
#ifdef _WIN32
#include <windows.h>
#else
#include <pthread.h>
#endif

typedef struct {
    size_t cap;
    size_t head;
    size_t count;
} RingState;

typedef struct {
    size_t slot;
    RingState state;
} RingStep;

int ring_push_slot(RingState st, RingStep *out) {
    if (st.count >= st.cap) return 1;
    out->slot = (st.head + st.count) % st.cap;
    out->state.cap = st.cap;
    out->state.head = st.head;
    out->state.count = st.count + 1;
    return 0;
}

int ring_pop_slot(RingState st, RingStep *out) {
    if (st.count == 0) return 1;
    out->slot = st.head;
    out->state.cap = st.cap;
    out->state.head = (st.head + 1) % st.cap;
    out->state.count = st.count - 1;
    return 0;
}

int64_t par_drain_sum(const int64_t *buf, RingState st) {
    int64_t total = 0;
    for (size_t k = 0; k < st.count; k++) {
        int64_t v = buf[(st.head + k) % st.cap];
        if (v < -1000000) v = -1000000;
        if (v > 1000000) v = 1000000;
        total += v;
    }
    return total;
}

int main(void) {
    RingState s0 = {4, 2, 0};
    RingStep st1, st2, st3, pop;
    assert(ring_push_slot(s0, &st1) == 0 && st1.slot == 2);
    assert(ring_push_slot(st1.state, &st2) == 0 && st2.slot == 3);
    assert(ring_push_slot(st2.state, &st3) == 0 && st3.slot == 0);
    int64_t buf[] = {30, 0, 10, 20};
    assert(par_drain_sum(buf, st3.state) == 60);
    assert(ring_pop_slot(st3.state, &pop) == 0 && pop.slot == 2 && pop.state.head == 3);
    return 0;
}
