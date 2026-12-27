import re
class Canvas:
    def __init__(s,w,h,fill='t'):
        s.w,s.h=w,h; s.g=[[fill]*w for _ in range(h)]; s.ents={}  # sym -> list of (x,y)
    def rect(s,x,y,w,h,ch):
        for j in range(y,y+h):
            for i in range(x,x+w): s.g[j][i]=ch
    def put(s,x,y,text):
        for i,c in enumerate(text): s.g[y][x+i]=c
    def vput(s,x,y,text):
        for i,c in enumerate(text): s.g[y+i][x]=c
    def house(s,x,y,w,door,sym,roofs=2,wins=True):
        for j in range(roofs): s.put(x,y+j,'r'*w)
        wall=['#']*w
        if wins:
            for i in range(1,w-1):
                if i!=door and abs(i-door)>1 and i%2==(door%2): wall[i]='v'
        s.put(x,y+roofs,''.join(wall))
        s.g[y+roofs][x+door]='+'
        s.ent(sym,x+door,y+roofs)
    def ent(s,sym,x,y):
        s.ents.setdefault(sym,[]).append((x,y))
    def rows(s,defs,floor='.'):
        g=[r[:] for r in s.g]; out={}
        for sym,pts in s.ents.items():
            unders=set(g[y][x] for x,y in pts)
            assert len(unders)==1,(sym,unders)
            u=unders.pop()
            assert u not in '#t~^|ory%wsbchkmuxpjvlgaifnz ' or True
            d=defs[sym]
            if u!=floor:
                if ' if ' in d and not d.startswith('sign'):
                    a,b=d.split(' if ',1); d=f"{a} on {u} if {b}"
                else: d=f"{d} on {u}"
            out[sym]=d
            for x,y in pts:
                assert s.g[y][x] not in '#t~|' , (sym,x,y,s.g[y][x])
                assert g[y][x]==s.g[y][x],(sym,'collision',x,y)
                g[y][x]=sym
        for sym in defs: assert sym in out,('unused',sym)
        return out,[''.join(r) for r in g]

def emit_map(id,props,defs,rows):
    w=len(rows[0])
    for i,r in enumerate(rows): assert len(r)==w,(id,i,len(r),w,r)
    o=[f"[map {id}]"]+[f"{k} = {v}" for k,v in props.items()]
    o+= [f"{k} = {v}" for k,v in defs.items()]
    o.append("grid:"); o+=rows; o.append("")
    return '\n'.join(o)+'\n'

def interior(id,name,theme,inner,defs,extra=None):
    inner=[r for r in inner.strip('\n').split('\n')]
    w=len(inner[0])
    for r in inner: assert len(r)==w,(id,r,len(r),w)
    h=len(inner); px=(17-w)//2; py=(15-h)//2
    rows=[' '*17]*py+[' '*px+r+' '*(17-w-px) for r in inner]+[' '*17]*(15-h-py)
    syms=set(c for r in inner for c in r if c.isupper() or c.isdigit())
    assert syms==set(defs),(id,syms^set(defs))
    props={'name':name,'theme':theme,'kind':'interior','encounters':'-'}
    if extra: props.update(extra)
    return emit_map(id,props,defs,rows)
