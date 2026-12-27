from lib import *
def room(w,h,door,things,floor='.'):
    c=C(w,h,floor); c.frame(0,0,w,h,'#'); c.g[h-1][door]='B'
    for t in things:
        x,y,ch=t; c.put(x,y,ch)
    return c.rows()
def back(town,sym): return ('B',f'warp {town} {sym} on +')
def build():
    out=[]
    def I(id,name,theme,rows,ents,extra=()): out.append(interior(id,name,theme,rows,ents,extra))
    # ---------------- Hollowmere
    I('hlm_home',"The Lamplighter's House",'house',
      room(11,8,5,[(1,1,'b'),(3,1,'k'),(5,1,'h'),(7,1,'k'),(9,1,'b'),(2,2,'A'),(4,4,'Xmq'),(5,5,'O'),(1,6,'u'),(9,6,'p'),(9,4,'C'),(3,2,'K')]),
      [back('hlm_village','H'),('A','mark'),('O','npc hlm_osric if q.mq00 == 80'),('X','trigger hlm_chair on q'),
       ('C','chest tincture 2 if osric_taken'),('K','trigger hlm_cupboard_look')])
    I('hlm_store',"Marta's Store",'house',
      room(11,7,5,[(1,1,'kkjjk.xu'),(1,3,'ccc1cc'),(9,1,'u'),(9,5,'p'),(8,3,'2'),(1,5,'x'),(4,5,'3')]),
      [back('hlm_village','S'),('1','npc hlm_marta'),('2','npc hlm_cat'),('3','npc hlm_button_store if hlm_button_home == 1')])
    I('hlm_mill',"Hollowmere Mill",'house',
      room(11,8,5,[(1,1,'nn.xx.uu'),(9,1,'C'),(2,4,'1'),(7,5,'2'),(1,6,'x'),(9,6,'u'),(4,3,'m')]),
      [back('hlm_village','M'),('C','warp hlm_cellar_1 < on >'),('1','npc hlm_garrick'),('2','npc hlm_miller_man')])
    I('hlm_pell',"Widow Pell's Cottage",'house',
      room(9,7,4,[(1,1,'b.h..k'),(7,1,'p'),(3,3,'1'),(5,4,'mq'),(1,5,'2'),(7,5,'j')]),
      [back('hlm_village','P'),('1','npc hlm_pell'),('2','npc hlm_cat_pell')])
    I('hlm_fenner',"The Fenners' House",'house',
      room(9,7,4,[(1,1,'bb.h.k'),(7,1,'u'),(2,3,'1'),(5,4,'qm'),(6,3,'2'),(7,5,'x')]),
      [back('hlm_village','F'),('1','npc hlm_jess'),('2','npc hlm_wynn')])
    I('hlm_moot',"The Moot House",'hall',
      room(11,8,5,[(1,1,'kk.....kk'),(4,3,'mmm'),(5,2,'1'),(3,3,'q'),(7,3,'q'),(1,6,'l'),(9,6,'l'),(9,3,'R'),(2,5,'2')]),
      [back('hlm_village','E'),('1','npc hlm_clerk'),('R','rub hlm_rub_roll'),('2','npc hlm_gaffer')])
    # ---------------- Brindleford
    I('brf_inn',"The Speckled Hen",'house',
      room(15,10,7,[(1,1,'uu.kk.h.kk..>'),(1,3,'cccc1'),(2,2,'5'),(8,4,'mq'),(8,5,'2'),(10,4,'3'),(9,6,'3'),(3,6,'qmq'),(3,7,'4'),(12,7,'6'),(13,8,'p'),(1,8,'x'),(11,2,'7'),(13,1,'C')]),
      [back('brf_town','I'),('1','npc brf_hobb'),('5','npc brf_cook'),('2','npc brf_corwin if !corwin_joined'),
       ('3','npc brf_bully if !corwin_joined'),('4','npc brf_drinker'),('6','npc brf_bard'),('7','npc brf_maid'),
       ('C','warp brf_inn_up A on >')])
    I('brf_inn_up',"The Speckled Hen: Rooms",'house',
      room(13,7,6,[(1,1,'b.b.k.b.b.<'),(11,1,'A'),(2,4,'1'),(9,4,'Z'),(1,5,'x'),(5,3,'_'),(6,3,'_')]),
      [('B','warp brf_inn C on +'),('A','warp brf_inn C on <'),('1','npc brf_lodger'),('Z','chest travel_bread 3')])
    I('brf_store',"Tanner's Sundries",'house',
      room(11,7,5,[(1,1,'kjjk.xxuu'),(1,3,'cc1ccc'),(8,4,'2'),(9,5,'p'),(1,5,'u')]),
      [back('brf_town','T'),('1','npc brf_nell'),('2','npc brf_shopper')])
    I('brf_smithy',"Brand's Forge",'forge',
      room(11,7,5,[(1,1,'h.n.n..ku'),(3,3,'1'),(1,5,'xx'),(7,3,'cc'),(8,4,'2'),(9,5,'u')]),
      [back('brf_town','W'),('1','npc brf_smith'),('2','npc brf_prentice')])
    I('brf_tollhouse',"The Toll House",'house',
      room(9,7,4,[(1,1,'kk.m.kk'),(4,2,'1'),(1,5,'x'),(7,5,'Z'),(6,3,'q')]),
      [back('brf_town','H'),('1','npc brf_pinch'),('Z','chest gold 40')])
    I('brf_chapel',"Chapel of the First Hand",'abbey',
      room(9,9,4,[(4,1,'a'),(2,1,'l'),(6,1,'l'),(4,3,'1'),(2,5,'qq'),(5,5,'qq'),(2,6,'qq'),(5,6,'qq'),(7,3,'R'),(1,7,'2')]),
      [back('brf_town','C'),('1','npc brf_verity'),('R','rub brf_rub_chapel'),('2','npc brf_mourner')])
    I('brf_marren',"Widow Marren's",'house',
      room(9,7,4,[(1,1,'b.h.kk'),(7,1,'p'),(3,3,'1'),(5,4,'mq'),(7,5,'j'),(1,5,'u')]),
      [back('brf_town','D'),('1','npc brf_marren')])
    I('brf_pawn',"Quill & Pledge",'house',
      room(9,7,4,[(1,1,'kjkjkjk'),(1,3,'ccc1c'),(7,5,'x'),(1,5,'u'),(7,3,'p')]),
      [back('brf_town','E'),('1','npc brf_silas')])
    # ---------------- Highcalder: the Athenaeum
    I('hcl_ath_lobby',"The Athenaeum: Porter's Hall",'library',
      room(13,9,6,[(6,0,'C'),(1,1,'kk.|'),(8,1,'|.kk'),(3,4,'|'),(9,4,'|'),(4,2,'cc'),(6,3,'1'),(5,2,'?'),(2,6,'2'),(10,6,'3'),(1,7,'l'),(11,7,'l'),(6,5,'_'),(6,6,'_'),(6,7,'_'),(6,4,'_'),(6,2,'_'),(6,1,'_')]),
      [back('hcl_city','N'),('C','warp hcl_ath_stacks B on +'),('1','npc hcl_saffi on _ if !saffi_joined'),('1','npc hcl_porter on _ if saffi_joined'),
       ('2','npc hcl_ath_fresher'),('3','npc hcl_ath_copyist')],[('enter','hcl_ath_enter')])
    I('hcl_ath_stacks',"The Athenaeum: The Stacks",'library',
      ['#######C#########',
       '#kkkk..._...kkkk#',
       '#......._.......#',
       '#kkk.kkk_kkk.kkk#',
       '#..1...._...2...#',
       '#kkk.kkk_kkk.kkk#',
       '#......._......R#',
       '#kkk.kkk_kkk.kkk#',
       '#.3....._....4..#',
       '#kkk.kk._.kk.kkk#',
       '#Z..cc.._..m5..V#',
       '#..6...._.......#',
       '########B########'],
      [('B','warp hcl_ath_lobby C on +'),('C','warp hcl_ath_study B on +'),('1','npc hcl_librarian'),('2','npc hcl_ath_reader'),
       ('3','npc hcl_ath_sleeper'),('4','npc hcl_ath_dvarrin'),('5','npc hcl_ath_lector'),('6','npc hcl_ath_cat'),
       ('R','rub hcl_rub_stacks'),('Z','chest ink_flask'),('V','trigger hcl_vault_door')])
    I('hcl_ath_study',"The Archmagister's Study",'library',
      room(11,9,5,[(1,1,'kkkk.kkkk'),(4,3,'mmm'),(5,2,'1'),(1,4,'l'),(9,4,'l'),(5,5,'A'),(2,6,'q'),(8,6,'q'),(1,7,'j'),(9,7,'Z'),(8,3,'2')]),
      [('B','warp hcl_ath_stacks C on +'),('A','mark'),('1','npc hcl_hesper if !hesper_erased'),('Z','chest seed_ink'),('2','npc hcl_owl')])
    # ---------------- Highcalder: trade
    I('hcl_inn',"The Inkwell Arms",'house',
      room(15,10,7,[(1,1,'uu.kk.h.kk.uu'),(1,3,'cccc1'),(2,2,'2'),(8,4,'mq'),(8,5,'3'),(11,4,'qmq'),(12,5,'4'),(3,6,'qmq'),(4,7,'5'),(12,8,'6'),(1,8,'x'),(13,8,'p'),(7,7,'7')]),
      [back('hcl_city','I'),('1','npc hcl_orla'),('2','npc hcl_potboy'),('3','npc hcl_inn_dvarrin'),('4','npc hcl_inn_caravan'),
       ('5','npc hcl_inn_gossip'),('6','npc hcl_inn_minstrel'),('7','npc hcl_inn_sailor')])
    I('hcl_armoury',"Hale & Daughters, Armourers",'forge',
      room(11,7,5,[(1,1,'h.n.kk.xx'),(1,3,'ccc1cc'),(8,4,'2'),(9,5,'u'),(1,5,'x')]),
      [back('hcl_city','W'),('1','npc hcl_armourer'),('2','npc hcl_armour_girl')])
    I('hcl_apoth',"Sorrel's Remedies",'house',
      room(11,7,5,[(1,1,'jjjkjjj.p'),(1,3,'cc1ccc'),(8,4,'2'),(9,5,'j'),(1,5,'p')]),
      [back('hcl_city','P'),('1','npc hcl_sorrel'),('2','npc hcl_cougher')])
    I('hcl_general',"Marlow's Provisions",'house',
      room(11,7,5,[(1,1,'kxxkuu.jj'),(1,3,'ccc1cc'),(8,4,'2'),(9,5,'x'),(1,5,'u')]),
      [back('hcl_city','S'),('1','npc hcl_marlow'),('2','npc hcl_cook_shopper')])
    I('hcl_chandler',"Wicke & Wax, Chandlers",'house',
      room(11,7,5,[(1,1,'l.l.kk.pp'),(1,3,'cc1cc'),(7,2,'2'),(9,5,'l'),(1,5,'x'),(8,4,'m')]),
      [back('hcl_city','C'),('1','npc hcl_wicke'),('2','npc hcl_tam')])
    I('hcl_lampers',"The Lamplighters' Hall",'hall',
      room(11,8,5,[(1,1,'l.kk.kk.l'),(4,3,'mmm'),(5,2,'1'),(2,5,'2'),(8,5,'3'),(1,6,'u'),(9,6,'x'),(8,3,'R')]),
      [back('hcl_city','O'),('1','npc hcl_holt'),('2','npc hcl_lamper_a'),('3','npc hcl_lamper_b'),('R','trigger hcl_ledger')])
    I('hcl_carto',"Vellacott, Maps & Charts",'library',
      room(11,7,5,[(1,1,'kk.mm.kkk'),(4,2,'1'),(1,3,'m'),(9,3,'m'),(8,4,'2'),(1,5,'x'),(9,5,'Z')]),
      [back('hcl_city','H'),('1','npc hcl_vellacott'),('2','npc hcl_carto_boy'),('Z','chest camp_kit')])
    # ---------------- Highcalder: the hill
    I('hcl_keep_hall',"Calder Keep: The Long Hall",'keep',
      ['#######C#######',
       '#i.|...2..|..i#',
       '#......_......#',
       '#l.|.1._..|..l#',
       '#......_......#',
       '#..|..._..|.5.#',
       '#.3...._......#',
       '#l.|..._..|..l#',
       '#......_....4.#',
       '#Z....._.....R#',
       '#######B#######'],
      [('B','warp hcl_hill K on +'),('C','warp hcl_keep_throne B on +'),('1','npc hcl_chamberlain'),('2','npc hcl_hall_guard on _ if q.mq01 < 60'),
       ('3','npc hcl_pryce_clerk if !pryce_exposed'),('4','npc hcl_courtier'),('5','npc hcl_pryce_hall if q.mq01 == 80 and !pryce_exposed'),
       ('Z','chest salve 2'),('R','rub hcl_rub_hall')])
    I('hcl_keep_throne',"Calder Keep: The Candle Court",'keep',
      ['#######k#######',
       '#i...l.1.l...i#',
       '#.....___.....#',
       '#.|..2_T_3..|.#',
       '#.....___.....#',
       '#.|..._A_...|.#',
       '#.4..._:_...4.#',
       '#.|..._:_...|.#',
       '#....._:_.....#',
       '#######B#######'],
      [('B','warp hcl_keep_hall C on +'),('A','mark on _'),('1','npc hcl_aldric if !aldric_dead'),('2','npc hcl_rosalind on . if !aldric_dead'),
       ('3','npc hcl_pryce on . if !pryce_exposed and q.mq01 != 80'),('4','npc hcl_throne_knight'),('T','trigger hcl_throne_step on _')])
    I('hcl_temple',"Temple of the First Hand",'abbey',
      room(13,10,6,[(6,1,'a'),(4,1,'l'),(8,1,'l'),(1,1,'i'),(11,1,'i'),(6,3,'1'),(3,5,'qq'),(8,5,'qq'),(3,6,'qq'),(8,6,'qq'),(3,7,'qq'),(8,7,'qq'),(1,8,'2'),(11,5,'3'),(11,8,'R')]),
      [back('hcl_hill','P'),('1','npc hcl_ansel'),('2','npc hcl_temple_widow'),('3','npc hcl_temple_novice'),('R','rub hcl_rub_temple')])
    I('hcl_noble',"Marsh House",'hall',
      room(11,8,5,[(1,1,'kk.h.kk.b'),(4,4,'qmq'),(5,3,'1'),(8,5,'2'),(1,6,'p'),(9,6,'j'),(1,3,'i')]),
      [back('hcl_hill','N'),('1','npc hcl_ottoline'),('2','npc hcl_butler')])
    I('hcl_pryce_house',"The Chancellor's House",'hall',
      room(11,8,5,[(1,1,'kk.h.kk.b'),(4,3,'mm'),(7,4,'1'),(1,6,'Z'),(9,6,'R'),(2,4,'q'),(9,3,'x'),(1,3,'T')]),
      [back('hcl_hill','H'),('1','npc hcl_pryce_maid'),('Z','chest gemstone 2'),('R','rub hcl_rub_pryce'),('T','trigger hcl_pryce_desk')])
    # ---------------- Highcalder: the Low Wards
    I('hcl_low_tamsin',"The Tamsins' Room",'house',
      room(9,7,4,[(1,1,'bb.h..u'),(3,3,'1'),(5,4,'m'),(6,4,'2'),(1,5,'x'),(7,5,'p')]),
      [back('hcl_wards','C'),('1','npc hcl_tamsin_ma'),('2','npc hcl_posy')])
    I('hcl_low_kerr',"Goody Kerr's",'house',
      room(9,7,4,[(1,1,'b.h.kk.'),(7,1,'b'),(3,3,'1'),(5,4,'qmq'),(7,5,'T'),(1,5,'p')]),
      [back('hcl_wards','D'),('1','npc hcl_goody_kerr'),('T','trigger hcl_kerr_sampler')])
    I('hcl_low_wash',"The Wash-house",'house',
      room(9,7,4,[(1,1,'pp.h.pp'),(2,3,'1'),(6,3,'2'),(1,5,'u'),(7,5,'u'),(4,3,'-')]),
      [back('hcl_wards','E'),('1','npc hcl_washer_a'),('2','npc hcl_washer_b')])
    I('hcl_low_odalys',"Odalys Fane's",'house',
      room(9,7,4,[(1,1,'b.h.kkk'),(3,3,'1'),(5,4,'mq'),(7,5,'j'),(1,5,'x')]),
      [back('hcl_wards','F'),('1','npc hcl_odalys')])
    I('hcl_low_jory',"Old Jory's",'house',
      room(9,7,4,[(1,1,'b.h.k.l'),(3,3,'1'),(5,4,'mq'),(7,5,'u'),(1,5,'l')]),
      [back('hcl_wards','J'),('1','npc hcl_jory')])
    # ---------------- the abbey
    I('cal_abbey_church',"Saint Aumra's Rest: The Church",'abbey',
      room(13,11,6,[(6,1,'a'),(4,1,'l'),(8,1,'l'),(1,1,'i'),(11,1,'i'),(6,3,'1'),(3,5,'qq'),(8,5,'qq'),(3,6,'qq'),(8,6,'qq'),(3,7,'qq'),(8,7,'qq'),(2,3,'2'),(11,9,'R'),(1,9,'3'),(10,3,'n')]),
      [back('cal_abbey','C'),('1','npc cal_prior'),('2','npc cal_cantor'),('3','npc cal_penitent'),('R','rub cal_rub_church')])
    I('cal_abbey_house',"Saint Aumra's Rest: The Guest-house",'abbey',
      room(13,9,6,[(1,1,'b.b.b.h.kk.'),(11,1,'u'),(4,4,'mmm'),(4,5,'q.q'),(2,3,'1'),(9,3,'2'),(10,6,'3'),(1,7,'x'),(11,7,'p')]),
      [back('cal_abbey','H'),('1','npc cal_infirmarian'),('2','npc cal_faded_patient'),('3','npc cal_hosteller')])
    return out
if __name__=='__main__':
    o=build(); print(len(o)); print(o[0]); print(o[14])
