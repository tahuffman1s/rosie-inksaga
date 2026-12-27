from lib import *
import hlm,brf,hcl,ints,wild
hb,hc=hlm.build(); bb,bc=brf.build()
write('cal_hlm.map',[hb],'# Hollowmere. Generated from the writer\'s layout script; edit with care (rows must stay 34 wide).\n')
write('cal_brf.map',[bb],'# Brindleford.\n')
bl=[]
for f,id in ((hcl.city,'hcl_city'),(hcl.hill,'hcl_hill'),(hcl.wards,'hcl_wards')):
    rows,ents,props=f(); bl.append(block('map',id,props,rows,ents))
write('cal_hcl.map',bl,'# Highcalder before the fall: the city, King\'s Hill, the Low Wards.\n')
write('cal_int.map',ints.build(),'# Interiors of Hollowmere, Brindleford, Highcalder and the abbey.\n')
write('cal_wild.map',[wild.abbey(),wild.gate(),wild.DUNGEONS],'# The abbey, Greywatch gate, and the dungeons of Caldermark.\n')
print('written')
