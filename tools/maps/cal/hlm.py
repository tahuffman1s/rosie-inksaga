from lib import *
import random
def build():
    c=C(34,30,'.')
    rnd=random.Random(7)
    for y in range(30):
        for x in range(34):
            r=rnd.random()
            if r<0.07: c.g[y][x]=','
            elif r<0.10: c.g[y][x]='*'
    c.frame(0,0,34,30,'t')
    # a second fringe of trees, loosely
    for x in range(1,33):
        if rnd.random()<0.45: c.g[1][x]='t'
        if rnd.random()<0.35: c.g[28][x]='t'
    for y in range(1,29):
        if rnd.random()<0.4: c.g[y][1]='t'
    # stream and its banks
    c.vl(31,1,28,'~'); c.vl(32,1,28,'t'); c.vl(30,1,13,'"')
    c.rect(18,2,12,11,'.')
    # roads
    c.hl(4,22,6); c.vl(22,6,21); c.hl(2,33,21)
    c.g[21][31]='='
    for x in (3,8,13): c.vl(x,20,20)
    c.vl(27,19,20)
    # top left: home, store, field
    c.house(3,3,5,3,2,'H'); c.house(10,3,5,3,2,'S')
    c.put(2,5,'f'); c.put(8,5,'f'); c.put(9,5,'*'); c.put(15,5,'l')
    c.rect(3,9,11,4,'"'); c.frame(2,8,13,6,'f'); c.g[13][8]='.'; c.g[8][8]='.'
    c.put(8,9,':'); c.put(8,10,':');c.put(8,11,':');c.put(8,12,':'); c.vl(8,6,8)
    c.put(9,14,'I')
    c.put(15,10,'ttt'); c.put(16,11,'t')
    # the green
    c.put(24,5,'tt'); c.put(24,6,'tt')
    c.put(20,4,'l'); c.put(29,4,'l'); c.put(24,10,'l')
    c.put(20,5,'1'); c.put(29,5,'2'); c.put(24,11,'3')
    c.put(27,9,'w'); c.put(26,9,'W'); c.put(28,9,'W'); c.put(27,10,'W'); c.put(27,8,'J')
    c.put(19,7,'*'); c.put(27,3,'*'); c.put(21,11,'*'); c.put(18,3,'**'); c.put(28,6,'*')
    # Tobin's cottage
    c.put(27,11,'?rrr'); c.put(28,12,'#T#'); c.put(29,13,'Q')
    c.put(23,8,'O'); c.put(26,4,'R'); c.put(19,10,'C'); c.put(20,9,'D'); c.put(18,12,'9')
    # the night on the green
    c.put(21,10,'N'); c.put(23,9,'8'); c.put(24,7,'5'); c.put(23,7,'6'); c.put(26,7,'6')
    # bottom left: three houses, graveyard
    c.house(2,17,4,3,1,'P'); c.house(7,17,4,3,1,'F'); c.house(12,16,4,4,1,'E')
    c.put(6,19,'y'); c.put(11,19,'y'); c.put(16,19,'l')
    c.frame(3,23,9,5,'f'); c.g[23][6]='.'
    c.rect(4,24,7,3,'.')
    c.put(4,24,'.g.g.g.'); c.put(4,26,'g.g.gUg')
    c.put(13,24,'tt'); c.put(14,25,'t'); c.put(13,26,'*')
    # the mill and the garden
    c.house(25,15,5,4,2,'M'); c.put(30,15,'Z'); c.rect(30,16,1,5,'.')
    c.frame(17,15,7,5,'f'); c.rect(18,16,5,3,'"'); c.put(18,16,'*"*'); c.put(20,19,'G'); c.put(20,20,':')
    c.put(21,17,'*')
    c.put(24,20,'B')
    # the copse
    c.rect(17,23,14,5,'t'); c.rect(22,25,5,2,','); c.put(24,22,':'); c.put(24,23,','); c.put(24,24,'Y'); c.put(26,26,'o')
    c.put(23,25,'*')
    # the road out
    c.put(32,21,'X'); c.put(33,21,':'); c.put(29,21,'A'); c.put(27,21,'K')
    
    ents=[
     ('A','mark'),('K','mark on :'),('N','mark'),
     ('H','warp hlm_home B on +'),('S','warp hlm_store B on +'),('M','warp hlm_mill B on +'),
     ('P','warp hlm_pell B on +'),('F','warp hlm_fenner B on +'),('E','warp hlm_moot B on +'),
     ('1','trigger hlm_lamp1'),('2','trigger hlm_lamp2'),('3','trigger hlm_lamp3'),
     ('W','trigger hlm_well'),('G','trigger hlm_garden'),('Y','trigger hlm_copse on ,'),
     ('X','trigger hlm_leave on :'),('T','trigger hlm_tobin_door on +'),
     ('O','npc hlm_osric if !osric_taken and !hlm_night and q.mq00 < 80'),
     ('8','npc hlm_osric_night if hlm_night'),
     ('5','npc hlm_dele if hlm_night'),('6','npc hlm_acolyte if hlm_night'),
     ('R','npc hlm_reeve if !hlm_night'),('C','npc hlm_pip if !hlm_night'),
     ('J','npc hlm_ames if !hlm_night'),('I','npc hlm_fenner_field if !hlm_night'),
     ('B','npc hlm_miller if !hlm_night'),
     ('Q','npc hlm_button if !hlm_button_home'),('D','npc hlm_button_pip if hlm_button_home == 2'),('9','npc hlm_hen if !hlm_night'),
     ('U','rub hlm_rub_grave'),('Z','chest tincture 2'),
    ]
    rows=c.rows()
    rows[22]=rows[22][:28]+'4'+rows[22][29:]
    ents.append(('4','sign "The Mill Road. Brindleford, a day east. Highcalder, three beyond. Mind the boar."'))
    props=[('name','Hollowmere'),('theme','village'),('kind','town'),('world','hollowmere'),('encounters','-'),('level','1')]
    return block('map','hlm_village',props,rows,ents), c
if __name__=='__main__':
    b,c=build(); print(b)
    print('oak',c.find('t') and [(24,5),(25,5),(24,6),(25,6)])
