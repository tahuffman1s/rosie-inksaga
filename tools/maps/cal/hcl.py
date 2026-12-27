from lib import *
def city():
    c=C(51,30,'.'); rnd=scatter(c,21,0.05,0.02)
    c.frame(0,0,51,28,'^'); c.rect(0,28,51,2,'t')
    c.rect(22,28,7,2,'.'); c.vl(25,2,29)
    c.g[27][25]='g'; c.g[1][25]='U'; c.g[0][25]='^'
    c.put(23,28,'l'); c.put(27,28,'l')
    # the Lanternmarket
    c.rect(19,10,13,10,'_')
    c.hl(2,48,14); c.hl(3,47,8); c.hl(2,47,22)
    c.rect(19,10,13,10,'_'); c.put(25,15,'w')
    for (x,y) in [(19,10),(31,10),(19,19),(31,19),(22,15),(28,15)]: c.g[y][x]='l'
    c.put(20,11,'cc'); c.put(21,12,'1'); c.put(28,11,'cc'); c.put(28,12,'2')
    c.put(20,17,'cc'); c.put(21,16,'3'); c.put(28,17,'xx'); c.put(29,16,'4')
    c.put(23,18,'*5*'); c.put(23,19,'***'); c.put(27,13,'6'); c.put(23,12,'7'); c.put(26,17,'8')
    # north-west: the Athenaeum and the Lamplit hall
    c.house(2,2,9,5,4,'N'); c.put(4,6,'|'); c.put(8,6,'|'); c.house(12,3,4,4,1,'G')
    c.vl(6,7,8); c.vl(13,7,8)
    c.put(3,10,'*i*'); c.put(9,10,'*i*'); c.put(6,11,'w'); c.put(4,12,'y.y'); c.put(8,12,'y.y')
    c.put(15,10,'tt'); c.put(16,11,'t'); c.put(2,9,'l'); c.put(11,9,'l')
    c.put(7,9,'9'); c.put(12,11,'0'); c.put(5,13,'D')
    # north-east: the inn, the Lodge, lamplighters, the map-maker
    c.house(36,2,7,4,3,'I'); c.house(44,2,5,4,2,'L'); c.vl(39,6,8); c.vl(46,6,8)
    c.put(35,5,'l'); c.put(43,5,'s')
    c.house(36,10,5,3,2,'O'); c.house(43,10,5,3,2,'H'); c.vl(38,13,13); c.vl(45,13,13)
    c.put(41,12,'u'); c.put(42,12,'u'); c.put(34,11,'tt'); c.put(48,9,'Z')
    # south-west: chandler, general; the arch to the Wards; the stable yard
    c.house(3,17,5,4,2,'C'); c.house(10,17,5,4,2,'S'); c.vl(5,21,21); c.vl(12,21,21)
    c.put(8,20,'u'); c.put(15,20,'x')
    c.g[22][1]='V'; c.g[22][0]='^'
    c.frame(4,24,8,3,'f'); c.g[24][8]='.'; c.put(6,25,'F'); c.put(9,25,'F')
    c.put(16,24,'l')
    # south-east: armoury, apothecary, the shabby door
    c.house(36,17,5,4,2,'W'); c.house(43,17,5,4,2,'P'); c.vl(38,21,21); c.vl(45,21,21)
    c.put(41,20,'n')
    c.house(43,23,4,3,1,'M'); c.hl(26,46,26)
    c.put(47,25,'z'); c.put(42,25,'u'); c.put(40,24,'R')
    c.put(34,24,'l')
    # the gate
    c.put(24,25,'J'); c.put(25,28,'A'); c.put(27,24,'K'); c.put(22,24,'B')
    c.put(33,13,'Q'); c.put(17,13,'X'); c.put(18,16,'T'); c.put(32,21,'E')
    ents=[('A','mark on :'),('g','x')]
    ents=[('A','mark on :'),
     ('U','warp hcl_hill A on d'),('V','warp hcl_wards A on d'),
     ('N','warp hcl_ath_lobby B on +'),('G','warp gld_lamplit A on +'),('L','warp gld_lodge_hcl A on +'),
     ('M','warp gld_den_hcl A on +'),('I','warp hcl_inn B on +'),('O','warp hcl_lampers B on +'),
     ('H','warp hcl_carto B on +'),('C','warp hcl_chandler B on +'),('S','warp hcl_general B on +'),
     ('W','warp hcl_armoury B on +'),('P','warp hcl_apoth B on +'),
     ('Y','npc hcl_gate_serjeant on + if !corwin_joined'),
     ('J','npc hcl_gate_guard'),
     ('T','sign "The Lanternmarket. Founded 412. Weights and measures by the Crown; opinions free."'),
     ('E','sign "South Gate. Brindleford and the west, by the High Road. Carts keep left."'),
     ('1','npc hcl_stall_fish'),('2','npc hcl_stall_books'),('3','npc hcl_stall_spice'),('4','npc hcl_stall_tinker'),
     ('5','npc hcl_maud'),('6','npc hcl_crier'),('7','npc hcl_goodwife'),('8','npc hcl_urchin'),
     ('9','npc hcl_student_a'),('0','npc hcl_student_b'),('D','npc hcl_gardener'),
     ('F','npc hcl_horse'),('R','npc hcl_lookout'),
     ('K','npc hcl_beggar'),('B','npc hcl_bard'),('Q','npc hcl_sylvar_herbwife'),('X','npc hcl_watchman'),
     ('Z','chest ink_vial 2'),
    ]
    rows=c.rows()
    rows[27]=rows[27][:25]+'Y'+rows[27][26:]
    def sign(x,y,sym,text):
        r=list(rows[y]); assert r[x]=='s',(x,y,r[x]); r[x]=sym; rows[y]=''.join(r); ents.append((sym,'sign "%s"'%text))
    props=[('name','Highcalder'),('theme','city'),('kind','town'),('world','highcalder'),('encounters','-'),('level','6'),('enter','hcl_enter')]
    return rows,ents,props
