void *brine_map_val_mut(brine_map **pm, int64_t e, const void *k) {
    brine_map *m = *pm;
    if (BR_UNLIKELY(__atomic_load_n(&m->rc, __ATOMIC_ACQUIRE) != 1)) {
        brine_map_unique(pm);
        e = brine_map_find(*pm, k); /* copying compacts the entries */
        m = *pm;
    }
    return m->vals + e * m->ty->vsz;
}
