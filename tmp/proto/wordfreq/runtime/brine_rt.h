/* brine runtime — public header included by generated code.
 * Keep this header free of platform headers (windows.h etc.) so user
 * identifiers can never collide with platform macros. */
#ifndef BRINE_RT_H
#define BRINE_RT_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <math.h>

#if defined(__GNUC__) || defined(__clang__)
#define BR_NORETURN __attribute__((noreturn))
#define BR_LIKELY(x) __builtin_expect(!!(x), 1)
#define BR_UNLIKELY(x) __builtin_expect(!!(x), 0)
#else
#define BR_NORETURN _Noreturn
#define BR_LIKELY(x) (x)
#define BR_UNLIKELY(x) (x)
#endif

/* ------------------------------------------------------------ core types */
/* Generated code lays memory out as on a 64-bit machine: a pointer takes 8
 * bytes, in a struct field or an array element. Where pointers are 4 bytes
 * (wasm32), a pointer field is the low half of an 8-byte slot (BR_P), and
 * the runtime keeps pointer elements in BR_PSLOT-byte slots. */
#if UINTPTR_MAX == 0xffffffffu
#define BR_P(T, name) union { T name; uint64_t name##_slot; }
#else
#define BR_P(T, name) T name
#endif
#define BR_PSLOT 8
/* load and store a pointer slot, and a local variable that is one (generated code) */
#if UINTPTR_MAX == 0xffffffffu
#define BR_LDP(at) ((void *)(uintptr_t) * (uint64_t *)(at))
#define BR_STP(at, v) (*(uint64_t *)(at) = (uint64_t)(uintptr_t)(v))
typedef uint64_t brine_pslot;
#else
#define BR_LDP(at) (*(void **)(at))
#define BR_STP(at, v) (*(void **)(at) = (v))
typedef void *brine_pslot;
#endif
/* a word of a table that holds pointers (generated code) */
typedef union {
    void *p;
    uint64_t u;
} brine_word;
typedef struct brine_str {
    int64_t rc; /* < 0 means immortal (string literal) */
    int64_t len;
    char data[];
} brine_str;

typedef void (*brine_elem_fn)(void *);

typedef struct brine_arr {
    int64_t rc;
    int64_t len;
    int64_t cap;
    int64_t esz;
    BR_P(brine_elem_fn, retain); /* NULL for plain-data elements */
    BR_P(brine_elem_fn, release);
    BR_P(char *, data);
} brine_arr;

/* What a map needs to know about its key and value types (one per map type). */
typedef struct brine_sb brine_sb;
/* `()` when stored in a variable or field */
typedef uint8_t brine_unit;
/* 128-bit integers (a GCC/Clang extension, on 64-bit targets) */
__extension__ typedef __int128 brine_i128;
__extension__ typedef unsigned __int128 brine_u128;
#define BR_U128_MAX (~(brine_u128)0)
#define BR_I128_MAX ((brine_i128)(BR_U128_MAX >> 1))
#define BR_I128_MIN (-BR_I128_MAX - 1)
typedef uint64_t (*brine_hash_fn)(const void *k);
typedef bool (*brine_eq_fn)(const void *a, const void *b);
typedef void (*brine_fmt_fn)(brine_sb *sb, const void *k);
typedef struct brine_map_ty {
    int64_t ksz, vsz;
    BR_P(brine_hash_fn, hash);
    BR_P(brine_eq_fn, keq);
    BR_P(brine_eq_fn, veq); /* NULL: values can't be compared */
    BR_P(brine_fmt_fn, kfmt);
    /* NULL for plain data */
    BR_P(brine_elem_fn, kretain);
    BR_P(brine_elem_fn, krelease);
    BR_P(brine_elem_fn, vretain);
    BR_P(brine_elem_fn, vrelease);
} brine_map_ty;

/* Hash map that remembers insertion order. Entries live in `keys`/`vals`
 * (slots [0, used)); `index` is an open-addressing table of entry numbers. */
typedef struct brine_map {
    int64_t rc;
    int64_t len;  /* live entries */
    int64_t used; /* entry slots used, including removed ones */
    int64_t cap;  /* entry slots allocated */
    int64_t nidx; /* index slots: 0 or a power of two >= 2 * cap */
    BR_P(const brine_map_ty *, ty);
    BR_P(char *, keys);
    BR_P(char *, vals);
    BR_P(uint64_t *, hashes);
    BR_P(bool *, live);
    BR_P(int64_t *, index); /* -1 empty, -2 removed, else an entry number */
} brine_map;

/* header shared by every enum box (enums whose variants carry data) */
typedef struct brine_box {
    int64_t rc; /* < 0 means immortal (variants without fields) */
    int64_t tag;
} brine_box;

struct brine_sb {
    BR_P(char *, p);
    int64_t len, cap;
};

/* ------------------------------------------------------------ panics */
BR_NORETURN void brine_panic_at(const char *loc, const char *msg);
BR_NORETURN void brine_panic_idx(int64_t i, int64_t len, const char *loc);
BR_NORETURN void brine_panic_ovf(const char *op, const char *loc);
BR_NORETURN void brine_panic_str(const char *loc, brine_str *msg);
BR_NORETURN void brine_assert_fail(const char *loc, const char *src, brine_str *msg);
BR_NORETURN void brine_exit(int64_t code);
BR_NORETURN void brine_unreachable(void);

