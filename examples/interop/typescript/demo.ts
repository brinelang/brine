// Call the verified Brine ledger module from TypeScript/Bun using the
// auto-generated `ledger.ts` (`bun:ffi`) bindings.
import { resolve } from "node:path";

const dir = process.argv[2] ? resolve(process.argv[2]) : process.cwd();
const ledger = await import(resolve(dir, "ledger.ts"));

function assert(cond: unknown, msg: string): void {
  if (!cond) throw new Error("assertion failed: " + msg);
}

const alice = { id: 1n, balance: 500n, limit: 1000n };
const bob = { id: 2n, balance: 200n, limit: 1000n };
const updated = ledger.transfer_credit(alice, bob, 150n);
assert(updated.id === 2n && updated.balance === 350n && updated.limit === 1000n, "transfer_credit");

let threw = false;
try {
  ledger.transfer_credit({ id: 3n, balance: 2000n, limit: 1000n }, bob, 10n);
} catch (e: any) {
  threw = String(e?.message ?? e).includes("invariant failed");
}
assert(threw, "expected invariant failure");

threw = false;
try {
  ledger.transfer_credit(alice, bob, -1n);
} catch (e: any) {
  threw = String(e?.message ?? e).includes("precondition failed");
}
assert(threw, "expected precondition failure");

// Out-of-range 64-bit integer must be rejected BEFORE marshalling
threw = false;
try {
  ledger.transfer_credit(alice, bob, (1n << 64n) + 1n);
} catch (e: any) {
  threw = e instanceof RangeError;
}
assert(threw, "expected RangeError for 2^64+1 transfer amount");

threw = false;
try {
  ledger.split_payment((1n << 64n) + 5n, 1n);
} catch (e: any) {
  threw = e instanceof RangeError;
}
assert(threw, "expected RangeError for 2^64+5 split_payment");

const shares = ledger.split_payment(100n, 3n);
assert(shares.length === 3 && shares[0] === 34n && shares[1] === 33n && shares[2] === 33n, "split_payment");

const goodPkt = new Uint8Array([0x42, 0x52, 1, 2, 0x01, 0x00, 0x00, 0x2A]);
assert(ledger.parse_packet_sum(goodPkt) === 298n, "parse_packet_sum valid");

threw = false;
try {
  ledger.parse_packet_sum(new Uint8Array([0x42, 0x52, 1, 5, 0x00]));
} catch (e: any) {
  threw = String(e?.message ?? e).includes("truncated");
}
assert(threw, "expected truncated packet error");

assert(ledger.format_receipt("INV", 4200n) === "INV:4200", "format_receipt");
assert(ledger.format_receipt("", 0n) === ":0", "format_receipt empty tag");
threw = false;
try {
  ledger.parse_packet_sum(new Uint8Array(0));
} catch (e: any) {
  threw = String(e?.message ?? e).includes("too short");
}
assert(threw, "expected empty packet error");
console.log("ts_ffi_ok");
