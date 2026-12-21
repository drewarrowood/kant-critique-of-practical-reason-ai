#!/usr/bin/env python3
"""For every German quotation „...“, read the citation in the following parenthesis and check that the
quoted text occurs at the cited file line(s) L (within the cited span), and that the AA page matches."""
import re,glob,os
SRC='/workspace/kant-seed/sources/'
ROOT=os.path.dirname(os.path.abspath(__file__))
def norm(s):
    s=re.sub(r'\|\d+\.\d+\|',' ',s); s=re.sub(r'#\d+#',' ',s)
    s=re.sub(r'^AA \S+ \S+ \|',' ',s,flags=re.M)
    s=s.replace('=','').replace('_',''); s=re.sub(r'\*\)',' ',s)
    s=re.sub(r'\s+([,.;:!?])',r'\1',s)
    return re.sub(r'\s+',' ',s).strip()
files={os.path.basename(f):open(f,encoding='utf-8').read().split('\n') for f in glob.glob(SRC+'de-*.txt')}
SHELF='/workspace/kant-likeness/sources/'
for f in glob.glob(SHELF+'kant-corpus/de-*.txt'):
    files['kant-corpus/'+os.path.basename(f)]=open(f,encoding='utf-8').read().split('\n')
ok=bad=noloc=0
for f in sorted(glob.glob(ROOT+'/**/*.md',recursive=True)):
    t=open(f,encoding='utf-8').read(); cur=None
    for m in re.finditer(r'`((?:kant-corpus/)?de-[\w\-\.]+\.txt)`|„(.+?)“', t, flags=re.S):
        if m.group(1): cur=m.group(1); continue
        q=norm(m.group(2))
        tail=t[m.end():m.end()+260]
        pm=re.match(r'\s*\(([^)]*)\)', tail)
        cite=pm.group(1) if pm else ''
        fm=re.search(r'`((?:kant-corpus/)?de-[\w\-\.]+\.txt)`', cite)
        lm=re.search(r'L(\d+)(?:[–-](\d+))?', cite)
        if not lm:
            noloc+=1; continue
        owners=[k for k,v in files.items() if q.rstrip('.,;:!? ') in norm('\n'.join(v)) and not k.endswith(('-pg6343.txt','-pg30821.txt','-pg41197.txt','-pg6342.txt'))]
        src = fm.group(1) if fm else (owners[0] if owners else None)
        if src is None or len(owners)!=1:
            bad+=1; print('OWNER?', os.path.relpath(f,ROOT), owners, q[:60]); continue
        a=int(lm.group(1)); b=int(lm.group(2) or a)
        lines=files[src]
        seg=norm('\n'.join(lines[max(0,a-2):b+1]))
        # AA page check
        good = q.rstrip('.,;:!? ') in seg
        aa=re.search(r'AA ([IVX]+) (\d+)', cite)
        if good and aa:
            vol,pg=aa.group(1),int(aa.group(2))
            ctx='\n'.join(lines[max(0,a-12):b+2])
            if src.endswith('pg49543.txt'):
                pages=[int(x) for x in re.findall(r'\|(\d+)\.\d+\|', ctx)]
                good = pg in pages or (pages and min(abs(pg-x) for x in pages)<=1)
            else:
                good = re.search(r'AA '+vol+' 0*%d[: ]'%pg, ctx) is not None
        if good: ok+=1
        else:
            bad+=1; print('LOC?', os.path.relpath(f,ROOT), src, cite[:80], '|', q[:60])
print(f'located quotes checked: {ok} ok, {bad} doubtful, {noloc} without L in citation')