/* ------------------------------------------------------------ memory */
void *brine_alloc(int64_t n);
void brine_free(void *p);
void brine_str_free(brine_str *s);
void brine_arr_free(brine_arr *a);

#ifdef P_SSO
#define BRINE_SSO(s) ((uintptr_t)(s) & 1)
#else
#define BRINE_SSO(s) 0
#endif
static inline void brine_str_retain(brine_str *s) {
    if (BRINE_SSO(s)) return;
    if (__atomic_load_n(&s->rc, __ATOMIC_RELAXED) >= 0) __atomic_fetch_add(&s->rc, 1, __ATOMIC_RELAXED);
}
/* A count of 1 is our own reference: no other thread holds one to change it,
   so the last release frees without a locked instruction. */
static inline void brine_str_release(brine_str *s) {
    if (BRINE_SSO(s)) return;
    int64_t rc = __atomic_load_n(&s->rc, __ATOMIC_ACQUIRE);
    if (rc < 0) return;
    if (rc == 1 || __atomic_sub_fetch(&s->rc, 1, __ATOMIC_ACQ_REL) == 0) brine_str_free(s);
}
static inline void brine_arr_retain(brine_arr *a) { __atomic_fetch_add(&a->rc, 1, __ATOMIC_RELAXED); }
static inline void brine_arr_release(brine_arr *a) {
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 || __atomic_sub_fetch(&a->rc, 1, __ATOMIC_ACQ_REL) == 0)
        brine_arr_free(a);
}
void *brine_box_new(int64_t size, int64_t tag);
void brine_box_free(void *p);
static inline void brine_box_retain(void *p) {
    brine_box *b = (brine_box *)p;
    if (__atomic_load_n(&b->rc, __ATOMIC_RELAXED) >= 0) __atomic_fetch_add(&b->rc, 1, __ATOMIC_RELAXED);
}
/* drops one reference; true when the box must be freed */
static inline bool brine_box_dec(void *p) {
    brine_box *b = (brine_box *)p;
    int64_t rc = __atomic_load_n(&b->rc, __ATOMIC_ACQUIRE);
    if (rc < 0) return false;
    return rc == 1 || __atomic_sub_fetch(&b->rc, 1, __ATOMIC_ACQ_REL) == 0;
}
void brine_rt_str(void *p);
void brine_rl_str(void *p);
void brine_rt_arr(void *p);
void brine_rl_arr(void *p);
void brine_map_free(brine_map *m);
static inline void brine_map_retain(brine_map *m) { __atomic_fetch_add(&m->rc, 1, __ATOMIC_RELAXED); }
static inline void brine_map_release(brine_map *m) {
    if (__atomic_sub_fetch(&m->rc, 1, __ATOMIC_ACQ_REL) == 0) brine_map_free(m);
}
void brine_rt_map(void *p);
void brine_rl_map(void *p);

/* ------------------------------------------------------------ strings */
brine_str *brine_str_new(const char *p, int64_t n);
brine_str *brine_str_concat(brine_str *a, brine_str *b);
void brine_str_append(brine_str **ps, brine_str *b);
/* The bytes allocated for a string of length n, rounded up (by at most a
   quarter) so `+=` can usually grow it in place. Every heap string is at least
   this big for its length. */
static inline size_t brine_str_size(int64_t n) {
    size_t t = sizeof(brine_str) + (size_t)n + 1;
    if (t <= 64) return (t + 15) & ~(size_t)15;
    size_t g = (size_t)1 << (61 - __builtin_clzll(t));
    return (t + g - 1) & ~(g - 1);
}
/* String data starts 8-byte aligned (after the 16-byte header) and every
   string block has room up to the end of the 8-byte word holding its NUL, so
   whole words can be read and the bytes past len masked off. */
static inline uint64_t brine_ld8(const char *p) {
    uint64_t v;
    __builtin_memcpy(&v, p, 8);
    return v;
}
static inline void brine_st8(char *p, uint64_t v) { __builtin_memcpy(p, &v, 8); }
/* the low n bytes of a word, for 0 <= n <= 8 */
static inline uint64_t brine_lowmask(uint64_t n) { return n >= 8 ? ~0ULL : ~(~0ULL << (n * 8)); }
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
#endif
#ifdef P_ADDB
/* `s += t[i]`: one byte, in place when s is unshared and has room */
void brine_str_add_byte_slow(brine_str **ps, uint8_t c);
static inline void brine_str_add_byte(brine_str **ps, uint8_t c) {
    brine_str *a = *ps;
    int64_t la = a->len;
    if (BR_LIKELY(__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && la + 1 <= brine_str_room(la))) {
#ifdef P_ADDB_W
        if (la < 8) {
            /* within the first word: rewrite the word, so the hash's word load forwards */
            uint64_t sh = (uint64_t)la * 8;
            brine_st8(a->data, (brine_ld8(a->data) & ~(~0ULL << sh)) | ((uint64_t)c << sh));
            if (la == 7) a->data[8] = 0;
        } else
#endif
        {
            a->data[la] = (char)c;
            a->data[la + 1] = 0;
        }
        a->len = la + 1;
        return;
    }
    brine_str_add_byte_slow(ps, c);
}
#endif
#ifdef P_LEAN
#elif defined(P_ADD)
/* writes the lb <= 8 bytes of word bw (masked) at s->data[la], with the NUL
   after them, as whole-word stores (so later word loads forward from them) */
