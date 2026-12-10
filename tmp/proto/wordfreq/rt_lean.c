#ifdef P_LEAN
/* small copies inline: memcpy is a library call here */
static inline void br_copy(char *d, const char *s, int64_t n) {
    if (n > 16) {
        memcpy(d, s, (size_t)n);
        return;
    }
    for (int64_t i = 0; i < n; i++) d[i] = s[i];
}
brine_str *brine_str_concat(brine_str *a, brine_str *b) {
    brine_str *s = br_str_alloc(a->len + b->len);
    br_copy(s->data, a->data, a->len);
    br_copy(s->data + a->len, b->data, b->len);
    return s;
}
#else
