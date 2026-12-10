p='compiler/dev_native.br'
s=open(p,encoding='utf-8').read()
s=s.replace('from x64 import emit_object\n','from x64 import emit_object, optimized\nfrom ir import dump\n',1)
s=s.replace('''    let (m, want, panics) = build()
''','''    let (m, want, panics) = build()
    if "--dump" in argv:
        match write_file(f"{DIR}/t.ir", dump(optimized(m, true))):
            case _:
                pass
''',1)
open(p,'w',encoding='utf-8',newline='').write(s)
