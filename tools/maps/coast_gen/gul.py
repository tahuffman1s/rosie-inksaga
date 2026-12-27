from cv import *
c=Cv(34,30,'.')
for y in range(30):
    e=27 if y<8 else (25 if y<20 else 23)
    c.rect(e,y,34-e,1,'~')
    c.g[y][e-1]='_'
c.rect(0,0,27,1,'t'); c.rect(0,0,1,30,'t'); c.rect(0,29,23,1,'t')
c.vl(12,0,26); c.hl(0,24,13); c.hl(4,22,6); c.hl(4,20,21); c.vl(4,6,21); c.hl(12,21,26)
c.g[13][0]=':'
# north row
c.house(2,2,5,3,2,'1'); c.g[5][4]='1'
c.house(14,2,6,3,2,'I')
c.house(21,2,4,2,1,'N'); c.vl(22,5,6)
# middle
c.house(6,8,5,3,2,'S'); c.vl(8,12,12)
c.house(13,8,5,3,2,'2'); c.vl(15,12,12)
c.put(20,9,'w'); c.put(21,11,'l'); c.put(2,9,'ty'); c.put(2,11,'*')
# quay: nets and piers
c.hl(25,31,10,'='); c.hl(25,31,16,'=')
c.put(28,8,'###'); c.put(27,9,'#=|=#')
c.put(22,15,'x'); c.put(22,17,'u'); c.put(23,12,'%')
# south: houses, shipwright's shed and slip
c.house(6,15,5,3,2,'3'); c.vl(8,19,20)
c.house(13,15,5,3,2,'4'); c.vl(15,19,20)
c.house(15,22,8,2,6,'W'); c.vl(21,25,26)
c.hl(23,29,25,'='); c.put(25,23,'z#z#'); c.put(25,24,'#==z'); c.put(24,26,'=='); 
c.put(2,16,'t'); c.put(2,19,'y'); c.put(2,23,'t*'); c.put(6,24,'"""""'); c.put(6,25,'"""""'); c.put(6,26,'"""""'); c.put(5,23,'fffffff'); c.put(5,27,'fffffff'); c.put(5,24,'f');c.put(5,25,'f');c.put(5,26,'f');c.put(11,24,'f');c.put(11,26,'f')
c.put(10,12,'l')
ents={(12,2):'A',(13,7):'B',(22,13):'C',(30,10):'D',(18,14):'E',(9,20):'F',(21,20):'G',(26,25):'H',(3,14):'J',(10,5):'K',(8,25):'M',(24,7):'P',(20,27):'Q',(13,22):'R',(30,16):'T',(1,27):'X'}
for (x,y),ch in ents.items(): c.g[y][x]=ch
if __name__=='__main__': c.show()
