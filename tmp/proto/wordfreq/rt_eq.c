#ifdef P_EQ
bool brine_str_eq_long(brine_str *a, brine_str *b) { return memcmp(a->data, b->data, (size_t)a->len) == 0; }
bool brine_x_str_eq(brine_str *a, brine_str *b) { return brine_str_eq(a, b); }
#else
bool brine_str_eq(brine_str *a, brine_str *b) {
    return a == b || (a->len == b->len && memcmp(a->data, b->data, (size_t)a->len) == 0);
}
#endif