def hill():
    c=C(34,30,'.'); rnd=scatter(c,31,0.05,0.03)
    c.frame(0,0,34,30,'^')
    c.vl(16,9,28); c.hl(3,30,23)
    c.g[28][16]='A'
    # Calder Keep
    c.rect(8,1,17,7,'r'); c.vl(8,1,8,'^'); c.vl(24,1,8,'^'); c.vl(13,1,3,'^'); c.vl(19,1,3,'^')
    c.put(9,8,'#v#v#v|K|v#v#v#'); c.put(8,8,'^'); c.put(24,8,'^')
    c.put(13,10,'i'); c.put(19,10,'i'); c.put(12,12,'l'); c.put(20,12,'l')
    c.put(15,9,'1'); c.put(17,9,'1'); c.put(16,9,'2'); c.put(14,12,'3')
    c.hl(11,21,13,'_'); c.hl(11,21,11,'_'); c.rect(11,9,11,5,'_'); c.vl(16,9,13); c.put(13,10,'i'); c.put(19,10,'i'); c.put(12,12,'l'); c.put(20,12,'l')
    c.put(15,9,'1'); c.put(17,9,'1'); c.put(16,9,'2'); c.put(14,12,'3')
    # the royal garden
    c.rect(2,3,4,3,'~'); c.put(2,2,'*y*y*'); c.put(2,6,'*****'); c.put(1,8,'y*y*y*'); c.put(3,10,'4'); c.put(6,4,'*'); c.put(1,12,'Z')
    c.put(5,9,'t'); c.put(2,11,'t')
    # the knights' yard
    c.frame(26,2,7,10,'f'); c.g[11][29]='.'; c.rect(27,3,5,8,'_'); c.put(28,4,'|'); c.put(30,4,'|'); c.put(28,6,'5'); c.put(30,8,'6'); c.vl(29,12,22)
    # temple, the kings' plot
    c.house(2,17,7,5,3,'P'); c.vl(5,22,22); c.put(1,21,'l'); c.put(9,21,'l'); c.put(10,19,'7')
    c.frame(2,25,9,4,'f'); c.g[25][6]='.'; c.put(3,26,'g.g.g.g'); c.put(3,27,'.....R.'); c.vl(6,24,24)
    # the houses of the great
    c.house(19,17,5,4,2,'N'); c.house(26,17,6,4,2,'H'); c.vl(21,21,22); c.vl(28,21,22)
    c.put(25,20,'y'); c.put(18,20,'y'); c.put(29,21,'8'); c.put(22,25,'9'); c.put(12,25,'0')
    c.put(20,26,'*i*'); c.put(25,26,'tt'); c.put(13,27,'t')
    ents=[('A','warp hcl_city U on d'),('K','warp hcl_keep_hall B on +'),('P','warp hcl_temple B on +'),
     ('N','warp hcl_noble B on +'),('H','warp hcl_pryce_house B on + if pryce_exposed'),
     ('1','npc hcl_keep_guard on _'),('2','npc hcl_keep_halberd on : if q.mq01 < 60'),('3','npc hcl_petitioner on _'),
     ('4','npc hcl_royal_gardener'),('5','npc hcl_knight_drill on _'),('6','npc hcl_squire on _'),
     ('7','npc hcl_acolyte_sun'),('8','npc hcl_pryce_footman if !pryce_exposed'),('8','npc hcl_seal_guard if pryce_exposed'),
     ('9','npc hcl_lady_stroll'),('0','npc hcl_old_soldier'),
     ('Z','chest seed_wit'),('R','rub hcl_rub_kings'),]
    rows=c.rows()
    props=[('name',"King's Hill"),('theme','city'),('kind','town'),('encounters','-'),('level','6')]
    return rows,ents,props
