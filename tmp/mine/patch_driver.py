import io
p='compiler/driver.br'
s=io.open(p,encoding='utf-8',newline='').read()
def rep(old,new):
    global s
    assert old in s, old[:60]
    s=s.replace(old,new,1)
rep('''const RT_C = embed("../runtime/brine_rt.c")
''','''const RT_C = embed("../runtime/brine_rt.c")
const CPU_C = embed("../runtime/brine_cpu.c")
''')
rep('''# Compile generated code to an executable. `dir` is a cache directory for
# intermediate files. Returns Ok(true) if the C compiler actually ran.
fn compile(code: Code, dest: str, dir: str, profile: Profile, plat: Platform) -> Result[bool, Diag]:
''','''# The x86-64 levels an optimized program is compiled for, as the extra C
# compiler flags of each: plain x86-64, then x86-64-v3 (AVX2) and x86-64-v4
# (AVX-512). runtime/brine_cpu.c picks one when the program starts, so the
# executable runs anywhere and still uses the vector units of newer CPUs.
# None (one plain build) for other profiles and targets.
fn cpu_levels(profile: Profile, plat: Platform, units: int) -> [[str]]:
    if profile != Profile.Release or plat != Platform.Host or os.arch() != "x86_64" or units != 1:
        return []
    return [
        ["-DBRINE_MAIN=brine_main_base"],
        ["-DBRINE_MAIN=brine_main_v3", "-march=x86-64-v3"],
        ["-DBRINE_MAIN=brine_main_v4", "-march=x86-64-v4"]
    ]

# Compile generated code to an executable. `dir` is a cache directory for
# intermediate files. Returns Ok(true) if the C compiler actually ran.
fn compile(code: Code, dest: str, dir: str, profile: Profile, plat: Platform) -> Result[bool, Diag]:
    match compile_levels(code, dest, dir, profile, plat, true):
        case Ok(ran):
            return Ok(ran)
        case Err(d):
            # a C compiler too old for x86-64-v3 and v4 (gcc < 11, clang < 12)
            # still makes a plain build
            if len(cpu_levels(profile, plat, 1)) == 0:
                return Err(d)
            match compile_levels(code, dest, dir, profile, plat, false):
                case Ok(ran):
                    return Ok(ran)
                case Err(_):
                    return Err(d)

fn compile_levels(code: Code, dest: str, dir: str, profile: Profile, plat: Platform, levels: bool) -> Result[bool, Diag]:
''')
rep('''    var units: [str] = []
    var native: [u8] = []
    var hashes: [str] = []
    match code:
        case Code.C(us):
            units = us
            for u in units:
                hashes.push(hex16(fnv(u + ukey)))
''','''    # C files with the extra flags each is compiled with
    var units: [(str, [str])] = []
    var native: [u8] = []
    var hashes: [str] = []
    match code:
        case Code.C(us):
            let lv = cpu_levels(profile, plat, len(us)) if levels else []
            for u in us:
                if len(lv) == 0:
                    units.push((u, []))
                for extra in lv:
                    units.push((u, extra))
            if len(lv) > 0:
                units.push((CPU_C, []))
            for u, extra in units:
                hashes.push(hex16(fnv(u + ukey + " ".join(extra))))
''')
rep('''    for i, u in enumerate(units):
        let obj = project.join(obj_dir, hashes[i] + ".o")''','''    for i, (u, extra) in enumerate(units):
        let obj = project.join(obj_dir, hashes[i] + ".o")''')
rep('''        var cmd = [cc]
        cmd.extend(flags)
        cmd.extend(["-I", rt_dir, "-c", c_path, "-o", tmp])''','''        var cmd = [cc]
        cmd.extend(flags)
        cmd.extend(extra)
        cmd.extend(["-I", rt_dir, "-c", c_path, "-o", tmp])''')
io.open(p,'w',encoding='utf-8',newline='').write(s)
