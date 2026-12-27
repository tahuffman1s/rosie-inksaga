from lib import *
def build():
    c=C(51,45,'.')
    c.border('^')
    # avenues
    c.hl(0,50,22); c.vl(25,22,44); 
    c.hl(16,34,13); c.vl(16,13,22); c.vl(34,13,22); c.vl(25,7,13)
    # ---- palace (top centre)
    c.rect(19,1,13,5,'r'); c.put(19,1,'^'); c.put(31,1,'^'); c.put(19,2,'^'); c.put(31,2,'^')
    c.put(19,3,'^'); c.put(31,3,'^'); c.put(19,4,'^'); c.put(31,4,'^'); c.put(19,5,'^'); c.put(31,5,'^')
    c.put(19,6,'^#v#|#P#|#v#^')
    c.put(20,7,'|'); c.put(30,7,'|')
    c.put(18,8,'t*i*'); c.put(29,8,'*i*t')
    c.put(18,10,'~~~~'); c.put(29,10,'~~~~'); c.put(18,11,'~~~~'); c.put(29,11,'~~~~')
    c.put(18,9,'*t**'); c.put(29,9,'**t*')
    c.put(23,9,'l'); c.put(27,9,'l'); c.put(23,12,'l'); c.put(27,12,'l')
    c.put(17,12,'ffffff'); c.put(28,12,'ffffff')
    # ---- bureau of seals (top left)
    c.house(2,2,9,3,'B'); c.put(2,2,'^'); c.put(10,2,'^')
    c.put(5,6,'s'); c.vl(6,6,12); c.hl(6,16,12)
    c.put(2,7,'ffff'); c.put(8,7,'fff')
    c.put(1,9,'t'); c.put(3,10,'y'); c.put(1,12,'t'); c.put(9,9,'q'); c.put(10,9,'q'); c.put(11,9,'q')
    # small house top-left east
    c.house(12,3,4,2,'Q',1); 
    c.put(13,7,'l'); c.put(14,10,'t'); c.put(15,8,'*')
    c.put(2,14,'y'); c.put(8,15,'t'); 
    # ---- arena (top right)
    c.rect(37,1,11,6,'^'); c.rect(38,2,9,4,'r'); c.put(37,7,'^^#|#R#|#^^')
    c.vl(42,8,13); c.hl(34,42,13)
    c.put(40,8,'l'); c.put(44,8,'l'); c.put(36,9,'x'); c.put(36,10,'u'); c.put(46,10,'cc'); c.put(48,9,'x')
    c.put(35,3,'t'); c.put(35,6,'y'); c.put(49,4,'t'); c.put(47,12,'t'); c.put(39,11,'s')
    # ---- middle left: inn, lodge / store, arms
    c.house(2,16,7,3,'I'); c.house(10,16,5,3,'L',2)
    c.vl(5,20,22); c.vl(12,20,22)
    c.put(3,20,'s'); c.put(9,20,'l'); c.put(14,20,'s')
    c.house(2,24,6,3,'S',2); c.house(9,24,7,3,'W',3)
    c.hl(4,12,28); c.vl(8,22,30)
    c.put(1,23,'l'); c.put(15,23,'u'); c.put(14,28,'n'); c.put(1,29,'t')
    # ---- Great Library (centre)
    c.rect(18,15,15,4,'r'); 
    for x in (18,32): 
        for y in range(15,19): c.put(x,y,'^')
    c.put(18,19,'^#v#|#|Y|#|#v#^')
    # square
    c.rect(21,20,9,2,'_'); c.rect(20,23,11,5,'_'); c.put(25,25,'w'); c.put(24,25,'-'); c.put(26,25,'-'); c.put(25,24,'-'); c.put(25,26,'-')
    c.vl(25,20,21); c.vl(25,27,44)
    c.put(20,23,'l'); c.put(30,23,'l'); c.put(20,27,'l'); c.put(30,27,'l')
    c.put(22,27,'q'); c.put(28,27,'q'); c.put(18,21,'t'); c.put(32,21,'t'); c.put(19,20,'s')
    c.put(18,24,'i'); c.put(32,24,'i')
    # ---- middle right: scrivener, house / temple
    c.house(36,16,6,3,'V',2); c.house(43,16,6,3,'K',3)
    c.vl(38,20,22); c.vl(46,20,22); c.put(40,20,'s'); c.put(42,20,'l'); c.put(48,20,'p')
    c.rect(37,24,9,3,'r'); c.put(37,24,'^'); c.put(45,24,'^'); c.put(41,24,'^')
    c.put(37,27,'#v#|T|#v#'); c.vl(41,22,23,':'); c.hl(41,41,28); c.vl(41,23,23)
    c.put(41,28,':'); c.vl(41,22,22)
    c.put(36,28,'*'); c.put(46,28,'*'); c.put(47,25,'t'); c.put(35,25,'t'); c.put(48,28,'g'); c.put(49,27,'g'); c.put(48,26,'g')
    # ---- bottom left: Night Bazaar
    c.put(1,30,'^'*16); c.put(8,30,'+')
    c.rect(2,31,14,11,'_')
    c.put(2,31,'l'); c.put(15,31,'l'); c.put(15,41,'l'); c.put(8,35,'l'); c.put(2,39,'l')
    for x in (3,8,12): c.put(x,32,'rrr'); c.put(x,33,'c_c')
    c.put(3,36,'rrr'); c.put(3,37,'c_c'); c.put(7,36,'rrr'); c.put(7,37,'c_c')
    c.put(6,33,'x'); c.put(15,34,'u'); c.put(2,34,'p'); c.put(6,40,'j'); c.put(9,41,'x'); c.put(11,34,'j')
    c.hl(16,25,36)
    c.rect(11,37,4,3,'r'); c.put(11,40,'#Z##')
    c.put(1,41,'rrr'); c.put(1,42,'#M#'); c.put(4,42,'xux')
    # ---- bottom centre: houses
    c.house(18,31,5,3,'H',2); c.house(28,31,5,3,'J',2)
    c.put(20,35,':'); c.put(30,35,':'); c.hl(20,30,36); 
    c.put(18,38,'t~~~t'); c.put(18,39,'~~~~~'); c.put(18,40,'t~~~*'); c.put(23,39,'*')
    c.put(27,38,'fffff'); c.put(27,39,'f"""f'); c.put(27,40,'f"""f'); c.put(27,41,'ff+ff'); 
    c.put(24,43,'l'); c.put(26,43,'l'); c.put(23,30,'l'); c.put(27,30,'l')
    c.put(32,42,'y'); c.put(18,43,'y')
    # ---- bottom right: water garden and statue
    c.rect(36,32,12,9,'*'); c.rect(38,34,8,5,'~'); c.put(41,34,'===='[0:2]); c.rect(41,34,2,5,'=') 
    c.put(36,32,'t'); c.put(47,32,'t'); c.put(36,40,'t'); c.put(47,40,'t')
    c.hl(25,35,36); c.put(41,33,':'); c.vl(41,30,33); c.hl(41,41,39); c.vl(41,39,42); c.put(41,42,'i'); c.put(41,41,':'); c.put(41,42,'i')
    c.hl(34,41,30) ; c.vl(34,22,30)
    c.put(40,42,'*'); c.put(42,42,'*'); c.put(39,42,'l'); c.put(43,42,'l')
    c.put(35,43,'y'); c.put(49,35,'y'); c.put(49,43,'t')
    # gates
    c.put(0,22,':'); c.put(50,22,':'); c.put(25,44,':')
    c.put(0,21,'^'); c.put(0,23,'^')
    E=[(2,21,'C'),(26,7,'D'),(10,10,'E'),(46,9,'F'),(40,9,'G'),(23,26,'N'),(23,20,'O'),(28,24,'U'),(48,23,'X'),
       (4,33,'0'),(9,33,'1'),(13,33,'2'),(4,37,'3'),(8,37,'4'),(19,20,'5'),(42,43,'6'),(48,42,'7'),(29,39,'8'),(7,29,'9'),(2,22,'A')]
    for x,y,ch in E: c.put(x,y,ch)
    return c
if __name__=='__main__': build().show()
