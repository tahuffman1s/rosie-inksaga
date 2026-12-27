from lib import *
def build():
    c=C(34,30,'.'); rnd=scatter(c,11)
    c.frame(0,0,34,30,'t')
    for x in range(1,33):
        if rnd.random()<0.4: c.g[1][x]='t'
        if rnd.random()<0.4: c.g[28][x]='t'
    # the river Brindle
    c.rect(24,0,2,30,'~')
    c.vl(23,1,28,'"'); c.vl(26,1,28,'"')
    # the square
    c.rect(9,7,12,4,'_')
    # roads
    c.hl(0,33,12); c.put(24,12,'=='); c.put(23,12,':'); c.put(26,12,':')
    c.vl(6,6,12); c.vl(13,6,7); c.vl(20,6,7); c.vl(14,10,12)
    c.hl(6,20,6)
    c.vl(11,12,16); c.vl(20,12,16)
    # north row: the Hen, the Lodge, Tanner's
    c.house(3,2,7,4,3,'I'); c.house(11,2,5,4,2,'L'); c.house(18,2,5,4,2,'T')
    c.put(2,5,'l'); c.put(10,5,'s'); c.put(16,5,'l'); c.put(17,5,'u'); c.put(23,5,'?')
    c.put(14,8,'w'); c.put(9,7,'l'); c.put(20,10,'l')
    # the square's people and stalls
    c.put(11,8,'cc'); c.put(11,9,'1'); c.put(17,8,'x'); c.put(18,9,'2'); c.put(16,10,'3')
    # east bank: toll house, chapel, crow field
    c.house(28,7,4,4,1,'H'); c.put(27,12,'S'); c.put(32,10,'l')
    c.house(28,2,4,4,1,'C'); c.vl(29,6,6); c.hl(27,29,6);c.vl(27,6,11); c.put(28,11,'7')
    c.frame(27,15,6,8,'f'); c.rect(28,16,4,6,'"'); c.g[15][29]='.'; c.vl(29,13,14)
    c.put(30,18,'Y'); c.put(29,18,'.'); c.put(29,17,'.'); c.put(29,16,'.'); c.put(31,20,'|')
    c.put(28,25,'ttt'); c.put(29,26,'tt'); c.put(31,24,'Z')
    # the cattle fair (south-west)
    c.hl(2,20,17)
    c.frame(2,19,6,5,'f'); c.rect(3,20,4,3,'"'); c.g[19][4]='.'
    c.frame(9,19,6,5,'f'); c.rect(10,20,4,3,'"'); c.g[19][11]='.'
    c.put(12,21,'%'); c.put(12,18,'G'); c.put(11,20,'V'); c.put(8,18,'s')
    c.put(5,18,'Q'); c.put(15,18,'5')
    c.frame(2,25,6,3,'f'); c.put(3,26,'"6"6'); c.g[25][4]='.'
    c.put(9,26,'4'); c.put(12,25,'xx'); c.put(12,26,'u')
    # south-east of the west bank: smithy, two houses
    c.house(17,18,5,3,2,'W'); c.vl(19,21,21); c.hl(16,22,22); c.vl(20,17,17)
    c.house(16,24,3,3,1,'D'); c.house(20,24,3,3,1,'E'); c.vl(17,22,23); c.vl(21,22,23)
    c.hl(15,23,27); c.g[27][23]='.'
    c.put(22,20,'n'); c.put(16,20,'u')
    # people
    c.put(2,12,'A'); c.put(22,13,'8'); c.put(4,13,'9'); c.put(15,7,'K'); c.put(21,14,'F')
    c.put(7,9,'J'); c.put(3,8,'N'); c.put(22,8,'M'); c.put(30,13,'O'); c.put(24,12,'B')
    c.put(19,13,'P'); c.put(13,14,'R'); c.put(22,26,'U')
    ents=[('A','mark on :'),
     ('I','warp brf_inn B on +'),('L','warp gld_lodge_brf A on +'),('T','warp brf_store B on +'),
     ('H','warp brf_tollhouse B on +'),('C','warp brf_chapel B on +'),('W','warp brf_smithy B on +'),
     ('D','warp brf_marren B on +'),('E','warp brf_pawn B on +'),
     ('B','npc brf_sergeant on = if !corwin_joined'),
     ('S','npc brf_sergeant on : if corwin_joined'),
     ('7','npc brf_tollman'),
     ('1','npc brf_cheesewife'),('2','npc brf_pedlar'),('3','npc brf_crier'),
     ('Q','npc brf_auctioneer'),('G','npc brf_aggie'),('5','npc brf_drover'),('6','npc brf_horse'),
     ('4','npc brf_coper'),('8','npc brf_angler'),('9','npc brf_carter'),('K','npc brf_tout'),
     ('F','npc brf_mossman if !plume_leaf'),('J','npc brf_washer'),('N','npc brf_child'),('M','npc brf_dog'),
     ('O','npc brf_pilgrim'),('P','npc brf_fairgoer'),('R','npc brf_piper'),
     ('Y','trigger brf_crowfield'),('V','trigger brf_pen'),('Z','chest gold 60'),('U','rub brf_rub_stone'),
    ]
    rows=c.rows()
    def sign(x,y,sym,text):
        r=list(rows[y]); assert r[x]=='s',(x,y,r[x]); r[x]=sym; rows[y]=''.join(r); ents.append((sym,'sign "%s"'%text))
    sign(10,5,'0','The Speckled Hen. Beds, board, and no credit to knights.')
    sign(8,18,'X','Brindleford Spring Fair. Lot 6: Red Devon heifers, Thorn of Netherby. Lot 7: the same, but angrier.')
    props=[('name','Brindleford'),('theme','village'),('kind','town'),('world','brindleford'),('encounters','-'),('level','4'),('enter','brf_enter')]
    return block('map','brf_town',props,rows,ents), c
if __name__=='__main__':
    b,c=build(); print(b)
