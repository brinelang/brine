pub const SCALE: i64 = 65536;
pub const MAX_POS: i64 = 1000 * 65536;
pub const MAX_VEL: i64 = 100 * 65536;
pub const MAX_ACC: i64 = 50 * 65536;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Body {
    pub pos: i64,
    pub vel: i64,
}

pub fn clamp_i64(x: i64, lo: i64, hi: i64) -> i64 {
    if x < lo {
        lo
    } else if x > hi {
        hi
    } else {
        x
    }
}

pub fn step_body(b: Body, acc: i64, dt: i64) -> Body {
    let dv = (acc * dt) / SCALE;
    let v_next = clamp_i64(b.vel + dv, -MAX_VEL, MAX_VEL);
    let dp = (v_next * dt) / SCALE;
    let p_next = clamp_i64(b.pos + dp, -MAX_POS, MAX_POS);
    Body { pos: p_next, vel: v_next }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_step_body() {
        let b = Body { pos: 0, vel: SCALE };
        let b2 = step_body(b, SCALE * 2, SCALE / 2);
        assert_eq!(b2.vel, SCALE * 2);
        assert_eq!(b2.pos, SCALE);
    }
}
