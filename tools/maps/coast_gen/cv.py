class Cv:
    def __init__(s,w,h,fill='.'):
        s.w,s.h=w,h; s.g=[[fill]*w for _ in range(h)]
    def put(s,x,y,t):
        for i,c in enumerate(t):
            if 0<=x+i<s.w and 0<=y<s.h: s.g[y][x+i]=c
    def rect(s,x,y,w,h,c):
        for j in range(h): s.put(x,y+j,c*w)
    def hl(s,x1,x2,y,c=':'):
        for x in range(min(x1,x2),max(x1,x2)+1): s.g[y][x]=c
    def vl(s,x,y1,y2,c=':'):
        for y in range(min(y1,y2),max(y1,y2)+1): s.g[y][x]=c
    def house(s,x,y,w,rh,door,sym='+'):
        # roof rh rows, wall row at y+rh with door at x+door
        s.rect(x,y,w,rh,'r')
        wall=''.join('v' if (i%2==1 and i not in(0,w-1)) else '#' for i in range(w))
        wall=list(wall); 
        for d in (door-1,door+1):
            if 0<=d<w and wall[d]=='v' and w<5: wall[d]='#'
        wall[door]=sym
        s.put(x,y+rh,''.join(wall))
    def scatter(s,ch,pts):
        for x,y in pts: s.g[y][x]=ch
    def rows(s): return [''.join(r) for r in s.g]
    def show(s):
        print('   '+''.join(str(i%10) for i in range(s.w)))
        for j,r in enumerate(s.rows()): print('%2d %s'%(j,r))
def room(rows,w=17,h=15):
    """centre a small room in a w x h void page (void = space, padded with # frame not needed)"""
    rh=len(rows); rw=max(len(r) for r in rows)
    top=(h-rh)//2; left=(w-rw)//2
    out=[]
    for j in range(h):
        if top<=j<top+rh:
            r=rows[j-top].ljust(rw)
            out.append((' '*left+r).ljust(w))
        else: out.append(' '*w)
    return out

def pad(rows,w=17,h=15,fill='#'):
    rh=len(rows); rw=max(len(r) for r in rows)
    assert rw<=w and rh<=h,(rw,rh)
    assert all(len(r)==rw for r in rows),[ (i,len(r)) for i,r in enumerate(rows)]
    top=(h-rh)//2; left=(w-rw)//2
    out=[]
    for j in range(h):
        if top<=j<top+rh: out.append(fill*left+rows[j-top]+fill*(w-left-rw))
        else: out.append(fill*w)
    return out
def block(id,name,theme,kind,rows,ents,extra=''):
    used=set(ch for r in rows for ch in r if ch.isupper() or ch.isdigit())
    defd=set(e.split('=')[0].strip() for e in ents)
    assert used==defd,(id,sorted(used-defd),sorted(defd-used))
    w=len(rows[0]); assert all(len(r)==w for r in rows),(id,[len(r) for r in rows])
    s='[map %s]\nname = %s\ntheme = %s\nkind = %s\n'%(id,name,theme,kind)
    if extra: s+=extra.strip()+'\n'
    s+='\n'.join(ents)+'\ngrid:\n'+'\n'.join(rows)+'\n\n'
    return s
def interior(id,name,theme,rows,ents,extra='encounters = -'):
    return block(id,name,theme,'interior',pad(rows),ents,extra)