static inline void brine_str_put8(brine_str *s, uint64_t la, uint64_t bw, uint64_t lb) {
    char *base = s->data + (la & ~(uint64_t)7);
    uint64_t off = la & 7;
    brine_st8(base, (brine_ld8(base) & brine_lowmask(off)) | (bw << (8 * off)));
    if (off + lb >= 8) brine_st8(base + 8, off ? bw >> (64 - 8 * off) : 0);
}
/* `s += t`: in place when s is unshared and its block has room */
static inline void brine_str_add(brine_str **ps, brine_str *b) {
    brine_str *a = *ps;
    int64_t la = a->len, lb = b->len, n = la + lb;
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && brine_str_size(n) == brine_str_size(la)) {
        if (BR_LIKELY(lb <= 8))
            brine_str_put8(a, (uint64_t)la, brine_ld8(b->data) & brine_lowmask((uint64_t)lb), (uint64_t)lb);
        else {
            __builtin_memcpy(a->data + la, b->data, (size_t)lb);
            a->data[n] = 0;
        }
        a->len = n;
        return;
    }
    brine_str_append(ps, b);
}
#else
static inline void brine_str_add(brine_str **ps, brine_str *b) {
    brine_str *a = *ps;
    int64_t n = a->len + b->len;
    if (__atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && brine_str_size(n) == brine_str_size(a->len)) {
        __builtin_memcpy(a->data + a->len, b->data, (size_t)b->len);
        a->data[n] = 0;
        a->len = n;
        return;
    }
    brine_str_append(ps, b);
}
#endif
#ifdef P_EQ
bool brine_str_eq_long(brine_str *a, brine_str *b);
static inline bool brine_str_eq(brine_str *a, brine_str *b) {
    if (a == b) return true;
    uint64_t n = (uint64_t)a->len;
    if (n != (uint64_t)b->len) return false;
    if (BR_LIKELY(n <= 8)) return ((brine_ld8(a->data) ^ brine_ld8(b->data)) & brine_lowmask(n)) == 0;
    return brine_str_eq_long(a, b);
}
#else
bool brine_str_eq(brine_str *a, brine_str *b);
#endif
bool brine_str_contains(brine_str *s, brine_str *sub);
/* `s[i]`: the byte at i as a one-character string, from a table of immortal
   ones so indexing never allocates */
typedef struct {
    int64_t rc, len;
    char d[2];
} brine_str1;
extern brine_str1 brine_bytes[256];
static inline brine_str *brine_str_byte(brine_str *s, int64_t i) { return (brine_str *)&brine_bytes[(unsigned char)s->data[i]]; }
static inline brine_str *brine_str_at(brine_str *s, int64_t i, const char *loc) {
    if (BR_UNLIKELY((uint64_t)i >= (uint64_t)s->len)) brine_panic_idx(i, s->len, loc);
    return brine_str_byte(s, i);
}
brine_str *brine_str_slice(brine_str *s, int64_t lo, int64_t hi, const char *loc);
int64_t brine_ord(brine_str *s, const char *loc);
brine_str *brine_chr(int64_t c, const char *loc);
/* string methods: `s.name(args)` is brine_s_name(s, args, loc) */
int64_t brine_s_find(brine_str *s, brine_str *sub, const char *loc);
brine_arr *brine_s_split(brine_str *s, brine_str *sep, const char *loc);
brine_arr *brine_s_split_ws(brine_str *s, const char *loc);
brine_str *brine_s_join(brine_str *sep, brine_arr *parts, const char *loc);
bool brine_s_starts_with(brine_str *s, brine_str *p, const char *loc);
bool brine_s_ends_with(brine_str *s, brine_str *p, const char *loc);
brine_str *brine_s_strip(brine_str *s, const char *loc);
brine_str *brine_s_lstrip(brine_str *s, const char *loc);
brine_str *brine_s_rstrip(brine_str *s, const char *loc);
brine_str *brine_s_replace(brine_str *s, brine_str *a, brine_str *b, const char *loc);
brine_str *brine_s_upper(brine_str *s, const char *loc);
brine_str *brine_s_lower(brine_str *s, const char *loc);
brine_arr *brine_s_lines(brine_str *s, const char *loc);
bool brine_s_is_digit(brine_str *s, const char *loc);
bool brine_s_is_alpha(brine_str *s, const char *loc);
bool brine_s_is_space(brine_str *s, const char *loc);
bool brine_s_is_alnum(brine_str *s, const char *loc);
int64_t brine_s_count(brine_str *s, brine_str *sub, const char *loc);
brine_arr *brine_s_bytes(brine_str *s, const char *loc);
brine_arr *brine_s_chars(brine_str *s, const char *loc);
brine_str *brine_s_repeat(brine_str *s, int64_t n, const char *loc);
int brine_str_cmp(brine_str *a, brine_str *b);
int64_t brine_parse_i64(brine_str *s, const char *loc);
brine_i128 brine_parse_i128(brine_str *s, const char *loc);
brine_u128 brine_parse_u128(brine_str *s, const char *loc);
double brine_parse_f64(brine_str *s, const char *loc);

