import re,sys,pathlib

# 静的確認:
# 1. 自クラス(MainActivity)のフィールド・メソッド参照が宣言されているか
#    (複数ファイル渡した時は宣言を合算する。別ファイルのメソッド参照を誤検出しない)
# 2. ラベルの重複・分岐先の欠落
# 3. 64bit値(wide)を枠の最後のレジスタに置いていないか (v136.4 の起動失敗の形)
# 4. 64bit値の置き場が、生きている隣のレジスタを上書きし、その後そのレジスタが
#    32bit/参照として使われていないか (v137 の起動失敗の形)
#    例: v9 に項目番号を保持したまま iget-wide v8 で64bit値を置くと v9 は
#    64bit値の上位半分になり、合流点で add-int v9 すると型が衝突して
#    クラス検証に失敗し、アプリが起動しない。
#    型の流れを追い、「64bit値の上位半分」と「32bit値/参照」が合流した
#    レジスタの使用を指摘する。
# 5. 例外ハンドラへの合流を含めた型の流れ (v142 の起動失敗の形)
#    例外が起きうる各命令の直前の型がハンドラへ合流する。
#    - new-instance 直後(コンストラクタ前)の未初期化オブジェクトを保持した
#      レジスタが、初期化済みの参照や null とハンドラで合流して使われる形
#      (remotePlaceholder の catch で return-object する形)。
#    - 一部の経路でしか代入されていないレジスタが合流後に使われる形
#      (remoteSearchCompute で StringBuilder を作る前の経路から合流点へ
#      進み、未定義のまま使う形)。
#    どちらもクラス検証に失敗し、アプリが起動しない。

def declarations(lines):
    fields=set(); methods=set()
    for l in lines:
        m=re.match(r'\.field .* (\w+):',l)
        if m: fields.add(m.group(1))
        m=re.match(r'\.method .* (\w+)\(',l)
        if m: methods.add(m.group(1))
    return fields,methods

def param_words(sig):
    params=0; j=0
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
    return params

def check_basic(lines,fields,methods):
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
            params=param_words(m.group(2))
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
        if re.search(r'\b(const-wide|iget-wide|iput-wide|sget-wide|sput-wide|aget-wide|aput-wide|move-wide|move-result-wide|return-wide|add-long|sub-long|mul-long|div-long|rem-long|and-long|or-long|xor-long|shl-long|shr-long|ushr-long|add-double|sub-double|mul-double|div-double|rem-double|neg-long|neg-double|long-to-double|double-to-long|int-to-long|int-to-double|float-to-long|float-to-double)\b',s):
            regs=re.findall(r'\b([vp]\d+)\b',s.split('->')[0])
            if regs:
                n=regnum(regs[0])
                if n is not None and n+1>=total:
                    problems.append(f"{cur}: wide op at last register {regs[0]} (frame {total}) line {i}: {s}")
        for f in re.findall(r'Ljp/melodyfiles/app/MainActivity;->(\w+):',s):
            if f not in fields: problems.append(f"{cur}: undeclared field {f} line {i}")
        for f in re.findall(r'Ljp/melodyfiles/app/MainActivity;->(\w+)\(',s):
            if f not in methods and f!='<init>' and (f.startswith('remote') or f.startswith('smb')): problems.append(f"{cur}: undeclared method {f} line {i}")
    flush()
    return problems

def _cat_of(d):
    return 'word' if d in 'ZBCSIF' else ('long' if d=='J' else ('double' if d=='D' else 'ref'))

def _parse_params(sig):
    out=[];j=0
    while j<len(sig):
        c=sig[j]
        if c=='L': k=sig.index(';',j); out.append(sig[j:k+1]); j=k+1
        elif c=='[':
            k=j
            while sig[k]=='[': k+=1
            k=sig.index(';',k)+1 if sig[k]=='L' else k+1
            out.append(sig[j:k]); j=k
        else: out.append(c); j+=1
    return out

