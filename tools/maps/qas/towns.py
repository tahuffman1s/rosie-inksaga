from lib import *
def tamar():
    c=C(34,30,'.')
    import random; R=random.Random(7)
    for _ in range(40):
        x,y=R.randrange(34),R.randrange(30); c.put(x,y,',')
    # palms on the rim
    for x,y in [(0,0),(1,3),(0,8),(2,13),(0,17),(1,22),(0,27),(3,29),(9,29),(14,28),(20,29),(27,29),(33,28),(33,20),(32,12),(33,5),(31,0),(24,0),(9,0),(4,0),(33,16),(12,0),(21,0)]:
        c.put(x,y,'t')
    for x,y in [(2,9),(11,8),(30,3),(32,24),(7,15),(26,14),(1,29),(18,27)]: c.put(x,y,'y')
    # pool
    c.rect(11,10,12,8,'-'); c.rect(12,11,10,6,'~'); c.put(11,10,'t'); c.put(22,10,'t'); c.put(11,17,'t'); c.put(22,17,'t')
    c.put(14,10,'*'); c.put(19,17,'*'); c.put(16,17,'='); c.put(16,16,'='); c.put(16,15,'=')
    # roads
    c.vl(16,0,8); c.hl(9,24,8); c.vl(9,8,19); c.vl(24,8,19); c.hl(9,24,19); c.hl(24,33,23); c.vl(24,19,23); c.vl(16,18,19)
    c.hl(5,9,8); c.vl(5,6,8); c.hl(24,29,8); c.vl(23,6,8) ; c.hl(23,24,8)
    # inn
    c.house(2,2,8,3,'I',3)
    c.put(1,6,'s'); c.put(11,5,'l')
    # customs desk at north road
    c.put(13,3,'rr'); c.put(13,4,'cc'); c.put(18,2,'s'); c.put(18,5,'l')
    # warden's house
    c.house(20,2,7,3,'W',3); c.put(28,5,'u'); c.put(29,5,'u'); c.put(19,6,'p')
    # shrine
    c.rect(28,9,4,2,'r'); c.put(28,9,'^'); c.put(31,9,'^'); c.put(28,11,'#T##'); c.vl(29,12,13); c.hl(24,29,13); c.put(31,12,'*'); c.put(27,12,'i')
    # store
    c.house(2,17,6,3,'S',2); c.vl(4,21,22); c.hl(4,9,22); c.vl(9,19,22); c.put(1,21,'x'); c.put(6,21,'p')
    # samira's house and the date grove
    c.house(2,24,5,2,'H',2); c.vl(4,27,28); c.hl(4,9,28); c.vl(9,22,28)
    for y in (22,24,26):
        for x in (11,13,15): c.put(x,y,'t')
    c.put(13,24,'%'); c.put(13,25,'%'); c.put(12,24,'.')
    c.put(10,27,'ffffff')
    # caravan camp
    c.rect(26,16,5,3,'r'); c.put(26,19,'##C##'); c.vl(28,20,23)
    c.put(31,20,'x'); c.put(32,21,'x'); c.put(31,22,'u'); c.put(25,21,'l'); c.put(21,22,'x')
    # old well in the SE corner
    c.put(29,27,'w'); c.vl(27,23,27); c.hl(27,28,27)
    c.put(31,26,'o'); c.put(26,28,'z'); c.put(30,28,'y')
    E=[(16,1,'A'),(14,5,'K'),(17,7,'G'),(7,7,'N'),(20,9,'P'),(10,13,'E'),(23,14,'F'),(14,25,'O'),(12,23,'M'),(29,21,'B'),(31,24,'U'),
       (22,21,'X'),(18,2,'1'),(1,6,'2'),(32,26,'3'),(2,28,'4'),(6,13,'J')]+[(x,y,'5') for x in (28,29,30) for y in (26,27,28) if (x,y)!=(29,27)]
    for x,y,ch in E: c.put(x,y,ch)
    return c