/* ------------------------------------------------------------ arrays */
brine_arr *brine_arr_new(int64_t len, int64_t esz, brine_elem_fn rt, brine_elem_fn rl, const char *loc);
void brine_arr_unique(brine_arr **pa);
void brine_arr_push(brine_arr **pa, const void *elem);
void brine_arr_pop(brine_arr **pa, void *out, const char *loc);
void brine_arr_pop_at(brine_arr **pa, int64_t i, void *out, const char *loc);
/* takes ownership of *elem */
void brine_arr_insert(brine_arr **pa, int64_t i, const void *elem, const char *loc);
void brine_arr_extend(brine_arr **pa, brine_arr *b);
void brine_arr_reverse(brine_arr **pa);
void brine_arr_clear(brine_arr **pa);
/* stable sort; cmp returns <0, 0 or >0 */
void brine_arr_sort(brine_arr **pa, int (*cmp)(const void *, const void *));
brine_arr *brine_arr_slice(brine_arr *a, int64_t lo, int64_t hi, const char *loc);

/* ------------------------------------------------------------ maps */
brine_map *brine_map_new(const brine_map_ty *ty);
void brine_map_unique(brine_map **pm);
int64_t brine_map_find(const brine_map *m, const void *k);
/* the value for `k`; panics if missing */
void *brine_map_at(brine_map *m, const void *k, const char *loc);
/* same, after making the map unique so the value can be changed */
void *brine_map_at_mut(brine_map **pm, const void *k, const char *loc);
/* takes ownership of *k and *v */
void brine_map_set(brine_map **pm, void *k, void *v);
bool brine_map_remove(brine_map **pm, const void *k);
brine_arr *brine_map_keys(brine_map *m);
brine_arr *brine_map_values(brine_map *m);
bool brine_map_eq(brine_map *a, brine_map *b);
static inline bool brine_map_has(brine_map *m, const void *k) { return brine_map_find(m, k) >= 0; }

/* hashing helpers for generated hash functions */
static inline uint64_t brine_hash_u64(uint64_t x) {
    x ^= x >> 30;
    x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27;
    x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    return x;
}
static inline uint64_t brine_hash_mix(uint64_t h, uint64_t x) { return brine_hash_u64(h ^ (x + 0x9e3779b97f4a7c15ULL + (h << 6) + (h >> 2))); }
static inline uint64_t brine_hash_u128(brine_u128 x) { return brine_hash_mix(brine_hash_u64((uint64_t)x), (uint64_t)(x >> 64)); }
#ifdef P_HASHB
/* the first 8 bytes as single-byte loads: each forwards from the byte store
   that `+=` just made, where one 8-byte load would wait for all of them */
static inline uint64_t brine_ld8b(const char *p) {
    const volatile unsigned char *q = (const volatile unsigned char *)p;
    return (uint64_t)q[0] | (uint64_t)q[1] << 8 | (uint64_t)q[2] << 16 | (uint64_t)q[3] << 24 | (uint64_t)q[4] << 32 |
           (uint64_t)q[5] << 40 | (uint64_t)q[6] << 48 | (uint64_t)q[7] << 56;
}
#define BRINE_HLD brine_ld8b
#else
#define BRINE_HLD brine_ld8
#endif
#ifdef P_HASHI
static inline uint64_t brine_mum(uint64_t a, uint64_t b) {
    __extension__ unsigned __int128 r = (unsigned __int128)a * b;
    return (uint64_t)r ^ (uint64_t)(r >> 64);
}
#define BRINE_H0 0xa0761d6478bd642fULL
#define BRINE_H1 0xe7037ed1a0b428dbULL
uint64_t brine_hash_long(const char *p, uint64_t n);
/* a folded multiply of the (masked) first word for strings up to 8 bytes */
static inline uint64_t brine_hash_str(brine_str *s) {
    uint64_t n = (uint64_t)s->len;
#ifdef P_HSTRONG
    if (BR_LIKELY(n <= 8)) return brine_hash_u64((BRINE_HLD(s->data) & brine_lowmask(n)) ^ (n * 0x9e3779b97f4a7c15ULL));
#else
    if (BR_LIKELY(n <= 8)) return brine_mum((BRINE_HLD(s->data) & brine_lowmask(n)) ^ BRINE_H0, n ^ BRINE_H1);
#endif
    return brine_hash_long(s->data, n);
}
#else
uint64_t brine_hash_str(brine_str *s);
#endif
#ifdef P_TAG
/* an index slot holds the entry number (low 40 bits) and the top 23 bits of
   its hash, so most mismatches are rejected without touching the entry */
#define BRINE_IX(e, h) ((int64_t)((((uint64_t)(h) >> 41) << 40) | (uint64_t)(e)))
#define BRINE_IX_E(s) ((s) & (int64_t)0xffffffffff)
#define BRINE_IX_HIT(s, h) ((s) >= 0 && ((uint64_t)(s) >> 40) == ((uint64_t)(h) >> 41))
#else
#define BRINE_IX(e, h) (e)
#define BRINE_IX_E(s) (s)
#define BRINE_IX_HIT(s, h) ((s) >= 0 && m->hashes[s] == (h))
#endif
#ifdef P_SSO
/* experiment: strings of up to 7 bytes live in the pointer itself:
   bit 0 set, length in bits 1..3, bytes in bits 8..63 */
