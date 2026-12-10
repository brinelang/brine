p = 'compiler/x64.br'
s = open(p, encoding='utf-8').read()
old = '''        var args: [CArg] = []
        let ind = x.op == Op.CallInd
        var name = x.s'''
new = '''        if x.op == Op.Call and x.b == 1 and x.d >= 0:
            if x.s == "brine_bytes_rev":
                self.bytes_rev(x)
                return
            if x.s == "brine_bytes_rotl":
                self.bytes_rotl(x)
                return
            if x.s == "brine_bytes_copy":
                self.bytes_copy(x)
                return
        var args: [CArg] = []
        let ind = x.op == Op.CallInd
        var name = x.s'''
assert s.count(old) == 1
s = s.replace(old, new)

old = '''    # ------------------------------------------------------------ conversions'''
new = open('tmp/t/idiom_x64.br', encoding='utf-8').read() + old
assert s.count(old) == 1
s = s.replace(old, new)
open(p, 'w', encoding='utf-8', newline='').write(s)

p = 'compiler/ra.br'
s = open(p, encoding='utf-8').read()
old = '''        or n == "brine_box_dec"
    )'''
new = '''        or n == "brine_box_dec"
        or (n == "brine_bytes_rev" and x.d >= 0)
    )'''
assert s.count(old) == 1
s = s.replace(old, new)
open(p, 'w', encoding='utf-8', newline='').write(s)
