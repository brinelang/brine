import subprocess, os
D='/mnt/c/Users/konar/code/brine/tmp/ps'
L=open(D+'/full.br').read().split('\n')
def crashes(lines):
    open('/tmp/r.br','w').write('\n'.join(lines))
    b=subprocess.run(['./brine','build','/tmp/r.br','-o','/tmp/r'],capture_output=True,cwd=os.path.expanduser('~/bci'))
    if b.returncode: return False
    r=subprocess.run(['/tmp/r'],env={**os.environ,'BRINE_THREADS':'1'},capture_output=True)
    return r.returncode==-11
assert crashes(L)
changed=True
while changed:
    changed=False
    for i in range(len(L)):
        if i>=len(L): break
        l=L[i]
        if not l.startswith('        let '): continue
        name=l.split()[1]
        M=L[:i]+L[i+1:]
        M=[x.replace(', '+name+',',',').replace(', '+name+')',')') if x.strip().startswith('print(') else x for x in M]
        if crashes(M):
            L=M; changed=True; break
print('\n'.join(L))
open(D+'/min.br','w').write('\n'.join(L))
