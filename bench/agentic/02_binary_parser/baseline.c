#include <assert.h>
#include <stddef.h>
#include <stdint.h>

typedef struct {
    int64_t version;
    int64_t msg_type;
    size_t payload_offset;
    size_t payload_len;
} FrameHeader;

int parse_header(const uint8_t *buf, size_t len, FrameHeader *out) {
    if (len < 6) return 1;
    if (buf[0] != 66 || buf[1] != 82) return 1;
    int64_t ver = buf[2];
    if (ver != 1 && ver != 2) return 1;
    size_t plen = ((size_t)buf[4] << 8) | (size_t)buf[5];
    if (len - 6 < plen) return 1;
    out->version = ver;
    out->msg_type = buf[3];
    out->payload_offset = 6;
    out->payload_len = plen;
    return 0;
}

int payload_checksum(const uint8_t *buf, size_t len, int64_t *out) {
    FrameHeader hdr;
    if (parse_header(buf, len, &hdr) != 0) return 1;
    int64_t acc = 0;
    for (size_t i = 0; i < hdr.payload_len; i++) {
        acc = (acc + (int64_t)buf[hdr.payload_offset + i]) % 65536;
    }
    *out = acc;
    return 0;
}

int main(void) {
    uint8_t pkt[] = {66, 82, 1, 7, 0, 3, 10, 20, 30};
    FrameHeader h;
    assert(parse_header(pkt, sizeof(pkt), &h) == 0);
    assert(h.version == 1 && h.msg_type == 7 && h.payload_len == 3);
    int64_t cs = 0;
    assert(payload_checksum(pkt, sizeof(pkt), &cs) == 0 && cs == 60);
    uint8_t bad[] = {66, 82, 1, 0, 0, 10, 1};
    assert(parse_header(bad, sizeof(bad), &h) != 0);
    assert(parse_header(pkt, 0, &h) != 0);
    return 0;
}