def _merge(a,b):
    if a==b: return a
    if 'wconflict' in (a,b): return 'wconflict'
    if 'conflict' in (a,b): return 'conflict'
    if a.startswith('uninitobj') or b.startswith('uninitobj'):
        return 'conflict'
    if a=='uninit' or b=='uninit' or a=='maybeuninit' or b=='maybeuninit':
        return 'maybeuninit'
    if a=='zero' and b in ('word','ref'): return b
    if b=='zero' and a in ('word','ref'): return a
    if 'widehi' in (a,b) or a in ('long','double') or b in ('long','double'):
        return 'wconflict'
    return 'conflict'

def _parse_methods(lines):
    methods=[];cur=None
    for i,l in enumerate(lines,1):
        s=l.strip()
        m=re.match(r'\.method (.*) (\S+)\(([^)]*)\)(\S+)',s)
        if m:
            cur={'name':m.group(2),'flags':m.group(1),'params':_parse_params(m.group(3)),
                 'ins':[],'labels':{},'locals':0,'catch':[]}
            methods.append(cur);continue
        if s.startswith('.end method'): cur=None;continue
        if cur is None: continue
        m=re.match(r'\.locals (\d+)',s)
        if m: cur['locals']=int(m.group(1));continue
        m=re.match(r':(\w+)$',s)
        if m: cur['labels'][m.group(1)]=len(cur['ins']);continue
        m=re.match(r'\.(?:catch|catchall)(?: \S+)? \{:(\w+) \.\. :(\w+)\} :(\w+)',s)
        if m: cur['catch'].append((m.group(1),m.group(2),m.group(3)));continue
        if not s or s.startswith('.') or s.startswith('#'): continue
        cur['ins'].append((i,s))
    return methods

