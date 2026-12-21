#!/usr/bin/env python3
"""verify_quotes.py — check every quotation in the repo's Markdown files against the sources on disk.
German quotes use „...“; English quotes attributed to a translation on disk use "...".
Kant sources: /workspace/kant-seed/sources/. Logic and spacetime shelf: /workspace/kant-likeness/sources/{logic,spacetime}/; physics shelf (Boltzmann, Clausius, Planck, Einstein 1905 light quanta): /workspace/kant-likeness/sources/physics/;
interlocutors shelf (Hume, Newton, Leibniz-Clarke, Hegel, Schopenhauer): /workspace/kant-likeness/sources/interlocutors/; Kant corpus (Religion, Idee, Anthropologie, Jäsche-Logik, Zum ewigen Frieden): /workspace/kant-likeness/sources/kant-corpus/.
Normalization: whitespace collapsed; Gutenberg emphasis '=' and '_' removed; inline markers |p.l| and
footnote markers #n# removed; AA line prefixes 'AA V 123:04 |' removed; double spaces in OCR collapsed;
LaTeX spacing \! and \, and math $ removed (Minkowski/Einstein Wikisource).
Own translations (marked 'own translation' / 'eigene Übersetzung' in the citation) are listed, not matched.
Located check: every quotation whose citation names a file and line(s) L must occur within those lines.
Also flags A/B page citations presented as verified."""
import re, glob, os, json, sys
SRC='/workspace/kant-seed/sources/'
SHELF='/workspace/kant-likeness/sources/'
ROOT=os.path.dirname(os.path.abspath(__file__))
def norm(s):
    s=s.replace('\u00ad','')
    s=re.sub(r'\|\d+\.\d+\|',' ',s)
    s=re.sub(r'#\d+#',' ',s)
    s=re.sub(r'^AA \S+ \S+ \|',' ',s,flags=re.M)
    s=s.replace('\\!','').replace('\\,','')
    s=s.replace('$','')
    s=s.replace('=','').replace('_','')
    s=re.sub(r'\*\)',' ',s)
    s=re.sub(r'(\w)- (\w)',r'\1\2',s)
    s=re.sub(r'(\w)-\s*\n\s*(\w)',r'\1\2',s)  # OCR line-end hyphenation 'Vor-\nzeichen'
    s=s.replace('’',"'").replace('‘',"'").replace('“','"').replace('”','"')
    s=re.sub(r'\s+',' ',s)
    s=re.sub(r'\s+([,.;:!?])',r'\1',s)
    return s.strip()
def hits(nq, text):
    return nq in text or (len(nq.rstrip('.,;:!? '))>3 and nq.rstrip('.,;:!? ') in text)
raw={}
for f in sorted(glob.glob(SRC+'*.txt')):
    raw[os.path.basename(f)]=open(f,encoding='utf-8').read()
for sub in ('logic','spacetime','physics','computability','interlocutors','kant-corpus'):
    for f in sorted(glob.glob(SHELF+sub+'/*.txt')):
        raw[sub+'/'+os.path.basename(f)]=open(f,encoding='utf-8').read()
corpus={k:norm(v) for k,v in raw.items()}
SHELF_PREFIX=('logic/','spacetime/','physics/','computability/','interlocutors/','kant-corpus/')
SHELF_RE=r'logic/|spacetime/|physics/|computability/|interlocutors/|kant-corpus/'
def is_shelf(k): return k.startswith(SHELF_PREFIX)
kant_de=' '.join(v for k,v in corpus.items() if k.startswith('de-') or k.startswith('kant-corpus/de-'))
kant_corpus_de=' '.join(v for k,v in corpus.items() if k.startswith('kant-corpus/de-'))
kant_en=' '.join(v for k,v in corpus.items() if k.startswith('en-'))
def is_en(k): return '-en' in k or os.path.basename(k).startswith('en-')
shelf_de=' '.join(v for k,v in corpus.items() if is_shelf(k) and '-de-' in k)
shelf_en_physics=' '.join(v for k,v in corpus.items() if k.startswith('physics/') and is_en(k))
shelf_en=' '.join(v for k,v in corpus.items() if is_shelf(k) and is_en(k))

def citation_after(t, end):
    """Return the citation span after a quotation: a parenthesis right after it, else up to 260 chars."""
    m=re.match(r'\s*\(', t[end:end+5])
    if m:
        i=end+m.end(); depth=1
        while i<len(t) and depth:
            if t[i]=='(': depth+=1
            elif t[i]==')': depth-=1
            i+=1
        return t[end:i], True
    return t[end:end+260].split('\n\n')[0], False

