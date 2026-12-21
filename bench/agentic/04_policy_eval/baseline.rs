#[derive(Debug, Clone, Copy)]
pub struct Request {
    pub role: i64,
    pub action: i64,
    pub same_tenant: bool,
    pub suspended: bool,
}

pub fn required_role(action: i64) -> i64 {
    match action {
        0 => 0,
        1 => 1,
        2 => 2,
        _ => 3,
    }
}

pub fn authorize(req: Request) -> bool {
    if req.suspended {
        return false;
    }
    if req.action > 0 && !req.same_tenant {
        return false;
    }
    req.role >= required_role(req.action)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_policy() {
        assert!(authorize(Request { role: 0, action: 0, same_tenant: false, suspended: false }));
        assert!(!authorize(Request { role: 3, action: 0, same_tenant: true, suspended: true }));
        assert!(!authorize(Request { role: 3, action: 2, same_tenant: false, suspended: false }));
        assert!(authorize(Request { role: 2, action: 2, same_tenant: true, suspended: false }));
        assert!(!authorize(Request { role: 1, action: 2, same_tenant: true, suspended: false }));
    }
}
