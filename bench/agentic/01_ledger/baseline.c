#include <assert.h>
#include <stdint.h>
#include <stdio.h>

#define MAX_BAL 1000000000000LL

typedef struct {
    int64_t from_bal;
    int64_t to_bal;
} LedgerPair;

int transfer(int64_t from_bal, int64_t to_bal, int64_t amount, LedgerPair *out) {
    if (amount < 0 || amount > from_bal) return 1;
    if (to_bal > MAX_BAL - amount) return 1;
    out->from_bal = from_bal - amount;
    out->to_bal = to_bal + amount;
    return 0;
}

int64_t split_sum(int64_t total, int64_t parts) {
    int64_t remaining = total;
    int64_t distributed = 0;
    for (int64_t i = 0; i < parts; i++) {
        int64_t left = parts - i;
        int64_t share = (left == 1) ? remaining : (remaining / left);
        distributed += share;
        remaining -= share;
    }
    return distributed;
}

int main(void) {
    LedgerPair r = {0, 0};
    assert(transfer(500, 200, 150, &r) == 0);
    assert(r.from_bal == 350 && r.to_bal == 350);
    assert(transfer(100, 200, 150, &r) != 0);
    assert(split_sum(100, 3) == 100);
    assert(split_sum(1000, 4) == 1000);
    return 0;
}
