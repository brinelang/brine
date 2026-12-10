#ifdef P_LEAN
/* `s += t`: in place when s is unshared and its block has room. A block of
   brine_str_size(la) bytes holds strings up to brine_str_cap(la) bytes. */
static inline int64_t brine_str_room(int64_t la) {
    return la <= 47 ? (int64_t)(((uint64_t)la + 32) & ~(uint64_t)15) - 17 : (int64_t)brine_str_size(la) - 17;
}
static inline void brine_str_add(brine_str **ps, brine_str *b) {
    brine_str *a = *ps;
    int64_t la = a->len, lb = b->len, n = la + lb;
    if (BR_LIKELY(__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && n <= brine_str_room(la))) {
        if (lb == 1)
            a->data[la] = b->data[0];
        else
            __builtin_memcpy(a->data + la, b->data, (size_t)lb);
        a->data[n] = 0;
        a->len = n;
        return;
    }
    brine_str_append(ps, b);
}
#elif defined(P_ADD)
