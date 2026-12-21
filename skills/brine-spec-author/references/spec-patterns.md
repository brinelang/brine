# Brine `RULES.br` Specification Patterns

Reusable, implementation-independent templates for high-stakes systems boundaries.

## 1. Financial Ledger Conservation & No Overdraft
```brine
import ledger

rule "transfer conserves total funds and prevents overdraft" for a: int, b: int, amt: int:
    requires 0 <= a <= 1_000_000_000
    requires 0 <= b <= 1_000_000_000
    requires 0 <= amt <= 1_000_000_000
    effects ledger: none
    let res = ledger.transfer(a, b, amt)
    match res:
        case Ok((a2, b2)):
            prove a2 >= 0 and b2 >= 0
            prove a2 + b2 == a + b
            prove a2 == a - amt and b2 == b + amt
        case Err(_):
            prove amt > a
```

## 2. Crash-Free Binary Protocol Parser
```brine
import parser_mod

rule "header parser never panics on arbitrary bytes" for buf: [u8]:
    requires len(buf) <= 65536
    effects parser_mod: none
    proven parser_mod.parse_header
    let h = parser_mod.parse_header(buf)
    match h:
        case Ok(hdr):
            prove hdr.payload_len >= 0
            prove hdr.offset + hdr.payload_len <= len(buf)
        case Err(_):
            pass
```

## 3. Pure Authorization / Policy Evaluator
```brine
import policy

rule "policy evaluation is pure and monotonic in privilege" for role: int, resource: int:
    requires 0 <= role <= 3
    requires 0 <= resource <= 100
    effects policy: none
    proven policy.allow
    if role < 3 and policy.allow(role, resource):
        prove policy.allow(role + 1, resource)
```

## 4. Locking Individual Contracts in Source (`# @locked`)
```brine
# @locked
struct Account:
    balance: int
    limit: int
    invariant self.balance >= 0
    invariant self.limit >= 0

# @locked
export fn withdraw(acc: Account, amt: int) -> Result[Account, str]:
    requires amt >= 0
    ensures result.is_err() or result.unwrap().balance == acc.balance - amt
    # Agent may freely edit the body below without breaking `brine.lock`
    if amt > acc.balance or amt > acc.limit:
        return Err("declined")
    return Ok(Account(balance=acc.balance - amt, limit=acc.limit))
```

## 5. Locking Verbatim Regions (`# @locked-start` .. `# @locked-end`)
```brine
# @locked-start protocol-constants
const PROTOCOL_VERSION = 1
const MAX_FRAME_BYTES = 4096
# @locked-end
```
