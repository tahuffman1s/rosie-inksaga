import os
ROOT='/home/user/rosie-inksaga/data/maps/'
class C:
    def __init__(s,w,h,fill='.'):
        s.w,s.h=w,h; s.g=[[fill]*w for _ in range(h)]
    def put(s,x,y,t):
        for i,ch in enumerate(t):
            if ch!='?': s.g[y][x+i]=ch
    def rect(s,x,y,w,h,ch):
        for j in range(y,y+h):
            for i in range(x,x+w): s.g[j][i]=ch
    def frame(s,x,y,w,h,ch):
        for i in range(x,x+w): s.g[y][i]=ch; s.g[y+h-1][i]=ch
        for j in range(y,y+h): s.g[j][x]=ch; s.g[j][x+w-1]=ch
    def hl(s,x0,x1,y,ch=':'):
        for i in range(min(x0,x1),max(x0,x1)+1): s.g[y][i]=ch
    def vl(s,x,y0,y1,ch=':'):
        for j in range(min(y0,y1),max(y0,y1)+1): s.g[j][x]=ch
    def house(s,x,y,w,h,door,sym,wall='#'):
        s.rect(x,y,w,h-1,'r')
        for i in range(w):
            s.g[y+h-1][x+i]= 'v' if (i%2==1 and i not in (0,w-1)) else wall
        s.g[y+h-1][x+door]=sym
    def stamp(s,x,y,rows):
        for j,r in enumerate(rows): s.put(x,y+j,r)
    def find(s,ch):
        return [(x,y) for y in range(s.h) for x in range(s.w) if s.g[y][x]==ch]
    def rows(s): return [''.join(r) for r in s.g]
def block(kind,id,props,rows=None,ents=()):
    out=[f'[{kind} {id}]']
    for k,v in props: out.append(f'{k} = {v}')
    for k,v in ents: out.append(f'{k} = {v}')
    if rows is not None:
        out.append('grid:'); out+=rows
    return '\n'.join(out)+'\n'
def interior(id,name,theme,room,ents,extra=()):
    """room: list of strings; centred on a 17x15 page of void."""
    w=max(len(r) for r in room); h=len(room)
    assert w<=17 and h<=15,(id,w,h)
    assert all(len(r)==w for r in room),(id,[len(r) for r in room])
    c=C(17,15,'#')
    c.stamp((17-w)//2,(15-h)//2,room)
    used=set(ch for r in room for ch in r if ch.isupper() or ch.isdigit())
    es=[(k,v) for k,v in ents]
    for k,_ in es: assert k in used,(id,k,'not in grid')
    for u in used: assert u in dict(es),(id,u,'no line')
    return block('map',id,[('name',name),('theme',theme),('kind','interior'),('encounters','-')]+list(extra),c.rows(),es)
def write(fn,blocks,head=''):
    with open(ROOT+fn,'w') as f:
        f.write(head+'\n'+'\n'.join(blocks))
import random
def scatter(c,seed,det=0.07,fl=0.03):
    rnd=random.Random(seed)
    for y in range(c.h):
        for x in range(c.w):
            r=rnd.random()
            if r<det: c.g[y][x]=','
            elif r<det+fl: c.g[y][x]='*'
    return rnd
