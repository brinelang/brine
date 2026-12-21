"""Call the verified Brine ledger module from Python with zero manual glue."""
from __future__ import annotations

import sys
from pathlib import Path

# Add build output directory containing generated ledger.py + shared library.
if len(sys.argv) > 1:
    sys.path.insert(0, str(Path(sys.argv[1]).resolve()))

import ledger


def main() -> None:
    alice = ledger.Account(id=1, balance=500, limit=1000)
    bob = ledger.Account(id=2, balance=200, limit=1000)
    updated = ledger.transfer_credit(alice, bob, 150)
    assert updated.id == 2 and updated.balance == 350 and updated.limit == 1000

    # Untrusted caller violating Account invariant is rejected at the FFI boundary.
    try:
        ledger.transfer_credit(ledger.Account(id=3, balance=2000, limit=1000), bob, 10)
        raise AssertionError("expected ValueError for broken invariant")
    except ValueError as err:
        assert "invariant failed" in str(err), str(err)

    # Untrusted caller violating precondition is rejected at the FFI boundary.
    try:
        ledger.transfer_credit(alice, bob, 0)
        raise AssertionError("expected ValueError for broken precondition")
    except ValueError as err:
        assert "precondition failed" in str(err), str(err)

    with ledger.split_payment(100, 3) as shares:
        assert shares.tolist() == [34, 33, 33]

    assert ledger.parse_packet_sum(bytes([0x42, 0x52, 1, 2, 0x01, 0x00, 0x00, 0x2A])) == 298
    try:
        ledger.parse_packet_sum(bytes([0x42, 0x52, 1, 5, 0x00]))
        raise AssertionError("expected ValueError for truncated packet")
    except ValueError as err:
        assert "truncated" in str(err), str(err)

    assert ledger.format_receipt("INV", 4200) == "INV:4200"
    print("python_ok")


if __name__ == "__main__":
    main()