static inline void brine_str_add_byte_sso(brine_str **ps, uint8_t c) {
    uintptr_t w = (uintptr_t)*ps;
    if (BR_LIKELY(w & 1)) {
        uint64_t len = (w >> 1) & 7;
        if (BR_LIKELY(len < 7)) {
            *ps = (brine_str *)(w + 2 + ((uint64_t)c << (8 + 8 * len)));
            return;
        }
        uint64_t bytes = w >> 8;
        *ps = brine_str_new((const char *)&bytes, 7); /* spill to the heap */
    }
    brine_str_add_byte(ps, c);
}
static inline uint64_t brine_hash_str_sso(brine_str *s) {
    uintptr_t w = (uintptr_t)s;
#ifdef P_SSOH2
    if (BR_LIKELY(w & 1)) return brine_hash_u64(w);
#else
    if (BR_LIKELY(w & 1)) return brine_mum((w >> 8) ^ BRINE_H0, ((w >> 1) & 7) ^ BRINE_H1);
#endif
    return brine_hash_str(s);
}
static inline bool brine_str_eq_sso(brine_str *a, brine_str *b) {
    if (a == b) return true;
    if (((uintptr_t)a | (uintptr_t)b) & 1) return false;
    return brine_str_eq(a, b);
}
#endif
#ifdef P_RESET
/* `s = lit` for a variable reassigned each loop iteration: keeps s's block
   when nothing else holds it, instead of a free now and an allocation at the
   next `+=` (lit is an immortal literal) */
static inline void brine_str_reset(brine_str **ps, brine_str *lit) {
    brine_str *a = *ps;
    int64_t n = lit->len;
    if (BRINE_SSO(a) == 0 && __atomic_load_n(&a->rc, __ATOMIC_ACQUIRE) == 1 && n <= 7 && n <= brine_str_room(a->len)) {
        a->len = n;
        brine_st8(a->data, brine_ld8(lit->data) & brine_lowmask((uint64_t)n));
        return;
    }
    brine_str_release(a);
    *ps = lit;
}
#endif
#ifdef P_FIND
/* brine_map_find with the key's hash and equality known (inlined by the C backend) */
static long long brine_probe_calls, brine_probe_steps, brine_probe_keq;
static inline __attribute__((always_inline)) int64_t brine_map_probe(const brine_map *m, const void *k, uint64_t h, void *keqp, int64_t ksz) {
    brine_eq_fn keq = (brine_eq_fn)keqp;
    if (m->len == 0) return -1;
    uint64_t mask = (uint64_t)(m->nidx - 1);
    const int64_t *ix = m->index;
#ifdef P_CNT
    brine_probe_calls++;
#endif
    for (uint64_t i = h & mask;; i = (i + 1) & mask) {
        int64_t s = ix[i], e = BRINE_IX_E(s);
#ifdef P_CNT
        brine_probe_steps++;
#endif
        if (s == -1) return -1;
        if (BRINE_IX_HIT(s, h) && keq(m->keys + e * ksz, k)) return e;
    }
}
#endif
/* the value of entry e (from brine_map_find), after making the map unique */
void *brine_map_val_mut(brine_map **pm, int64_t e, const void *k);
#ifdef P_VALMUT
static inline void *brine_map_val_mut_i(brine_map **pm, int64_t e, const void *k, int64_t vsz) {
    brine_map *m = *pm;
    if (BR_LIKELY(__atomic_load_n(&m->rc, __ATOMIC_ACQUIRE) == 1)) return m->vals + e * vsz;
    return brine_map_val_mut(pm, e, k);
}
#endif

static inline int64_t brine_idx(int64_t i, int64_t len, const char *loc) {
    if (BR_UNLIKELY((uint64_t)i >= (uint64_t)len)) brine_panic_idx(i, len, loc);
    return i;
}

/* ------------------------------------------------------------ string builder */
void brine_sb_init(brine_sb *sb);
void brine_sb_cat(brine_sb *sb, const char *p, int64_t n);
void brine_sb_str(brine_sb *sb, brine_str *s);
void brine_sb_repr_str(brine_sb *sb, brine_str *s);
void brine_sb_i64(brine_sb *sb, int64_t v);
void brine_sb_u64(brine_sb *sb, uint64_t v);
void brine_sb_i128(brine_sb *sb, brine_i128 v);
void brine_sb_u128(brine_sb *sb, brine_u128 v);
void brine_sb_f64(brine_sb *sb, double v);
void brine_sb_f32(brine_sb *sb, float v);
void brine_sb_bool(brine_sb *sb, bool v);
/* formatted: kind is 0, 'f', 'e', 'x', 'b'; prec < 0 means default */
void brine_sb_fmt_i64(brine_sb *sb, int64_t v, int kind);
void brine_sb_fmt_u64(brine_sb *sb, uint64_t v, int kind);
void brine_sb_fmt_i128(brine_sb *sb, brine_i128 v, int kind);
void brine_sb_fmt_u128(brine_sb *sb, brine_u128 v, int kind);
void brine_sb_fmt_f64(brine_sb *sb, double v, int prec, int kind);
void brine_sb_pad(brine_sb *sb, int64_t start, int64_t width, bool left, bool zero);
brine_str *brine_sb_finish(brine_sb *sb);
void brine_out_sb(brine_sb *sb);
void brine_err_sb(brine_sb *sb);
void brine_print_sb(brine_sb *sb);
void brine_eprint_sb(brine_sb *sb);

/* ------------------------------------------------------------ misc */
double brine_clock(void);
brine_arr *brine_args(void);
/* argv[i] of `main` (NULL past the end), for the test runner */
const char *brine_arg(int64_t i);
/* files and processes: false means failure, with the message in the out string */
bool brine_read_file(brine_str *path, brine_str **out);
bool brine_write_file(brine_str *path, brine_str *text, brine_str **err);
bool brine_file_exists(brine_str *path);
brine_str *brine_getenv(brine_str *name);
bool brine_run(brine_arr *argv, int64_t *code, brine_str **err);
/* the `os` module. Functions returning bool report failure with an error text in *err
 * (the same text Rust's io::Error prints: "<reason> (os error N)"). */
