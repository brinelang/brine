#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LedgerPair {
    pub from_bal: i64,
    pub to_bal: i64,
}

pub const MAX_BAL: i64 = 1_000_000_000_000;

pub fn transfer(from_bal: i64, to_bal: i64, amount: i64) -> Result<LedgerPair, &'static str> {
    if amount < 0 || amount > from_bal {
        return Err("insufficient funds");
    }
    if to_bal > MAX_BAL - amount {
        return Err("recipient balance limit exceeded");
    }
    Ok(LedgerPair {
        from_bal: from_bal - amount,
        to_bal: to_bal + amount,
    })
}

pub fn split_conserving(total: i64, parts: i64) -> Vec<i64> {
    let mut remaining = total;
    let mut out = Vec::with_capacity(parts as usize);
    for i in 0..parts {
        let left = parts - i;
        let share = if left == 1 { remaining } else { remaining / left };
        out.push(share);
        remaining -= share;
    }
    out
}

pub fn split_sum(total: i64, parts: i64) -> i64 {
    split_conserving(total, parts).into_iter().sum()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_transfer_and_split() {
        let r = transfer(500, 200, 150).unwrap();
        assert_eq!(r.from_bal, 350);
        assert_eq!(r.to_bal, 350);
        assert_eq!(r.from_bal + r.to_bal, 700);
        assert!(transfer(100, 200, 150).is_err());
        assert_eq!(split_conserving(100, 3), vec![33, 33, 34]);
        assert_eq!(split_sum(100, 3), 100);
        assert_eq!(split_sum(1000, 4), 1000);
    }
}
