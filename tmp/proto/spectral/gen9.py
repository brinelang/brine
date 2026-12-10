# V9: what a brine pass would emit after versioning + i32 narrowing + unroll-and-jam(i, U):
# straight-line IR, one accumulator vreg per jammed row.
import sys
U=int(sys.argv[1]); out=[]
out.append(f"/* V9 (generated, U={U}): version n <= 2^14 && len(out) >= n; i32 ops; i loop unrolled-and-jammed by {U}. */")
def fn(name, slow, loc, swap):
    o=[]
    o.append(f"static void {name}(void *v0, void *v1) {{")
    o.append("    int64_t n = *(int64_t *)((char *)v0 + 8);")
    o.append("    const double *vd = BR_LDP((char *)v0 + 48);")
    o.append(f"    if (BR_UNLIKELY(n > 16384)) {{ {slow}(v0, v1); return; }}")
    o.append("    brine_arr_unique(v1);")
    o.append("    void *o = BR_LDP((char *)v1 + 0);")
    o.append("    int64_t olen = *(int64_t *)((char *)o + 8);")
    o.append("    double *od = BR_LDP((char *)o + 48);")
    o.append(f"    if (BR_UNLIKELY(olen < n)) {{ {slow}(v0, v1); return; }}")
    o.append("    int32_t n32 = (int32_t)n, i = 0;")
    o.append(f"    for (; i <= n32 - {U}; i += {U}) {{")
    o.append("        " + " ".join(f"double s{u} = 0.0;" for u in range(U)))
    o.append("        for (int32_t j = 0; j < n32; j++) {")
    o.append("            double x = vd[j];")
    for u in range(U):
        if swap: o.append(f"            {{ int32_t t = j + (i + {u}); int32_t d = (t * (t + 1) >> 1) + j + 1; s{u} = s{u} + (1.0 / (double)d) * x; }}")
        else:    o.append(f"            {{ int32_t t = (i + {u}) + j; int32_t d = (t * (t + 1) >> 1) + (i + {u}) + 1; s{u} = s{u} + (1.0 / (double)d) * x; }}")
    o.append("        }")
    for u in range(U): o.append(f"        od[i + {u}] = s{u};")
    o.append("    }")
    o.append("    for (; i < n32; i++) {")
    o.append("        double s = 0.0;")
    if swap: o.append("        for (int32_t j = 0; j < n32; j++) { int32_t t = j + i; int32_t d = (t * (t + 1) >> 1) + j + 1; s = s + (1.0 / (double)d) * vd[j]; }")
    else:    o.append("        for (int32_t j = 0; j < n32; j++) { int32_t t = i + j; int32_t d = (t * (t + 1) >> 1) + i + 1; s = s + (1.0 / (double)d) * vd[j]; }")
    o.append("        od[i] = s;")
    o.append("    }")
    o.append("}")
    return o
out+=fn("main__mul_av","main__mul_av_slow","br_ca501ededcea7ca3f",False)
out+=fn("main__mul_atv","main__mul_atv_slow","br_cdae487d569913496",True)
print("\n".join(out))
