# Matmul nest after unroll-and-jam: i by UI, k by UK. Per c element the k order is unchanged.
import sys
UI=int(sys.argv[1]); UK=int(sys.argv[2]); R=sys.argv[3]=='r'
rs='__restrict ' if R else ''
o=[f"    /* MM UI={UI} UK={UK} restrict={R} */", "    {",
   "    const int64_t n = v110;",
   f"    const double *{rs}A = v114; const double *{rs}B = v122; double *{rs}C = v118;",
   "    int64_t i = 0;",
   f"    for (; i + {UI} <= n; i += {UI}) {{",
   "        int64_t k = 0;",
   f"        for (; k + {UK} <= n; k += {UK}) {{"]
for r in range(UI):
    for q in range(UK):
        o.append(f"            const double a{r}_{q} = A[(i + {r}) * n + k + {q}];")
for q in range(UK): o.append(f"            const double *{rs}b{q} = B + (k + {q}) * n;")
for r in range(UI): o.append(f"            double *{rs}c{r} = C + (i + {r}) * n;")
o.append("            for (int64_t j = 0; j < n; j++) {")
for q in range(UK): o.append(f"                const double y{q} = b{q}[j];")
for r in range(UI):
    e=f"c{r}[j]"
    for q in range(UK): e=f"({e} + a{r}_{q} * y{q})"
    o.append(f"                c{r}[j] = {e};")
o.append("            }")
o.append("        }")
o.append("        for (; k < n; k++) {")
for r in range(UI):
    o.append(f"            {{ const double aik = A[(i + {r}) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + {r}) * n + j] += aik * B[k * n + j]; }}")
o.append("        }")
o.append("    }")
o.append("    for (; i < n; i++) for (int64_t k = 0; k < n; k++) { const double aik = A[i * n + k]; for (int64_t j = 0; j < n; j++) C[i * n + j] += aik * B[k * n + j]; }")
o.append("    }")
print("\n".join(o))
