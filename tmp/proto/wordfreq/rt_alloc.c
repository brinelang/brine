#ifdef P_FASTALLOC
/* the common cases inline and without a stack frame; everything else out of line */
__attribute__((noinline)) static void *br_alloc_miss(size_t n) {
    if (n > BR_SMALL || !br_heap_base) return br_big(n);
    int c = br_class_of(n ? n : 1);
    br_heap_th *h = br_th_get();
    void *p = h->head[c];
    if (p) {
        h->head[c] = *(void **)p;
        if (h->count[c] > 0) h->count[c]--;
        return p;
    }
    return br_alloc_slow(h, c, n);
}
static inline void *br_alloc(size_t n) {
    if (BR_LIKELY(n - 1 < BR_SMALL && br_heap_base)) {
        int c = br_class_of(n);
        br_heap_th *h = br_th_peek();
        if (BR_LIKELY(h != NULL)) {
            void *p = h->head[c];
            if (BR_LIKELY(p != NULL)) {
                h->head[c] = *(void **)p;
                h->count[c] -= h->count[c] > 0;
                return p;
            }
        }
    }
    return br_alloc_miss(n);
}
/* how many free blocks of each class a thread keeps before handing them over */
#define BR_SPARE_N(c) (BR_SPARE / (int64_t)br_class_size(c))
__attribute__((noinline)) static void br_free_miss(void *p) {
    if (!br_in_heap(p)) {
        free(p);
        return;
    }
    int c = br_chunk_class[((uintptr_t)p - br_heap_base) / BR_CHUNK];
    br_heap_th *h = br_th_get();
    *(void **)p = h->head[c];
    h->head[c] = p;
    if (++h->count[c] > BR_SPARE_N(c)) br_give(h, c);
}
static inline void br_free(void *p) {
    if (BR_LIKELY(br_in_heap(p))) {
        br_heap_th *h = br_th_peek();
        if (BR_LIKELY(h != NULL)) {
            int c = br_chunk_class[((uintptr_t)p - br_heap_base) / BR_CHUNK];
            *(void **)p = h->head[c];
            h->head[c] = p;
            if (BR_LIKELY(++h->count[c] <= BR_SPARE_N(c))) return;
            br_give(h, c);
            return;
        }
    }
    br_free_miss(p);
}
#else
