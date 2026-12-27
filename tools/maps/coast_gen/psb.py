from cv import *
c=Cv(51,45,'.')
# sea: east side and south-east
for y in range(45):
    edge = 41 if y<12 else (38 if y<30 else 36)
    c.rect(edge,y,51-edge,1,'~')
# north cliffs
c.rect(0,0,51,1,'t'); c.rect(34,0,17,2,'^')
c.rect(0,1,1,44,'t'); c.rect(0,44,36,1,'t')
# main roads
c.hl(0,37,8)            # west gate to the quay (High Street)
c.vl(8,0,8)             # north road out (to Highcalder)
c.rect(0,8,1,1,':')
c.vl(25,8,38)           # the Long Stair south
c.hl(4,37,22)           # Chandlers' Row
c.hl(4,35,36)           # Low Street
c.vl(4,8,36)
c.vl(37,3,30)           # the quay front
c.vl(35,30,40)
c.hl(35,37,30)
# --- NW: gate, Lodge, inn
c.house(2,2,5,2,2,'L')          # Lodge door at (4,4)
c.vl(4,5,7)
c.house(10,2,7,3,3,'I')         # inn door (13,5)
c.vl(13,6,7)
c.put(11,6,'s')                 # inn sign -> symbol later
# --- N: Harbourmoot, square
c.rect(19,1,13,4,'r'); c.put(19,5,'#v#v#|H|#v#v#')  # door H at (26,5)
c.vl(26,6,7)
c.rect(22,6,9,2,':'); c.put(23,6,'l'); c.put(29,6,'l')
c.put(21,7,'i')
# --- NE: chapel of Nix on the headland, customs
c.house(33,2,5,2,2,'N')          # door (35,4)
c.vl(35,5,7)
c.put(39,2,'^^'); c.put(39,3,'^')
# --- W: market row south of High Street
c.house(6,10,6,3,2,'S')          # general (8,13)
c.house(13,10,5,3,2,'W')         # armoury (15,13)
c.house(19,10,5,3,2,'C')         # cartographer/chandler (21,13)
c.hl(6,24,14)
c.vl(8,14,14)
c.rect(9,16,12,4,'_')            # market square
c.put(14,17,'w'); c.put(10,16,'x'); c.put(11,16,'u'); c.put(18,16,'x'); c.put(19,19,'u'); c.put(10,19,'m'); c.put(17,19,'m')
c.vl(15,14,22)
c.put(2,12,'ty'); c.put(2,16,'t'); c.put(2,19,'y*'); c.put(22,17,'l'); c.put(6,17,'l')
# houses east of stair
c.house(27,10,4,3,1,'1')
c.house(27,16,5,3,2,'2')         # (29,19)
c.hl(25,29,14); c.hl(25,29,20); c.vl(28,14,14)
c.house(33,11,4,2,2,'O')
c.hl(33,37,14)
c.put(33,17,'xx'); c.put(33,18,'ux'); c.put(31,16,'l')
# --- the quay: piers and ships
for py in (5,11,17,25):
    c.hl(38,46,py,'=')
# ships moored (hulls of crates/boards drawn as wall+bridge)
def ship(x,y):
    c.put(x+1,y-3,'#####'); c.put(x,y-2,'#==|==#'); c.put(x+1,y-1,'#####')
ship(41,5); ship(42,17); ship(41,25)
c.put(38,9,'u'); c.put(38,21,'x'); c.put(36,26,'l'); c.put(36,12,'l')
# --- SW: lower town
c.house(6,24,5,3,2,'3')          # (8,27)
c.house(13,24,6,3,2,'F')         # fishmarket hall (16,27)
c.hl(6,24,28)
c.vl(8,28,28)
c.house(6,30,5,3,2,'4')          # (8,33)
c.hl(4,10,34)
c.house(12,31,4,2,1,'M')         # marginals (13,33)
c.hl(11,25,34)
c.put(18,31,'w'); c.put(20,30,'t'); c.put(21,32,'y'); c.put(2,25,'t'); c.put(2,30,'ty'); c.put(22,26,'l')
c.rect(18,30,1,1,'.')
# --- S: the Blotted Flag
c.rect(27,24,8,4,'r'); c.put(27,28,'#v#+v#v#'.replace('+','T'))   # door (30,29)
c.vl(30,29,35); c.hl(25,35,31)
c.put(28,30,'l'); c.put(32,30,'s')
# duel pier
c.hl(36,44,33,'='); c.rect(41,32,4,3,'=')
# --- SE: the Drowned Quarter
c.rect(26,38,25,7,'-')
c.rect(36,36,15,9,'~')
c.rect(30,40,21,5,'~')
c.put(27,39,'rr'); c.put(27,40,'#v'); c.put(31,38,'rrr'); c.put(31,39,'#d#')
c.put(26,41,'z-z'); c.put(33,41,'|'); c.put(29,42,'|')
c.vl(25,37,40); c.hl(25,32,40,'='); c.vl(32,40,40,'=')
c.put(32,39,'D')
c.rect(0,37,24,7,'.'); c.rect(0,37,1,7,'t')
c.house(9,38,4,2,1,'5')
c.vl(7,36,43); 
c.house(13,38,5,2,2,'6')          # (15,40)
c.hl(7,15,42); c.vl(15,41,42); c.vl(10,41,42)
c.put(2,39,'t'); c.put(4,39,'y'); c.put(20,39,'tt'); c.put(20,42,'t*'); c.put(3,42,'*y')
c.rect(0,44,36,1,'t'); c.put(7,44,':')

ents={(2,9):'A',(26,6):'B',(5,7):'E',(6,9):'G',(12,17):'J',(16,18):'K',(10,21):'P',(45,11):'Q',(36,15):'R',(27,37):'U',(33,6):'V',
 (2,43):'X',(39,4):'Y',(31,29):'Z',(21,36-1):'0',(43,33):'7',(19,17):'8',(24,7):'9'}
for (x,y),ch in ents.items(): c.g[y][x]=ch
if __name__=='__main__': c.show()

