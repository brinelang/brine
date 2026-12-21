#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RingState {
    pub cap: usize,
    pub head: usize,
    pub count: usize,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct RingStep {
    pub slot: usize,
    pub state: RingState,
}

pub fn ring_push_slot(st: RingState) -> Result<RingStep, &'static str> {
    if st.count >= st.cap {
        return Err("ring buffer full");
    }
    let slot = (st.head + st.count) % st.cap;
    Ok(RingStep {
        slot,
        state: RingState {
            cap: st.cap,
            head: st.head,
            count: st.count + 1,
        },
    })
}

pub fn ring_pop_slot(st: RingState) -> Result<RingStep, &'static str> {
    if st.count == 0 {
        return Err("ring buffer empty");
    }
    let slot = st.head;
    let next_head = (st.head + 1) % st.cap;
    Ok(RingStep {
        slot,
        state: RingState {
            cap: st.cap,
            head: next_head,
            count: st.count - 1,
        },
    })
}

pub fn par_drain_sum(buf: &[i64], st: RingState) -> i64 {
    let mut total: i64 = 0;
    for k in 0..st.count {
        let v = buf[(st.head + k) % st.cap].clamp(-1_000_000, 1_000_000);
        total += v;
    }
    total
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_ring_buffer() {
        let s0 = RingState { cap: 4, head: 2, count: 0 };
        let st1 = ring_push_slot(s0).unwrap();
        assert_eq!(st1.slot, 2);
        let st2 = ring_push_slot(st1.state).unwrap();
        assert_eq!(st2.slot, 3);
        let st3 = ring_push_slot(st2.state).unwrap();
        assert_eq!(st3.slot, 0);
        assert_eq!(par_drain_sum(&[30, 0, 10, 20], st3.state), 60);
        let pop = ring_pop_slot(st3.state).unwrap();
        assert_eq!(pop.slot, 2);
        assert_eq!(pop.state.head, 3);
        assert_eq!(pop.state.count, 2);
    }
}