def salt():
    c=C(34,30,'_')
    import random; R=random.Random(3)
    for _ in range(50):
        x,y=R.randrange(34),R.randrange(30); c.put(x,y,'.')
    # cliff along the top right with the mine mouth
    c.rect(17,0,17,4,'^'); c.rect(22,4,10,1,'^'); c.put(26,4,'M'); c.rect(0,0,17,1,'^'); c.put(0,1,'^^^'); c.put(30,5,'^^^^'); c.put(33,6,'^'); c.put(32,4,'^^')
    c.vl(26,5,13); c.put(24,6,'x'); c.put(28,6,'n'); c.put(23,8,'o'); c.put(29,8,'o'); c.put(29,9,'o'); c.put(24,10,'u'); c.put(28,11,'l'); c.put(21,6,'s')
    # main street
    c.hl(0,33,13); c.vl(9,6,13); c.vl(9,13,24); c.hl(9,26,24); c.vl(26,13,24)
    # office and inn (NW)
    c.house(2,2,6,3,'F',2); c.house(10,2,6,3,'I',3); c.vl(4,6,7); c.hl(4,9,7); c.vl(13,6,7); c.hl(9,13,7)
    c.put(1,6,'s'); c.put(15,6,'l'); c.put(2,10,'y'); c.put(14,10,'u'); c.put(15,10,'u')
    # store and glassworks (SW)
    c.house(2,16,6,3,'S',2); c.house(11,16,5,3,'G',2); c.vl(4,20,21); c.hl(4,9,21); c.vl(13,20,21); c.hl(9,13,21)
    c.put(15,20,'p'); c.put(16,20,'j'); c.put(1,20,'x'); c.put(6,20,'l')
    # miners' row (SE)
    c.house(18,16,5,2,'H',2); c.house(28,16,5,2,'J',2); c.vl(20,19,20); c.hl(20,26,20); c.vl(30,19,20); c.hl(26,30,20)
    c.put(24,18,'l'); c.put(32,19,'p')
    # evaporation pans (S)
    c.rect(12,26,10,3,'-'); c.rect(11,25,12,1,'f'); c.put(17,25,'+'); c.vl(17,24,25); c.put(17,25,'+')
    c.put(11,26,'f'); c.put(11,27,'f'); c.put(11,28,'f'); c.put(22,26,'f'); c.put(22,27,'f'); c.put(22,28,'f'); c.rect(11,29,12,1,'f')
    c.put(14,27,'o'); c.put(19,26,'o')
    # graveyard (far SE)
    c.put(28,25,'g.g.g'); c.put(28,27,'g.%.g'); c.put(27,24,'fffffff'); c.put(27,24,'f'); c.put(30,24,'+')
    c.put(2,26,'o'); c.put(4,27,'o'); c.put(3,25,'y'); c.put(6,28,'o')
    c.put(18,9,'w'); c.put(17,11,'l')
    E=[(1,13,'A'),(25,7,'B'),(27,9,'C'),(19,10,'E'),(6,9,'K'),(12,9,'N'),(5,22,'O'),(14,22,'P'),(22,21,'Q'),(16,27,'R'),(30,26,'U'),
       (21,6,'1'),(1,6,'2'),(30,28,'3'),(7,28,'4'),(31,14,'T'),(32,7,'5')]
    for x,y,ch in E: c.put(x,y,ch)
    return c
def camp():
    c=C(34,15,'.')
    import random; R=random.Random(11)
    for _ in range(40):
        x,y=R.randrange(34),R.randrange(15); c.put(x,y,R.choice(',_'))
    c.rect(0,0,34,1,'^'); c.rect(0,14,34,1,'^'); c.put(33,1,'^'); c.put(33,13,'^'); 
    for y in range(1,14):
        if y not in (6,7,8): c.put(33,y,'^'); c.put(32,y,'^')
    c.put(32,6,'|'); c.put(32,8,'|'); c.put(32,7,'X'); c.put(33,6,'^'); c.put(33,8,'^'); c.put(33,7,'^')
    c.hl(0,31,7)
    # tents
    c.rect(4,2,5,2,'r'); c.put(4,4,'##E##'); c.vl(6,5,7)
    c.rect(13,2,4,2,'r'); c.put(13,4,'#R##'); c.vl(14,5,7)
    c.rect(20,10,5,2,'r'); c.put(20,9,'rrrrr'); c.put(20,12,'##V##'); c.put(21,13,'...')
    c.put(10,10,'l'); c.put(9,10,'q'); c.put(11,10,'q'); c.put(10,11,'q'); c.put(10,9,'q')
    c.put(26,3,'i'); c.put(28,3,'i'); c.put(27,2,'o'); c.put(2,11,'y'); c.put(16,12,'o'); c.put(29,11,'x'); c.put(30,11,'u'); c.put(19,3,'y')
    c.put(30,5,'l'); c.put(30,9,'l')
    E=[(1,7,'A'),(31,6,'S'),(27,8,'G'),(12,11,'H'),(8,9,'K'),(28,11,'T'),(27,3,'1'),(3,12,'2'),(18,5,'N'),(25,13,'B')]
    for x,y,ch in E: c.put(x,y,ch)
    return c
if __name__=='__main__':
    tamar().show(); salt().show(); camp().show()
