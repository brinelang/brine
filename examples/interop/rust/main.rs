// Call the verified Brine ledger module from Rust using the auto-generated
// `ledger.rs` bindings (zero manual `extern "C"` boilerplate).
mod ledger;

use ledger::Account;

fn main() {
    let alice = Account { id: 1, balance: 500, limit: 1000 };
    let bob = Account { id: 2, balance: 200, limit: 1000 };
    let updated = ledger::transfer_credit(alice, bob, 150).expect("valid transfer");
    assert_eq!(updated, Account { id: 2, balance: 350, limit: 1000 });

    // Broken struct invariant rejected at FFI edge.
    let bogus = Account { id: 3, balance: 2000, limit: 1000 };
    let err = ledger::transfer_credit(bogus, bob, 10).unwrap_err();
    assert!(err.contains("invariant failed"), "unexpected error: {}", err);

    // Broken precondition rejected at FFI edge.
    let err2 = ledger::transfer_credit(alice, bob, -10).unwrap_err();
    assert!(err2.contains("precondition failed"), "unexpected error: {}", err2);

    let shares = ledger::split_payment(100, 3).expect("valid split");
    assert_eq!(shares, vec![34, 33, 33]);

    let good_pkt: [u8; 8] = [0x42, 0x52, 1, 2, 0x01, 0x00, 0x00, 0x2A];
    assert_eq!(ledger::parse_packet_sum(&good_pkt).expect("valid pkt"), 298);

    let bad_pkt: [u8; 5] = [0x42, 0x52, 1, 5, 0x00];
    let err3 = ledger::parse_packet_sum(&bad_pkt).unwrap_err();
    assert!(err3.contains("truncated"), "unexpected error: {}", err3);

    assert_eq!(ledger::format_receipt("INV", 4200).expect("receipt"), "INV:4200");
    println!("rust_ok");
}
