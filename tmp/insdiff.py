import re,sys
txt=open(sys.argv[1],encoding='utf-8',errors='replace').read()
TC=float(sys.argv[2]); TN=float(sys.argv[3])
def sect(name):
    a=txt.index('=== ins '+name)
    b=txt.find('=== ins ',a+10)
    if b<0: b=txt.find('##[group]',a)
    out={}
    for l in txt[a:b].splitlines()[1:]:
        m=re.match(r'\s*([\d.]+)%\s+\[\.\]\s+(\S+)',l)
        if m: out[m.group(2)]=float(m.group(1))
    return out
c=sect('brc'); n=sect('brn')
print('listed C %.1f%%  native %.1f%%'%(sum(c.values()),sum(n.values())))
rows=[]
for k in set(c)|set(n):
    gc=c.get(k,0)*TC/100; gn=n.get(k,0)*TN/100
    rows.append((gn-gc,k,gc,gn))
rows.sort(reverse=True)
for d,k,gc,gn in rows[:50]: print(f'{d:+.3f} {k:45s} {gc:.3f} {gn:.3f}')
print('...')
for d,k,gc,gn in rows[-12:]: print(f'{d:+.3f} {k:45s} {gc:.3f} {gn:.3f}')