bool brine_os_list_dir(brine_str *path, brine_arr **out, brine_str **err);
bool brine_os_is_dir(brine_str *path);
bool brine_os_is_file(brine_str *path);
bool brine_os_make_dir(brine_str *path, brine_str **err);
bool brine_os_remove_file(brine_str *path, brine_str **err);
bool brine_os_rename(brine_str *src, brine_str *dst, brine_str **err);
brine_str *brine_os_cwd(void);
bool brine_os_set_cwd(brine_str *path, brine_str **err);
/* writes the bytes of a `[u8]` */
bool brine_os_write_bytes(brine_str *path, brine_arr *data, brine_str **err);
brine_str *brine_os_exe_path(void);
brine_str *brine_os_temp_dir(void);
bool brine_os_abs_path(brine_str *path, brine_str **out, brine_str **err);
brine_str *brine_os_name(void);
brine_str *brine_os_arch(void);
int64_t brine_os_pid(void);
int64_t brine_os_cpu_count(void);
void brine_os_sleep(double seconds);
bool brine_os_is_terminal(int64_t fd);
void brine_os_enable_ansi(void);
bool brine_os_free_ports(int64_t n, brine_arr **out, brine_str **err);
bool brine_os_spawn(brine_arr *cmd, brine_map *env, bool capture, bool in, int64_t *handle, brine_str **err);
int64_t brine_os_wait(int64_t handle, const char *loc);
bool brine_os_poll(int64_t handle, int64_t *code, const char *loc);
void brine_os_kill(int64_t handle, const char *loc);
void brine_os_output(int64_t handle, brine_str **out, brine_str **err, const char *loc);
void brine_rt_init(int argc, char **argv);
void brine_rt_shutdown(void);

/* math wrappers (generated code never calls libm names directly) */
#define BR_MATH1(name) \
    static inline double brine_f_##name(double x) { return name(x); } \
    static inline float brine_f_##name##f(float x) { return name##f(x); }
BR_MATH1(sqrt)
BR_MATH1(sin)
BR_MATH1(cos)
BR_MATH1(tan)
BR_MATH1(exp)
BR_MATH1(log)
BR_MATH1(floor)
BR_MATH1(ceil)
BR_MATH1(round)
BR_MATH1(fabs)
static inline double brine_f_pow(double a, double b) { return pow(a, b); }
/* float `%` also takes the sign of the divisor, like Python */
static inline double brine_f_fmod(double a, double b) { double r = fmod(a, b); return (r != 0 && ((r < 0) != (b < 0))) ? r + b : r; }
static inline float brine_f_fmodf(float a, float b) { float r = fmodf(a, b); return (r != 0 && ((r < 0) != (b < 0))) ? r + b : r; }
/* float min and max: a NaN loses to a number, and -0.0 is less than 0.0 (C's
 * fmin may return either zero), so the result is the same on every platform
 * and on a GPU (ptx.br) */
#define BR_MINMAX(T, S)                                                             static inline T brine_f_fmin##S(T a, T b) {                                       if (a < b || b != b) return a;                                                 if (b < a || a != a) return b;                                                 return signbit(a) ? a : b;                                                 }                                                                              static inline T brine_f_fmax##S(T a, T b) {                                       if (a > b || b != b) return a;                                                 if (b > a || a != a) return b;                                                 return signbit(a) ? b : a;                                                 }
BR_MINMAX(double, )
BR_MINMAX(float, f)

/* ------------------------------------------------------------ checked integer arithmetic */
/* r = a * b; true when it overflows. Clang turns a signed 128-bit overflow
 * check into a call to __muloti4, which only its own runtime library has, and
 * on Linux it links libgcc instead, so there i128 goes through an unsigned
 * multiply. */
#define BR_MULO(T, S) \
    static inline bool brine_mulo_##S(T a, T b, T *r) { return __builtin_mul_overflow(a, b, r); }
BR_MULO(int8_t, i8)
BR_MULO(int16_t, i16)
BR_MULO(int32_t, i32)
BR_MULO(int64_t, i64)
BR_MULO(uint8_t, u8)
BR_MULO(uint16_t, u16)
BR_MULO(uint32_t, u32)
BR_MULO(uint64_t, u64)
BR_MULO(brine_u128, u128)
#if defined(__clang__)
static inline bool brine_mulo_i128(brine_i128 a, brine_i128 b, brine_i128 *r) {
    brine_u128 ua = a < 0 ? (brine_u128)0 - (brine_u128)a : (brine_u128)a;
    brine_u128 ub = b < 0 ? (brine_u128)0 - (brine_u128)b : (brine_u128)b;
    brine_u128 p;
    bool ovf = __builtin_mul_overflow(ua, ub, &p);
    bool neg = (a < 0) != (b < 0) && p != 0;
    /* the largest magnitude: 2^127 for a negative result, 2^127 - 1 otherwise */
    brine_u128 lim = ((brine_u128)1 << 127) - (neg ? 0 : 1);
    *r = (brine_i128)(neg ? (brine_u128)0 - p : p);
    return ovf || p > lim;
}
#else
BR_MULO(brine_i128, i128)
#endif

