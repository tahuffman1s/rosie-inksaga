import random
OUT='/home/user/rosie-inksaga/data/maps/'
class C:
    def __init__(s,w,h,fill='.'):
        s.w,s.h=w,h; s.g=[[fill]*w for _ in range(h)]
    def put(s,x,y,t):
        for i,ch in enumerate(t): s.g[y][x+i]=ch
    def rect(s,x,y,w,h,ch):
        for j in range(y,y+h):
            for i in range(x,x+w): s.g[j][i]=ch
    def box(s,x,y,w,h,ch):
        for i in range(x,x+w): s.g[y][i]=ch; s.g[y+h-1][i]=ch
        for j in range(y,y+h): s.g[j][x]=ch; s.g[j][x+w-1]=ch
    def hl(s,x1,x2,y,ch):
        for i in range(min(x1,x2),max(x1,x2)+1): s.g[y][i]=ch
    def vl(s,x,y1,y2,ch):
        for j in range(min(y1,y2),max(y1,y2)+1): s.g[j][x]=ch
    def house(s,x,y,w,roof=2,door=None,dx=None,wall='#'):
        s.rect(x,y,w,roof,'r')
        for i in range(w):
            s.g[y+roof][x+i]= 'v' if (i%2==1 and 0<i<w-1) else wall
        if door:
            if dx is None: dx=w//2
            s.g[y+roof][x+dx]=door
    def scatter(s,chs,n,seed,on='.'):
        r=random.Random(seed); k=0; tries=0
        while k<n and tries<5000:
            tries+=1
            x=r.randrange(1,s.w-1); y=r.randrange(1,s.h-1)
            if s.g[y][x]!=on: continue
            ok=True
            for dy in(-1,0,1):
                for dx in(-1,0,1):
                    c=s.g[y+dy][x+dx]
                    if c.isupper() or c.isdigit() or c in '+:': ok=False
            if not ok: continue
            s.g[y][x]=r.choice(chs); k+=1
    def copy(s):
        c=C(s.w,s.h); c.g=[r[:] for r in s.g]; return c
    def rows(s): return [''.join(r) for r in s.g]
def room(door='B',w=17,h=15,dx=None):
    c=C(w,h,'.'); c.box(0,0,w,h,'#')
    if door: c.g[h-1][dx if dx is not None else w//2]=door
    return c
_out={}
def emit(fname,mid,props,ents,c):
    rows=c.rows()
    used=set(ch for r in rows for ch in r if ch.isupper() or ch.isdigit())
    defd=set(e[0] for e in ents)
    assert used==defd, (mid,'grid-only',used-defd,'def-only',defd-used)
    assert all(len(r)==c.w for r in rows)
    for r in rows: assert not r.endswith(' '), (mid,r)
    t='[map %s]\n'%mid
    for k,v in props: t+='%s = %s\n'%(k,v)
    for s,v in ents: t+='%s = %s\n'%(s,v)
    t+='grid:\n'+'\n'.join(rows)+'\n\n'
    _out.setdefault(fname,[]).append(t)
def raw(fname,text): _out.setdefault(fname,[]).append(text.strip('\n')+'\n\n')
def flush():
    for f,ts in _out.items():
        open(OUT+f,'w').write(''.join(ts))
