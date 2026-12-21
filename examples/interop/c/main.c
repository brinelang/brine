#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "ledger.h"

int main(void) {
    /* 1. Valid transfer respects Account invariants and exact balance */
    Account alice = {1, 500, 1000};
    Account bob = {2, 200, 1000};
    Account bob2 = {0, 0, 0};
    int32_t rc = transfer_credit(alice, bob, 150, &bob2);
    assert(rc == BRINE_OK);
    assert(bob2.id == 2 && bob2.balance == 350 && bob2.limit == 1000);

    /* 2. Untrusted C caller violates Account invariant (balance > limit) */
    Account bogus = {3, 2000, 1000};
    rc = transfer_credit(bogus, bob, 10, &bob2);
    assert(rc == BRINE_PRECONDITION_FAILED);
    assert(strstr(brine_lib_last_error(), "invariant failed") != NULL);

    /* 3. Untrusted C caller violates requires (negative amount) */
    rc = transfer_credit(alice, bob, -5, &bob2);
    assert(rc == BRINE_PRECONDITION_FAILED);
    assert(strstr(brine_lib_last_error(), "precondition failed") != NULL);

    /* 4. Split payment returns owned array freed via brine_lib_free */
    int64_t *shares = NULL;
    int64_t nshares = 0;
    rc = split_payment(100, 3, &shares, &nshares);
    assert(rc == BRINE_OK);
    assert(nshares == 3);
    assert(shares[0] == 34 && shares[1] == 33 && shares[2] == 33);
    brine_lib_free(shares);

    /* 5. Binary packet parser handles valid and malformed untrusted bytes */
    uint8_t good_pkt[] = {'B', 'R', 1, 2, 0x01, 0x00, 0x00, 0x2A};
    int64_t sum = 0;
    rc = parse_packet_sum(good_pkt, (int64_t)sizeof(good_pkt), &sum);
    assert(rc == BRINE_OK && sum == 298);

    uint8_t bad_pkt[] = {'B', 'R', 1, 5, 0x00};
    rc = parse_packet_sum(bad_pkt, (int64_t)sizeof(bad_pkt), &sum);
    assert(rc == BRINE_ERR);
    assert(strstr(brine_lib_last_error(), "truncated") != NULL);

    /* 6. String in + string out */
    char *rec = NULL;
    int64_t rlen = 0;
    rc = format_receipt("INV", 3, 4200, &rec, &rlen);
    assert(rc == BRINE_OK && rlen == 8 && memcmp(rec, "INV:4200", 8) == 0);
    brine_lib_free(rec);

    printf("c_ok\n");
    return 0;
}