/* UT is the unsigned type shifts are done in */
#define BR_COMMON(T, S, UT)                                                                   \
    static inline T brine_add_##S(T a, T b, const char *loc) {                                 \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_add_overflow(a, b, &r))) brine_panic_ovf("addition", loc);   \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_sub_##S(T a, T b, const char *loc) {                                 \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_sub_overflow(a, b, &r))) brine_panic_ovf("subtraction", loc); \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_mul_##S(T a, T b, const char *loc) {                                 \
        T r;                                                                                   \
        if (BR_UNLIKELY(brine_mulo_##S(a, b, &r))) brine_panic_ovf("multiplication", loc); \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_shl_##S(T a, int64_t b, const char *loc) {                           \
        if (BR_UNLIKELY(b < 0 || b >= (int64_t)(sizeof(T) * 8))) brine_panic_at(loc, "shift amount out of range"); \
        return (T)((UT)a << b);                                                                \
    }                                                                                          \
    static inline T brine_shr_##S(T a, int64_t b, const char *loc) {                           \
        if (BR_UNLIKELY(b < 0 || b >= (int64_t)(sizeof(T) * 8))) brine_panic_at(loc, "shift amount out of range"); \
        return (T)(a >> b);                                                                    \
    }                                                                                          \
    static inline T brine_conv_##S##_from_i64(int64_t x, const char *loc) {                    \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_add_overflow(x, (int64_t)0, &r))) brine_panic_at(loc, "integer conversion out of range for " #S); \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_conv_##S##_from_u64(uint64_t x, const char *loc) {                   \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_add_overflow(x, (uint64_t)0, &r))) brine_panic_at(loc, "integer conversion out of range for " #S); \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_conv_##S##_from_i128(brine_i128 x, const char *loc) {                \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_add_overflow(x, (brine_i128)0, &r))) brine_panic_at(loc, "integer conversion out of range for " #S); \
        return r;                                                                              \
    }                                                                                          \
    static inline T brine_conv_##S##_from_u128(brine_u128 x, const char *loc) {                \
        T r;                                                                                   \
        if (BR_UNLIKELY(__builtin_add_overflow(x, (brine_u128)0, &r))) brine_panic_at(loc, "integer conversion out of range for " #S); \
        return r;                                                                              \
    }

#define BR_SIGNED(T, S, MIN, MAX, UT)                                                          \
    BR_COMMON(T, S, UT)                                                                        \
    /* integer division floors and `%` takes the sign of the divisor, like Python */           \
    static inline T brine_fdiv_##S(T a, T b) {                                                 \
        T q = (T)(a / b);                                                                      \
        return (T)((a % b != 0 && ((a < 0) != (b < 0))) ? q - 1 : q);                          \
    }                                                                                          \
    static inline T brine_fmod_##S(T a, T b) {                                                 \
        if (b == -1) return 0;                                                                 \
        T r = (T)(a % b);                                                                      \
        return (T)((r != 0 && ((r < 0) != (b < 0))) ? r + b : r);                              \
    }                                                                                          \
    static inline T brine_div_##S(T a, T b, const char *loc) {                                 \
        if (BR_UNLIKELY(b == 0)) brine_panic_at(loc, "division by zero");                      \
        if (BR_UNLIKELY(b == -1 && a == MIN)) brine_panic_ovf("division", loc);                \
        return brine_fdiv_##S(a, b);                                                           \
    }                                                                                          \
    static inline T brine_mod_##S(T a, T b, const char *loc) {                                 \
        if (BR_UNLIKELY(b == 0)) brine_panic_at(loc, "remainder by zero");                     \
        return brine_fmod_##S(a, b);                                                           \
    }                                                                                          \
    static inline T brine_neg_##S(T a, const char *loc) {                                     \
        if (BR_UNLIKELY(a == MIN)) brine_panic_ovf("negation", loc);                           \
        return -a;                                                                             \
    }                                                                                          \
    static inline T brine_abs_##S(T a, const char *loc) {                                     \
        if (BR_UNLIKELY(a == MIN)) brine_panic_ovf("abs", loc);                                \
        return a < 0 ? -a : a;                                                                 \
    }                                                                                          \
    static inline T brine_conv_##S##_from_f64(double x, const char *loc) {                     \
        if (BR_UNLIKELY(!(x >= (double)MIN && x < (double)MAX + 1.0)))                         \
            brine_panic_at(loc, "float to integer conversion out of range (or NaN) for " #S);   \
        return (T)x;                                                                           \
    }

#define BR_UNSIGNED(T, S, MAX)                                                                 \
    BR_COMMON(T, S, T)                                                                         \
    static inline T brine_fdiv_##S(T a, T b) { return (T)(a / b); }                            \
    static inline T brine_fmod_##S(T a, T b) { return (T)(a % b); }                            \
    static inline T brine_div_##S(T a, T b, const char *loc) {                                 \
        if (BR_UNLIKELY(b == 0)) brine_panic_at(loc, "division by zero");                      \
        return a / b;                                                                          \
    }                                                                                          \
    static inline T brine_mod_##S(T a, T b, const char *loc) {                                 \
        if (BR_UNLIKELY(b == 0)) brine_panic_at(loc, "remainder by zero");                     \
        return a % b;                                                                          \
    }                                                                                          \
    static inline T brine_abs_##S(T a, const char *loc) {                                     \
        (void)loc;                                                                             \
        return a;                                                                              \
    }                                                                                          \
    static inline T brine_conv_##S##_from_f64(double x, const char *loc) {                     \
        if (BR_UNLIKELY(!(x >= 0.0 && x < (double)MAX + 1.0)))                                 \
            brine_panic_at(loc, "float to integer conversion out of range (or NaN) for " #S);   \
        return (T)x;                                                                           \
    }

