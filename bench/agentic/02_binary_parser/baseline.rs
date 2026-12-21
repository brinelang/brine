#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct FrameHeader {
    pub version: i64,
    pub msg_type: i64,
    pub payload_offset: usize,
    pub payload_len: usize,
}

pub fn parse_header(buf: &[u8]) -> Result<FrameHeader, &'static str> {
    if buf.len() < 6 {
        return Err("frame shorter than 6-byte header");
    }
    if buf[0] != 66 || buf[1] != 82 {
        return Err("bad magic");
    }
    let ver = buf[2] as i64;
    if ver != 1 && ver != 2 {
        return Err("unsupported version");
    }
    let mtype = buf[3] as i64;
    let plen = (buf[4] as usize) * 256 + (buf[5] as usize);
    if buf.len() - 6 < plen {
        return Err("truncated payload");
    }
    Ok(FrameHeader {
        version: ver,
        msg_type: mtype,
        payload_offset: 6,
        payload_len: plen,
    })
}

pub fn payload_checksum(buf: &[u8]) -> Result<i64, &'static str> {
    let hdr = parse_header(buf)?;
    let mut acc: i64 = 0;
    for i in 0..hdr.payload_len {
        acc = (acc + buf[hdr.payload_offset + i] as i64) % 65536;
    }
    Ok(acc)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_binary_protocol_parser() {
        let pkt = [66u8, 82, 1, 7, 0, 3, 10, 20, 30];
        let h = parse_header(&pkt).unwrap();
        assert_eq!(h.version, 1);
        assert_eq!(h.msg_type, 7);
        assert_eq!(h.payload_len, 3);
        assert_eq!(payload_checksum(&pkt).unwrap(), 60);
        assert!(parse_header(&[66, 82, 1, 0, 0, 10, 1]).is_err());
        assert!(parse_header(&[]).is_err());
    }
}
