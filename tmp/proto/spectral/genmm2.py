# Matmul: k tiled by KC (outermost), then i by UI, k by UK jammed, j inner. Per c element k stays ascending.
import sys
UI=int(sys.argv[1]); UK=int(sys.argv[2]); KC=int(sys.argv[3])
o=[f"    /* MM2 UI={UI} UK={UK} KC={KC} */", "    {",
   "    const int64_t n = v110;",
   "    const double *__restrict A = v114; const double *__restrict B = v122; double *__restrict C = v118;",
   f"    for (int64_t kk = 0; kk < n; kk += {KC}) {{",
   f"    const int64_t ke = kk + {KC} < n ? kk + {KC} : n;",
   "    int64_t i = 0;",
   f"    for (; i + {UI} <= n; i += {UI}) {{",
   "        int64_t k = kk;",
   f"        for (; k + {UK} <= ke; k += {UK}) {{"]
for r in range(UI):
    for q in range(UK):
        o.append(f"            const double a{r}_{q} = A[(i + {r}) * n + k + {q}];")
for q in range(UK): o.append(f"            const double *__restrict b{q} = B + (k + {q}) * n;")
for r in range(UI): o.append(f"            double *__restrict c{r} = C + (i + {r}) * n;")
o.append("            for (int64_t j = 0; j < n; j++) {")
for q in range(UK): o.append(f"                const double y{q} = b{q}[j];")
for r in range(UI):
    e=f"c{r}[j]"
    for q in range(UK): e=f"({e} + a{r}_{q} * y{q})"
    o.append(f"                c{r}[j] = {e};")
o.append("            }")
o.append("        }")
o.append("        for (; k < ke; k++) {")
for r in range(UI):
    o.append(f"            {{ const double aik = A[(i + {r}) * n + k]; for (int64_t j = 0; j < n; j++) C[(i + {r}) * n + j] += aik * B[k * n + j]; }}")
o.append("        }")
o.append("    }")
o.append("    for (; i < n; i++) for (int64_t k = kk; k < ke; k++) { const double aik = A[i * n + k]; for (int64_t j = 0; j < n; j++) C[i * n + j] += aik * B[k * n + j]; }")
o.append("    }")
o.append("    }")
print("\n".join(o))
