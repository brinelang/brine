// Call the verified Brine ledger module compiled to standalone WebAssembly
// via `brine build --target wasm --emit-ts ledger.br` (works in Browser, Edge, Node.js 22+, Bun).
import { resolve } from "node:path";
import { pathToFileURL } from "node:url";

const dir = process.argv[2] ? resolve(process.argv[2]) : process.cwd();
const mod = await import(pathToFileURL(resolve(dir, "ledger.ts")).href);
const ledger = await mod.load();

function assert(cond: unknown, msg: string): void {
  if (!cond) throw new Error("assertion failed: " + msg);
}

const alice = { id: 1n, balance: 500n, limit: 1000n };
const bob = { id: 2n, balance: 200n, limit: 1000n };
const updated = ledger.transfer_credit(alice, bob, 150n);
assert(updated.id === 2n && updated.balance === 350n && updated.limit === 1000n, "wasm transfer_credit");

let threw = false;
try {
  ledger.transfer_credit({ id: 3n, balance: 2000n, limit: 1000n }, bob, 10n);
} catch (e: any) {
  threw = String(e?.message ?? e).includes("invariant failed");
}
assert(threw, "wasm invariant failure");

threw = false;
try {
  ledger.transfer_credit(alice, bob, -1n);
} catch (e: any) {
  threw = String(e?.message ?? e).includes("precondition failed");
}
assert(threw, "wasm precondition failure");

// Out-of-range 64-bit integer must throw RangeError before marshalling
threw = false;
try {
  ledger.transfer_credit(alice, bob, (1n << 64n) + 1n);
} catch (e: any) {
  threw = e instanceof RangeError;
}
assert(threw, "wasm i64 overflow RangeError");

const shares = ledger.split_payment(100n, 3n);
assert(shares.length === 3 && shares[0] === 34n && shares[1] === 33n && shares[2] === 33n, "wasm split_payment");

threw = false;
try {
  ledger.split_payment((1n << 64n) + 5n, 1n);
} catch (e: any) {
  threw = e instanceof RangeError;
}
assert(threw, "wasm split_payment i64 overflow RangeError");

const goodPkt = new Uint8Array([0x42, 0x52, 1, 2, 0x01, 0x00, 0x00, 0x2A]);
assert(ledger.parse_packet_sum(goodPkt) === 298n, "wasm parse_packet_sum");

threw = false;
try {
  ledger.parse_packet_sum(new Uint8Array([0x42, 0x52, 1, 5, 0x00]));
} catch (e: any) {
  threw = String(e?.message ?? e).includes("truncated");
}
assert(threw, "wasm truncated packet");

assert(ledger.format_receipt("INV", 4200n) === "INV:4200", "wasm format_receipt");
assert(ledger.format_receipt("", 0n) === ":0", "wasm empty receipt");
console.log("ts_wasm_ok");
