class C:
    def __init__(s,w,h,fill='.'):
        s.w,s.h=w,h; s.g=[[fill]*w for _ in range(h)]
    def put(s,x,y,t):
        for i,ch in enumerate(t):
            if 0<=x+i<s.w and 0<=y<s.h: s.g[y][x+i]=ch
    def get(s,x,y): return s.g[y][x]
    def rect(s,x,y,w,h,ch):
        for j in range(h): s.put(x,y+j,ch*w)
    def hl(s,x1,x2,y,ch=':'):
        for x in range(min(x1,x2),max(x1,x2)+1): s.g[y][x]=ch
    def vl(s,x,y1,y2,ch=':'):
        for y in range(min(y1,y2),max(y1,y2)+1): s.g[y][x]=ch
    def house(s,x,y,w,rh,door,dx=None,wall='#',roof='r',win=True):
        """roof rows y..y+rh-1, wall row y+rh, door symbol at x+dx"""
        if dx is None: dx=w//2
        s.rect(x,y,w,rh,roof)
        row=[wall]*w
        if win:
            for i in range(1,w-1):
                if abs(i-dx)>=2 and (i-dx)%2==0: row[i]='v'
        row[dx]=door
        s.put(x,y+rh,''.join(row))
    def border(s,ch='^'):
        for x in range(s.w): s.g[0][x]=ch; s.g[s.h-1][x]=ch
        for y in range(s.h): s.g[y][0]=ch; s.g[y][s.w-1]=ch
    def rows(s): return [''.join(r) for r in s.g]
    def show(s):
        print('    '+''.join(str(i%10) for i in range(s.w)))
        for j,r in enumerate(s.rows()): print('%3d %s'%(j,r))

def interior(rows,fill='#'):
    """pad a room drawn as rows (<=17 wide, <=15 high) to 17x15: centred, bottom-aligned"""
    w=max(len(r) for r in rows)
    assert all(len(r)==w for r in rows),[(len(r),r) for r in rows if len(r)!=w]
    assert w<=17 and len(rows)<=15,(w,len(rows))
    l=(17-w)//2; rt=17-w-l
    out=[fill*17]*(15-len(rows))+[fill*l+r+fill*rt for r in rows]
    return out

def mapblock(id,name,theme,kind,rows,ents,**kw):
    w=len(rows[0])
    for r in rows: assert len(r)==w,(id,len(r),w,r)
    used=set(''.join(rows))
    L=['[map %s]'%id,'name = %s'%name,'theme = %s'%theme,'kind = %s'%kind]
    for k,v in kw.items(): L.append('%s = %s'%(k,v))
    for k,v in ents:
        assert k in used,(id,'unused symbol',k)
        L.append('%s = %s'%(k,v))
    L.append('grid:'); L+=rows
    return '\n'.join(L)+'\n\n'