def _check_method_flow(m):
    problems=[];locals_=m['locals']
    pt=[]
    if 'static' not in m['flags']: pt.append('ref')
    for p in m['params']:
        pt.append(_cat_of(p))
        if _cat_of(p) in ('long','double'): pt.append('widehi')
    frame=locals_+len(pt); init=['uninit']*frame
    for k,t in enumerate(pt): init[locals_+k]=t
    ins,labels=m['ins'],m['labels']
    handler_edges={}
    for a,b,h in m.get('catch',[]):
        if a in labels and b in labels and h in labels:
            for k in range(labels[a],labels[b]):
                handler_edges.setdefault(k,[]).append(labels[h])
    def rn(r): return int(r[1:]) if r[0]=='v' else locals_+int(r[1:])
    def succ(idx):
        s=ins[idx][1];op=s.split()[0];out=[]
        labs=re.findall(r':(\w+)',s)
        if op.startswith('goto'):
            if labs and labs[0] in labels: out.append(labels[labs[0]])
        elif op.startswith('if-'):
            if labs and labs[0] in labels: out.append(labels[labs[0]])
            if idx+1<len(ins): out.append(idx+1)
        elif op.startswith('return') or op=='throw': pass
        elif idx+1<len(ins): out.append(idx+1)
        return out
    states=[None]*len(ins)
    if ins: states[0]=init
    for _ in range(300):
        changed=False
        for idx,(ln,s) in enumerate(ins):
            st=states[idx]
            if st is None: continue
            state=list(st);op=s.split()[0]
            head=s.split('->')[0]
            rs=re.findall(r'\b([vp]\d+)\b',head)
            uses=[];defs=[]
            if op.startswith('invoke'):
                brace=re.search(r'\{([^}]*)\}',s)
                if brace:
                    c=brace.group(1).strip()
                    if '..' in c:
                        a,b=[x.strip() for x in c.split('..')]
                        uses=list(range(rn(a),rn(b)+1))
                    elif c: uses=[rn(x.strip()) for x in c.split(',')]
            elif op.startswith(('iput','sput','aput','return','if-','throw','monitor')):
                uses=[rn(r) for r in rs]
            elif op=='check-cast':
                uses=[rn(rs[0])] if rs else []; defs=[(rn(rs[0]),'ref')] if rs else []
            elif rs:
                uses=[rn(r) for r in rs[1:]]
                if op.startswith('const-wide'): t='long'
                elif op=='new-instance': t=f'uninitobj@{idx}'
                elif op.startswith(('const-string','const-class','new-array')): t='ref'
                elif op.startswith('const'):
                    val=s.rsplit(',',1)[-1].strip()
                    t='zero' if val in ('0x0','0') else 'word'
                elif op.startswith('move-result-object') or op=='move-exception': t='ref'
                elif op.startswith('move-result-wide'): t='long'
                elif op.startswith('move-result'): t='word'
                elif op.startswith('move-object'):
                    t=state[rn(rs[1])] if len(rs)>1 and rn(rs[1])<frame else 'conflict'
                elif op.startswith('move-wide'): t='long'
                elif op.startswith('move'):
                    t=state[rn(rs[1])] if len(rs)>1 and rn(rs[1])<frame else 'conflict'
                elif re.match(r'(iget|sget|aget)',op):
                    if op.endswith('-object'): t='ref'
                    elif op.endswith('-wide'): t='long'
                    else: t='word'
                elif op.startswith('cmp'): t='word'
                elif '-long' in op or op.endswith('-to-long'): t='long'
                elif '-double' in op or op.endswith('-to-double'): t='double'
                else: t='word'
                defs=[(rn(rs[0]),t)]
            is_init=op.startswith('invoke') and ';-><init>(' in s
            for pos,n in enumerate(uses):
                if n>=frame: continue
                t=state[n]
                if t=='wconflict':
                    problems.append(f"{m['name']}: wide-pair conflict use of v{n} line {ln}: {s}")
                elif t in ('uninit','maybeuninit'):
                    problems.append(f"{m['name']}: undefined register use of v{n} line {ln}: {s}")
                elif t=='conflict':
                    problems.append(f"{m['name']}: conflict register use of v{n} line {ln}: {s}")
                elif t.startswith('uninitobj'):
                    if not (op.startswith('move-object') or (is_init and pos==0)):
                        problems.append(f"{m['name']}: uninitialized object use of v{n} line {ln}: {s}")
            if is_init and uses and uses[0]<frame and state[uses[0]].startswith('uninitobj'):
                site=state[uses[0]]
                state=['ref' if x==site else x for x in state]
            for n,t in defs:
                if n<frame:
                    state[n]=t
                    if t in ('long','double') and n+1<frame: state[n+1]='widehi'
            for j in succ(idx):
                if states[j] is None:
                    states[j]=list(state);changed=True
                else:
                    mg=[_merge(a,b) for a,b in zip(states[j],state)]
                    if mg!=states[j]: states[j]=mg;changed=True
            for j in handler_edges.get(idx,[]):
                if states[j] is None:
                    states[j]=list(st);changed=True
                else:
                    mg=[_merge(a,b) for a,b in zip(states[j],st)]
                    if mg!=states[j]: states[j]=mg;changed=True
        if not changed: break
    seen=set();out=[]
    for p in problems:
        if p not in seen: seen.add(p);out.append(p)
    return out

def check_wide_flow(lines):
    problems=[]
    for m in _parse_methods(lines):
        problems.extend(_check_method_flow(m))
    return problems

paths=sys.argv[1:]
all_lines={p:pathlib.Path(p).read_text().splitlines() for p in paths}
fields=set(); methods=set()
for lines in all_lines.values():
    f,m=declarations(lines); fields|=f; methods|=m
for path in paths:
    lines=all_lines[path]
    ps=check_basic(lines,fields,methods)+check_wide_flow(lines)
    print(path, len(ps))
    for p in ps[:40]: print(" ",p)