def wards():
    c=C(34,30,'.'); rnd=scatter(c,41,0.10,0.0)
    c.frame(0,0,34,30,'^')
    c.rect(1,12,32,2,'~'); c.put(8,12,'='); c.put(8,13,'='); c.put(24,12,'='); c.put(24,13,'=')
    c.hl(2,32,7); c.g[7][32]='A'; c.g[7][33]='^'
    c.vl(8,7,22); c.vl(24,7,16); c.put(8,12,'='); c.put(8,13,'='); c.put(24,12,'='); c.put(24,13,'=')
    c.house(3,2,4,4,1,'C'); c.house(9,2,5,4,2,'D'); c.house(17,2,4,4,1,'E'); c.house(24,2,5,4,2,'F')
    for x in (4,11,18,26): c.vl(x,6,6)
    c.put(7,5,'u'); c.put(15,5,'x'); c.put(22,5,'u'); c.put(30,5,'z'); c.put(15,4,'f'); c.put(16,4,'f')
    c.put(14,9,'1'); c.put(20,9,'2'); c.put(28,9,'3'); c.put(5,10,'4'); c.put(12,10,'x'); c.put(30,10,'l')
    # south bank: the old well, Jory's, the Dark Row
    c.hl(3,24,16)
    c.put(4,20,'y'); c.put(5,21,'w'); c.put(5,22,'G'); c.put(4,22,'5'); c.hl(5,8,23); c.vl(5,23,23)
    c.put(6,20,'l'); c.put(2,24,'z')
    c.house(11,18,5,3,2,'J'); c.vl(13,21,22); c.hl(8,13,22)
    c.frame(18,18,14,10,'#'); c.rect(19,19,12,8,'.'); c.g[18][24]='+'; c.vl(24,17,17)
    c.put(19,20,'#########.##'); c.put(19,23,'##.#########'); c.put(19,25,'#######.####') if False else None
    c.put(20,19,'l'); c.put(20,20,'?'); c.put(29,22,'l'); c.put(19,24,'l'); c.put(29,26,'l')
    c.put(21,19,'6'); c.put(28,22,'7'); c.put(20,24,'8'); c.put(28,26,'9')
    c.put(19,26,'R'); c.put(30,24,'Z'); c.put(26,21,'z'); c.put(23,26,'u')
    c.put(3,26,'tt'); c.put(10,26,'0'); c.put(14,25,'x'); c.put(15,25,'x'); c.put(2,17,'K'); c.put(7,21,'S')
    ents=[('A','warp hcl_city V on d'),
     ('C','warp hcl_low_tamsin B on +'),('D','warp hcl_low_kerr B on +'),('E','warp hcl_low_wash B on +'),('F','warp hcl_low_odalys B on +'),
     ('J','warp hcl_low_jory B on +'),
     ('1','npc hcl_w_ratcatcher'),('2','npc hcl_w_girl'),('3','npc hcl_w_docker'),('4','npc hcl_w_cat'),
     ('5','npc hcl_w_wellwife'),('G','trigger hcl_oldwell'),
     ('6','trigger hcl_dark1'),('7','trigger hcl_dark2'),('8','trigger hcl_dark3'),('9','trigger hcl_dark4'),
     ('R','rub hcl_rub_row'),('Z','chest gold 120'),('0','npc hcl_w_drunk'),('K','sign "An iron grate over the Under-Calder. Something below breathes out, slowly, like a sleeper."'),('S','mark'),]
    rows=c.rows()
    props=[('name','The Low Wards'),('theme','city'),('kind','town'),('encounters','-'),('level','6')]
    return rows,ents,props
if __name__=='__main__':
    
    for f in (city,hill,wards):
        rows,ents,props=f(); print('\n'.join(rows)); print()