files=sorted(glob.glob(ROOT+'/**/*.md',recursive=True))
res={'kant_de':[], 'kant_corpus_de':[], 'shelf_de':[], 'own_de':[], 'kant_en':[], 'shelf_en':[], 'located':[], 'ab':[]}
for f in files:
    t=open(f,encoding='utf-8').read()
    rel=os.path.relpath(f,ROOT)
    for m in re.finditer(r'„(.+?)“', t, flags=re.S):
        q=m.group(1); nq=norm(q)
        cite,_=citation_after(t, m.end())
        pstart=t.rfind('\n\n',0,m.start())
        before=t[max(0,pstart):m.start()]
        if hits(nq, kant_corpus_de):
            res['kant_corpus_de'].append({'file':rel,'quote':q[:90],'ok':True})
        elif hits(nq, kant_de):
            res['kant_de'].append({'file':rel,'quote':q[:90],'ok':True})
        elif hits(nq, shelf_de):
            res['shelf_de'].append({'file':rel,'quote':q[:90],'ok':True,'cite':cite[:120]})
        elif 'eigene Übersetzung' in before or 'eigene Übersetzung' in cite[:40] or re.search(r'eigene Übersetzung:\s*$', before):
            res['own_de'].append({'file':rel,'quote':q[:90]})
        else:
            res['shelf_de' if re.search(SHELF_RE, cite) else 'kant_de'].append({'file':rel,'quote':q[:90],'ok':False})
    for m in re.finditer(r'(?<![\w])"([^"\n]+?)"', t):
        q=m.group(1); nq=norm(q)
        cite,paren=citation_after(t, m.end())
        para=t[m.end():m.end()+400].split('\n\n')[0]
        if re.search(SHELF_RE, cite) or (not paren and re.search(r'Saha|Bose|Lawson|Russell|Masius|Hirst', cite)):
            if 'own translation' in cite:
                continue
            pool = shelf_en_physics if ('physics/' in cite or re.search(r'Masius|Hirst', cite)) else shelf_en
            res['shelf_en'].append({'file':rel,'quote':q[:90],'ok':hits(nq, pool),'cite':cite[:140]})
        elif re.search(r'Abbott|Meiklejohn|Bernard|Carus', para) and 'own translation' not in cite[:160] and 'own translation' not in para[:0]:
            res['kant_en'].append({'file':rel,'quote':q[:90],'ok':hits(nq, kant_en)})
    # located check for any quotation with a named file and L in its citation
    for m in re.finditer(r'„(.+?)“|(?<![\w])"([^"\n]+?)"', t, flags=re.S):
        q=m.group(1) if m.group(1) is not None else m.group(2)
        cite,paren=citation_after(t, m.end())
        if not paren: continue
        if 'own translation' in cite: continue
        if m.group(1) is not None and 'eigene Übersetzung' in t[max(0,t.rfind('\n\n',0,m.start())):m.start()]: continue
        if not re.search(SHELF_RE+r'|Saha and Bose|Lawson|ebenda', cite):
            pstart0=t.rfind('\n\n',0,m.start())
            if not re.search(r'`(?:logic|spacetime|physics|computability)/', t[max(0,pstart0):m.start()]) or 'ebenda' not in cite: continue
        lm=re.search(r'L(\d+)(?:[–-](\d+))?', cite)
        if not lm: continue
        fm=re.search(r'`((?:logic/|spacetime/|physics/|computability/|interlocutors/|kant-corpus/)?[\w\-\.]+\.txt)`', cite)
        src=fm.group(1) if fm else None
        if src is None:
            # "ebenda" / "Saha and Bose" / "Abbott": inherit nearest preceding named file in the paragraph
            pstart=t.rfind('\n\n',0,m.start())
            prev=re.findall(r'`((?:logic/|spacetime/|physics/|computability/|interlocutors/|kant-corpus/)?[\w\-\.]+\.txt)`', t[max(0,pstart):m.start()])
            if 'ebenda' in cite and prev: src=prev[-1]
            elif 'Saha and Bose' in cite: src='spacetime/einstein-minkowski-1920-principle-of-relativity-saha-bose-en-pg66944.txt'
            elif 'Abbott' in cite: src='en-kpv-abbott-pg5683.txt'
            elif 'Lawson' in cite: src='spacetime/einstein-1920-relativity-special-general-lawson-en-pg30155.txt'
            elif prev: src=prev[-1]
        if 'eigene Übersetzung' in t[max(0,m.start()-60):m.start()] and m.group(1) is not None:
            continue
        if src is None or src not in raw:
            res['located'].append({'file':rel,'quote':q[:80],'ok':False,'why':'no source','cite':cite[:100]}); continue
        a=int(lm.group(1)); b=int(lm.group(2) or a)
        lines=raw[src].split('\n')
        seg=norm('\n'.join(lines[max(0,a-2):b+1]))
        res['located'].append({'file':rel,'quote':q[:80],'ok':hits(norm(q),seg),'src':src,'lines':f'L{a}-{b}','shelf':is_shelf(src)})
    for m in re.finditer(r'\b[AB]\s?\d{1,3}\b(?!\d|:)', t):
        ctx=t[max(0,m.start()-60):m.end()+40].replace('\n',' ')
        res['ab'].append({'file':rel,'hit':m.group(0),'ctx':ctx})
fail=False
def report(key,label):
    global fail
    xs=res[key]; bad=[x for x in xs if not x['ok']]
    print(f"{label}: {len(xs)}, mismatches: {len(bad)}")
    for x in bad: print('  MISS', x['file'], '|', x['quote'])
    if bad: fail=True
report('kant_de','Kant German quotations')
report('kant_corpus_de','Kant German quotations from the Kant corpus shelf (Religion, Idee, ...)')
report('shelf_de','Logic/spacetime/physics German quotations (shelf)')
report('kant_en','Kant English quotations attributed to translations on disk (Abbott etc.)')
report('shelf_en','Logic/spacetime/physics English quotations (shelf translations)')
print(f"German own translations of shelf originals (marked 'eigene Übersetzung', not matched): {len(res['own_de'])}")
loc=res['located']; lbad=[x for x in loc if not x['ok']]
print(f"Located quotations checked at cited file+lines: {len(loc)} ({sum(1 for x in loc if x.get('shelf'))} on the logic/spacetime/physics shelf), failures: {len(lbad)}")
for x in lbad: print('  LOC?', x)
if lbad: fail=True
print(f"A/B-like page tokens: {len(res['ab'])}")
for x in res['ab']: print('  AB?', x['file'], x['hit'], '|', x['ctx'])
json.dump(res, open('/workspace/kant-likeness/kpv-quote-check.json','w'), ensure_ascii=False, indent=1)
sys.exit(1 if fail else 0)
