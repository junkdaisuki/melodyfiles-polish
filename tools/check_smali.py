import re,sys,pathlib
def check(path):
    lines=pathlib.Path(path).read_text().splitlines()
    fields=set(); methods=set()
    for l in lines:
        m=re.match(r'\.field .* (\w+):',l)
        if m: fields.add(m.group(1))
        m=re.match(r'\.method .* (\w+)\(',l)
        if m: methods.add(m.group(1))
    problems=[]; cur=None; locals_=0; params=0; labels={}; branches=[]
    def regnum(r):
        if r[0]=='v': return int(r[1:])
        if r[0]=='p': return locals_+int(r[1:])
        return None
    def flush():
        if cur is None: return
        for lab,ln in branches:
            if lab not in labels: problems.append(f"{cur}: branch to missing {lab} line {ln}")
    for i,l in enumerate(lines,1):
        s=l.strip()
        m=re.match(r'\.method .* (\w+)\(([^)]*)\)',s)
        if m:
            flush(); cur=m.group(1); labels={}; branches=[]; locals_=0
            # param words
            sig=m.group(2); params=0; j=0
            while j<len(sig):
                c=sig[j]
                if c=='L': j=sig.index(';',j)+1; params+=1
                elif c=='[':
                    while sig[j]=='[': j+=1
                    if sig[j]=='L': j=sig.index(';',j)+1
                    else: j+=1
                    params+=1
                elif c in 'JD': params+=2; j+=1
                else: params+=1; j+=1
            if ' static ' not in s and not s.startswith('.method static'): params+=1
            continue
        if s.startswith('.end method'): flush(); cur=None; continue
        if cur is None: continue
        m=re.match(r'\.locals (\d+)',s)
        if m: locals_=int(m.group(1)); continue
        m=re.match(r':(\w+)',s)
        if m:
            if m.group(1) in labels and not m.group(1).startswith(('pswitch','sswitch')): problems.append(f"{cur}: duplicate label {m.group(1)} line {i}")
            labels[m.group(1)]=i; continue
        if re.match(r'(goto|if-|\.catchall)',s):
            for lab in re.findall(r':(\w+)',s):
                branches.append((lab,i))
        total=locals_+params
        # wide ops: first register operand must have pair inside frame
        if re.search(r'\b(const-wide|iget-wide|iput-wide|sget-wide|sput-wide|aget-wide|aput-wide|move-wide|move-result-wide|return-wide|add-long|sub-long|mul-long|div-long|rem-long|and-long|or-long|xor-long|shl-long|shr-long|ushr-long|add-double|sub-double|mul-double|div-double|rem-double|neg-long|neg-double|long-to-double|double-to-long|int-to-long|int-to-double|float-to-long|float-to-double)\b',s):
            regs=re.findall(r'\b([vp]\d+)\b',s.split('->')[0])
            # destination is first reg for most; for iput/aput/return source first too
            if regs:
                n=regnum(regs[0])
                if n is not None and n+1>=total:
                    problems.append(f"{cur}: wide op at last register {regs[0]} (frame {total}) line {i}: {s}")
        # own field/method refs
        for f in re.findall(r'Ljp/melodyfiles/app/MainActivity;->(\w+):',s):
            if f not in fields: problems.append(f"{cur}: undeclared field {f} line {i}")
        for f in re.findall(r'Ljp/melodyfiles/app/MainActivity;->(\w+)\(',s):
            if f not in methods and f!='<init>' and (f.startswith('remote') or f.startswith('smb')): problems.append(f"{cur}: undeclared method {f} line {i}")
    flush()
    return problems
for path in sys.argv[1:]:
    ps=check(path)
    print(path, len(ps))
    for p in ps[:40]: print(" ",p)