BR_SIGNED(int8_t, i8, INT8_MIN, INT8_MAX, uint64_t)
BR_SIGNED(int16_t, i16, INT16_MIN, INT16_MAX, uint64_t)
BR_SIGNED(int32_t, i32, INT32_MIN, INT32_MAX, uint64_t)
BR_SIGNED(int64_t, i64, INT64_MIN, INT64_MAX, uint64_t)
BR_SIGNED(brine_i128, i128, BR_I128_MIN, BR_I128_MAX, brine_u128)
BR_UNSIGNED(uint8_t, u8, UINT8_MAX)
BR_UNSIGNED(uint16_t, u16, UINT16_MAX)
BR_UNSIGNED(uint32_t, u32, UINT32_MAX)
BR_UNSIGNED(uint64_t, u64, UINT64_MAX)
BR_UNSIGNED(brine_u128, u128, BR_U128_MAX)

/* ------------------------------------------------------------ parallelism */
typedef void (*brine_chunk_fn)(void *ctx, int64_t chunk, int64_t lo, int64_t hi);
typedef void (*brine_task_fn)(void *ctx, int64_t idx);
/* Number of chunks for n iterations. Depends only on n, so reductions are
 * deterministic regardless of thread count. */
static inline int64_t brine_par_plan(int64_t n) { return n <= 0 ? 0 : (n < 256 ? n : 256); }
void brine_par_run(int64_t lo, int64_t hi, int64_t nchunks, brine_chunk_fn fn, void *ctx);
void brine_par_tasks(int64_t k, brine_task_fn fn, void *ctx);

/* Parallel reductions (`par sum(...)` etc.) have one combination order, which
 * depends only on the element count n: elements are split into leaves of
 * BRINE_LEAF consecutive elements, each folded left to right by the leaf
 * function, and the leaves are combined by a balanced binary tree, level by
 * level, adjacent pairs (a node without a partner moves up a level as it is).
 * So float results have the same bits on any machine, thread count or device,
 * and integer overflow traps at the same partial result. */
#define BRINE_LEAF 16
enum { BRINE_RED_SUM, BRINE_RED_PRODUCT, BRINE_RED_MIN, BRINE_RED_MAX, BRINE_RED_ANY, BRINE_RED_ALL };
/* value kinds, in the order of `K` in compiler/ir.br */
enum {
    BRINE_VK_I8, BRINE_VK_I16, BRINE_VK_I32, BRINE_VK_I64, BRINE_VK_I128,
    BRINE_VK_U8, BRINE_VK_U16, BRINE_VK_U32, BRINE_VK_U64, BRINE_VK_U128,
    BRINE_VK_F32, BRINE_VK_F64, BRINE_VK_PTR, BRINE_VK_BOOL
};
/* folds elements [lo, hi) of leaf `leaf` into *val; sets *has unless all were filtered out */
typedef void (*brine_leaf_fn)(void *ctx, int64_t leaf, int64_t lo, int64_t hi, void *val, bool *has);

/* A parallel construct, as the compiler describes it for the GPU (lower.br,
 * `gpu_emit`). `ptx` is NULL when the body can't run on a GPU. */
typedef struct brine_kernel {
    BR_P(const char *, ptx);   /* the program's GPU module: PTX, or MSL on macOS */
    BR_P(const char *, entry); /* the kernel */
    BR_P(const char *, where); /* file:line:col, for BRINE_GPU_LOG */
    int64_t kind;      /* 0 `par for`, 1 map, 2 reduction */
    int64_t op, vk;    /* reductions: BRINE_RED_*, BRINE_VK_* */
    int64_t ctx_size;
    /* the arrays in the context: [nfields, (offset, flags, node)*, nodes...],
     * a node [element size, n, (offset in an element, node)*], nodes numbered
     * from the first; flags 1: written by the body, 2: not read */
    BR_P(const int64_t *, ptrs);
    int64_t cost, cost64;       /* estimated instructions per element (f64 ones) */
    BR_P(const char *, comb);   /* reductions: the combine kernel */
    BR_P(void *, state);        /* the runtime's */
    BR_P(const char *, why);    /* why it can't run on a GPU */
} brine_kernel;

/* Runs fn over [0, n) on the thread pool, or on a GPU when that pays. */
void brine_par_for(brine_kernel *k, void *ctx, int64_t n, brine_chunk_fn fn);
/* *val and *has: the accumulator (the reducer's start value, false); set when an element had a value */
void brine_par_reduce(brine_kernel *k, int64_t n, brine_leaf_fn fn, void *ctx, void *val, bool *has, const char *loc);

/* ------------------------------------------------------------ world (multi-process) */
int64_t brine_world_rank(void);
int64_t brine_world_size(void);
void brine_world_barrier(void);
void brine_world_shift(const char *d, const void *v, void *out, int64_t by, const char *loc);
brine_arr *brine_world_exchange(const char *ed, brine_arr *xs, const char *loc);
void brine_world_bcast(const char *d, const void *v, void *out, int64_t root, const char *loc);
brine_arr *brine_world_gather(const char *ed, const void *v, const char *loc);
int64_t brine_world_reduce_i64(int64_t v, int op, const char *loc);
double brine_world_reduce_f64(double v, int op, const char *loc);

#endif
