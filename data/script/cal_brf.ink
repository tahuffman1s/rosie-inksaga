# Quire 1, first part: Brindleford, the bridge, and Ser Corwin Hale.

[quest mq01]
name = The King's Peace
kind = main
region = Caldermark
level = 3
stage 10 = Follow the mill road east to Brindleford, the first town on the way to Highcalder.
stage 20 = The Brindle bridge is shut by order. Speak to the toll-sergeant standing on it.
stage 30 = The sergeant will open the bridge on a knight's surety. The only knight in Brindleford is Ser Corwin Hale, and he is in the Speckled Hen.
stage 40 = Ser Corwin walks with you. Cross the Brindle and follow the High Road east to Highcalder. (The Barrowdowns, north of the road, are said to be a shorter way for those who do not mind the company.)
stage 50 = Highcalder. Take Osric's letter to the Athenaeum, in the north-west of the city, into the Archmagister's own hand.
stage 60 = Archmagister Lune sends you to warn the court. Calder Keep stands on King's Hill, through the north arch of the city.
stage 70 = The Chancellor has had you sent to inspect Greywatch Keep, on the north march above Highcalder, which has stopped answering letters.
stage 80 = Greywatch is Faded, and the order that opened its gate bears Chancellor Pryce's seal. Take it to Princess Rosalind at Calder Keep.
stage 90 = You carry the Royal Writ. Hear Archmagister Lune at the Athenaeum before you go.

[quest brf_sixth]
name = The Sixth Heifer
kind = side
region = Caldermark
level = 4
stage 10 = Aggie Thorn of Netherby swears she drove six heifers to Brindleford fair. The tally says five and so does everyone else. Look in her pen, the eastern one on the fairground, and ask the drover and the auctioneer.
stage 20 = In the pen there is a white patch of ground, and in it a bell stamped THORN 6. Aggie is waiting for an answer. Decide what it is.

[quest brf_rings]
name = Two Rings
kind = side
region = Caldermark
level = 4
stage 10 = Crows have taken Widow Marren's wedding ring from her windowsill. They roost at the scarecrow in the bean-field over the bridge, south of the toll house.
stage 20 = The crows' hoard held two rings: Marren's plain one, and a garnet nobody mentioned. Marren lives in the south of the town. Silas Quill, the pawnbroker next door to her, has lately lost something from his window.
stage 30 = The garnet is Marren's too: pledged to Silas Quill nine years ago and three shillings short of redeemed. Give it to one of them, or find thirty gold to settle it.

# ------------------------------------------------------------------ arriving

[script brf_enter]
script:
  if q.mq01 == 10
    * Brindleford: a market square, a fairground lowing with the last of the spring cattle, and a stone bridge of three arches over the Brindle.
    * Across the middle of the bridge somebody has put a hurdle, a brazier, and a sergeant.
    quest mq01 20

[npc brf_sergeant]
name = Sergeant Mabel Oxley
sprite = char.guard
face = face.folk.guard.4
script:
  if corwin_joined
    if party corwin
      brf_sergeant: Ser Corwin. You're upright. I'll note it in the day-book; nobody'll believe me otherwise.
      corwin: Note that I'm standing surety for the lamplighter while you're at it, Mabel. Old law. A belted knight's word for a traveller's good conduct.
      brf_sergeant: I know the law, ser. I learnt it off you. Bridge is open to the pair of you.
    else
      brf_sergeant: Ser Corwin's surety stands, and so does the bridge. Go on over.
    if pryce_exposed
      brf_sergeant: Word came down the road. The order shutting my bridge had the Chancellor's seal on it, and the Chancellor turns out to be... what he is. I stood here six weeks turning honest folk back for that man.
      brf_sergeant: I've opened it to everyone. If the Princess wants it shut again she can come and hold the hurdle herself.
  elif q.mq01 <= 20
    brf_sergeant: Bridge is shut. By order, under seal, from Highcalder. Nobody crosses east without a writ.
    choice
      "I have to get to Highcalder."
        brf_sergeant: So does the wool, and the cheese, and four dozen drovers who'd like to go home. I've told them what I'm telling you.
      "Why is it shut?"
        brf_sergeant: Order doesn't say. Orders don't. But Greywatch has sent no rider down in two months, and I can count.
      "I've a letter for the Athenaeum."
        brf_sergeant: Is it a writ? Has it a seal bigger than my hand? Then it's a letter, and letters don't open bridges.
    brf_sergeant: Look. I don't like it either. There's one old way round. A belted knight may stand surety for a traveller: his word for your good conduct. It's in the charter. Nobody's used it in my time because knights don't stop in Brindleford.
    brf_sergeant: Bar one. Ser Corwin Hale. He'll be in the Speckled Hen, north side of the square. He's been in the Speckled Hen since about the year of the big flood.
    brf_sergeant: He was Knight-Commander once. His word's still good at this bridge, when he can pronounce it.
    quest mq01 30
  else
    brf_sergeant: The Hen. North side of the square. Bring me a knight who'll say the words and I'll move the hurdle myself.

[npc brf_tollman]
name = Dob the Tollman
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if pryce_exposed
    brf_tollman: Six weeks with no tolls. Then it all comes over at once and I've a blister from the tally-stick. There's no pleasing a tollman.
  elif corwin_joined
    brf_tollman: Tuppence a head, and I'm to waive it for knights and their sureties. That's you. Don't tell the drovers.
  else
    brf_tollman: Tuppence a head when it's open, which it isn't. I'm being paid to collect nothing. I've never been so good at my work.

[npc brf_pinch]
name = Clerk Pinch
sprite = char.scholar
face = face.folk.scholar.1
script:
  if pryce_exposed
    brf_pinch: I have the closing order here. I've read it forty times. It says "by the King's command" and the King never saw it. A seal is only wax, you know. People forget that. I'd forgotten it.
  else
    brf_pinch: The order came under the Chancellor's own seal. No reason given. I wrote back to ask the reason, as is proper, and my letter came back unopened with a note: "Reasons are not the business of clerks."
    brf_pinch: I have been a clerk thirty years. Reasons are the whole of my business.

# ------------------------------------------------------------------ the Speckled Hen

[npc brf_hobb]
name = Hobb Tanner
sprite = char.innkeeper
face = face.folk.innkeeper.3
script:
  brf_hobb: The Speckled Hen. Mind the step. Everyone minds the step; it's had more attention than my wife.
  choice
    "A bed for the night."
      if brf_slate_paid
        brf_hobb: For you, nothing. You cleared a slate I'd written off as scenery.
        inn 0
      else
        inn 10
    "What's the news?"
      if aldric_dead
        brf_hobb: The King's candle is out. They rang it from Highcalder and you could hear it here, if the wind sat right. I closed the bar for an hour. First time since my father died.
      elif pryce_exposed
        brf_hobb: Bridge is open, Chancellor's a villain, and the price of barley's the same as ever. Two out of three isn't bad for news.
      elif corwin_joined
        brf_hobb: The news is that Ser Corwin has left my inn on his own feet. I've had the stool bronzed. No, I haven't. But I thought about it.
      else
        brf_hobb: Bridge is shut. Sergeant wants a writ. The drovers want blood. I want a holiday. And there's two gentlemen from the toll-farm in my corner who want Ser Corwin's sword, and I'd like them out before they get it.
    "About Ser Corwin's slate..." if corwin_joined and !brf_slate_paid
      brf_hobb: Forty gold, give or take what he's had since I last totted it. I never pressed him. He mended my roof in the wet of '94 and wouldn't be paid, so I paid him in ale, and the ale got ahead of the roof.
      choice
        "Here's forty. Call it square." if gold >= 40
          gold -40
          set brf_slate_paid
          brf_hobb: Well, I'm... square it is. Bed's yours whenever you pass, and don't offer me money for it or I'll be offended.
          if party corwin
            corwin: You'd no call to do that, lamplighter.
            corwin: ...I'll mend something of yours sometime. I'm told I'm good at fences.
          rep crown 1
        "Let it stand a while."
          brf_hobb: It's stood nine years. It knows how.
    "Nothing."

[npc brf_cook]
name = Bess Tanner
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if corwin_joined
    brf_cook: He's gone, then. I used to send his supper out whether he ordered or no. Somebody see he eats. Knights forget; it's all the armour, they can't feel their stomachs.
  else
    brf_cook: Mutton pie or pease pudding, and before you ask, the pie is yesterday's and the pudding is eternal.

[npc brf_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
script:
  run brf_corwin_scene

[npc brf_bully]
name = Toll Bully
sprite = char.thief
face = face.folk.thief.2
script:
  run brf_corwin_scene

[script brf_corwin_scene]
script:
  * In the corner by the hearth a big grey man in a rusted mail shirt is asleep with his chin on his chest. Two men in bad hats are standing over him. One of them has a hand on the sword propped against the wall.
  "First bully": Forty gold on the Hen's slate, and Master Quill sold us the paper. We've been patient, Ser Rusty.
  "Second bully": Patient as saints. So we'll take the sword and call it thirty, and you can owe us the ten.
  * The grey man opens one eye. It is a very clear eye for the rest of him.
  brf_corwin: That sword has a notch in it for every time I was wrong. You'd be carrying a lot of my mistakes about, lads. They're heavy.
  "First bully": He's off again.
  choice
    "Take your hand off the man's sword."
      "Second bully": And who's this? A lamplighter! Go and light something, lampy.
      brf_corwin: Now that was rude. I was going to let you have the sword. Help me up, lamplighter. No, the other arm, that one's the bad one. ...They're both the bad one. Help me up anyway.
      "First bully": Sit down, old man.
      brf_corwin: I've had worse. I've had worse this week.
      join corwin
      battle toll_bully toll_bully nolose
      if won
        * The second bully leaves by the door. The first leaves by the window, which Hobb will add to the slate.
        set brf_how 1
        xp 60
      else
        * It goes badly, until Hobb Tanner comes over the bar with a skillet in each hand and an expression he usually keeps for the excise.
        brf_hobb: Out. Both of you. I'll not have paper-buyers in my house. OUT.
        * They go. They take their hats. They do not take the sword.
        set brf_how 3
        heal
      brf_corwin: Hm. Slower than I was. They used to go out of the window on the first swing.
    "I'll pay it. Forty, was it?" if gold >= 40
      gold -40
      "First bully": ...Well. That's regular. That's all in order, then. Here's his paper.
      * They count it twice, look disappointed, and go.
      set brf_how 2
      set brf_slate_paid
      brf_corwin: You shouldn't have done that.
      brf_corwin: I don't mean "you're too kind". I mean you shouldn't. I'm a bad investment, lamplighter. Ask anyone. Ask the village of Harrow's Ford, if you can find it.
      join corwin
    "None of my business."
      * You leave them to it. The grey man closes his eye again. The hand stays on the sword.
      end
  * He looks at you properly for the first time: the coat, the knife, the dented lantern. He looks longest at your face, the way people look at a bruise.
  brf_corwin: You've seen something. Don't tell me what; let me guess. I was good at this once.
  brf_corwin: Somebody's gone. And nobody round you will say so.
  choice
    "A man called Osric Vane. He raised me."
      brf_corwin: Don't know the name. Which means nothing. That's rather the point of them, isn't it.
    "How do you know that?"
      brf_corwin: Because you've the look of the one sober man at a wedding.
    "Men in white masks. With nothing on them."
      brf_corwin: Ah. So you saw them close.
  brf_corwin: Nine years ago I had the command at Greywatch. We met a column on the north road. Grey robes, blank faces. Forty of them. They didn't fight us. They walked through a village called Harrow's Ford, and when they'd walked through it there wasn't one.
  brf_corwin: My orders said: fall back, do not engage, do not record. I fell back. I'm a knight; I can follow an order off a cliff. Then I rode home and found I was the only man in the column who remembered there'd been a village to abandon.
  brf_corwin: So I handed in my spurs and came here to forget it properly, with drink, the honest way. Hasn't worked. Nine years. You'd think I'd have the knack by now.
  choice
    "I need a knight's surety to cross the bridge."
      brf_corwin: Do you. And where's a lamplighter going in such a hurry?
    "I have a letter for the Archmagister, in Highcalder."
      brf_corwin: Hesper Lune. Clever woman. Looks at you as if you were a book she'd already read.
    "Come with me. You're no use to anyone here."
      brf_corwin: That's the truest thing anyone's said in this inn since Hobb admitted about the pie.
  brf_corwin: Highcalder's three days by the High Road. The road's not what it was. And if the masks are walking in the Vale now, then somebody at court either doesn't know, or does.
  brf_corwin: I'll stand your surety. And I'll walk you there, to see the bridge keeps its word. A knight is a man who keeps a promise after it stops being convenient. I was one, for a while.
  brf_corwin: Don't thank me. I want to see who signs the orders these days.
  * Ser Corwin Hale picks up the notched sword, looks at it without affection, and buckles it on.
  set corwin_joined
  give brf_bridge_token
  rep crown 2
  if q.mq01 < 40
    quest mq01 40
  * (Corwin joins the company. He stands in front, and is hard to move. At an inn or a camp-fire you may choose who walks and who waits.)

[npc brf_drinker]
name = Jem Ruddock
sprite = char.farmer
face = face.folk.farmer.2
script:
  if corwin_joined
    brf_drinker: Quiet in here without him. He never said much, but he said it at the right moments. Like a good clock.
  else
    brf_drinker: See the big fellow by the fire? Knight-Commander of all Caldermark, once. Now he mends my fences for beer. Good fences, mind. You'd not get a cow through one with a ram.

[npc brf_bard]
name = Lissom the Piper
sprite = char.bard
face = face.folk.bard.2
script:
  brf_bard: I've a ballad called "The Nine Bells of Harrow's Ford". Fine tune. Came to me whole, one night on the north road, words and all.
  brf_bard: Only there's no such place as Harrow's Ford. I've asked. So I sing it as a fancy, and people cry at the fourth verse and couldn't tell you why.
  if party corwin
    corwin: Sing it somewhere else, piper.
    corwin: ...No. Sing it. Sing it everywhere. Somebody ought to.

[npc brf_maid]
name = Tilly
sprite = char.villager_f
face = face.folk.villager_f.0
move = wander
script:
  if corwin_joined
    brf_maid: I swept under Ser Corwin's stool this morning. First time in nine years. Found three shillings and a spur.
  else
    brf_maid: Don't sit by the window, it's got a draught and a drover. The drover's worse.

[npc brf_lodger]
name = Master Ambry
sprite = char.merchant
face = face.folk.merchant.1
script:
  if pryce_exposed
    brf_lodger: Bridge open at last. My wool will reach Port Sable by midsummer, smelling only slightly of six weeks in a Brindleford barn.
  else
    brf_lodger: Wool-factor. Forty bales in Hobb's barn and a buyer in Port Sable who thinks I've absconded. Do you know what they do to factors who abscond, in Port Sable? Nor do I. Nobody's come back to say.

# ------------------------------------------------------------------ the square

[npc brf_nell]
name = Nell Tanner
sprite = char.merchant
face = face.folk.merchant.5
script:
  brf_nell: Tanner's Sundries. My brother keeps the inn and I keep everything else. If we haven't got it you didn't need it.
  if q.mq01 <= 40 and !brf_nell_tip
    brf_nell: Going by the High Road? Take salve, not just tinctures. And don't sleep in the open by the Barrowdowns. Things come up out of those mounds at night that have been reading too long.
    set brf_nell_tip
  shop brf_general

[npc brf_shopper]
name = Goodwife Harrow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  brf_shopper: Harrow's my married name. My husband's people came from the north, from... he never did say where. He'd start to, and stop, and look as if he'd walked into a room and forgotten why.

[npc brf_smith]
name = Aldith Brand
sprite = char.smith
face = face.folk.smith.5
script:
  brf_smith: Swords, knives, mail. All my own work, bar the rust on Ser Corwin's, which is his.
  if party corwin
    corwin: It's seasoned.
    brf_smith: It's a disgrace, ser, and I'll scour it for nothing the day you ask.
  shop brf_arms

[npc brf_prentice]
name = Col
sprite = char.child_m
face = face.folk.child_m.0
script:
  brf_prentice: I'm on the bellows. Mistress says in seven years I can hit something.

[npc brf_cheesewife]
name = Mother Curd
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if pryce_exposed
    brf_cheesewife: Six weeks of cheese went over that bridge in one morning. Highcalder won't know what's hit it.
  else
    brf_cheesewife: Brindle Blue. It should have gone to Highcalder a month back. It's getting opinions. Sixpence, and I'd eat it soon, before it eats you.
    choice
      "I'll take some." if gold >= 6
        gold -6
        give travel_bread
        brf_cheesewife: Wrapped it in a heel of bread to keep it quiet.
      "I value my life."
        brf_cheesewife: Sensible. Dull, but sensible.

[npc brf_pedlar]
name = Jack Farthing
sprite = char.merchant
face = face.folk.merchant.2
script:
  brf_pedlar: Lozenges for the throat, tea for the nerves, a coin that's lucky and I can prove it: I've had it eleven years and I'm not dead.
  shop brf_pedlar

[npc brf_crier]
name = The Crier
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if aldric_dead
    brf_crier: Oyez. The King is dead. I'm to cry "long live the Queen" and nobody's told me where she is. Oyez anyway.
  elif pryce_exposed
    brf_crier: Oyez! By command of Her Highness the Princess Rosalind, the Brindle bridge stands open, the late Chancellor's orders are void, and any person seeing a man in a white mask is to run first and report after! Oyez!
  else
    brf_crier: Oyez! The bridge remains shut by order! The fair is extended three days by necessity! Lost: one heifer, or possibly not! God save King Aldric, whose candle burns yet!
    brf_crier: ...A thumb high, they say. I'm not to cry that part.

[npc brf_tout]
name = Hal Greenwood
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  brf_tout: Wayfarers' Lodge, friend. That door behind me. Bounties posted weekly, paid on the nail, no questions about what you were doing before.
  brf_tout: Boars, bandits, things out of the barrows. The Lodge doesn't care who you are. It cares what you bring back.

[npc brf_washer]
name = Peg Suds
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if corwin_joined
    brf_washer: I've washed that knight's one shirt every Monday for nine years. He paid in mended buckets. I've more buckets than I've water.
  else
    brf_washer: River's low. When it's low you can see the old bridge-stones under the new. There's writing on them. Backwards, like it's meant to be read from underneath.

[npc brf_child]
name = Robin
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  brf_child: Old Tom Nobody walks the High Road and if you meet him he asks you his name and if you don't know it he takes YOURS.
  brf_child: My sister says that's not true. My sister doesn't know everything. She doesn't know where I put her doll.

[npc brf_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
move = wander
script:
  * A drover's dog, off duty. It herds you two steps to the left, out of habit, and is satisfied.

[npc brf_angler]
name = Old Wybert
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  brf_angler: Fishing? I'm not fishing. I'm waiting, with a rod. Forty years I've sat on this bank and the fish and I have an understanding.
  brf_angler: Something came down the river from the north last week. White, like a sheet off a line. It went under the bridge and it didn't come out the other side. I've not told the sergeant. She's enough on.

[npc brf_carter]
name = Ned Carter
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.mq00 == 100 and !pryce_exposed
    brf_carter: You're from up the Vale? Hollowmere? I cart flour from the mill there. Good people. There's a lamplighter, clever old... no. It's a young one. I was thinking of somewhere else.
  else
    brf_carter: I've a cart, a horse, and for the first time in two months, a road to put them on.

[npc brf_mossman]
name = Edrin of Mosswater
sprite = char.merchant
face = face.folk.merchant.2
script:
  brf_mossman: I trade with the Sylvar at Mosswater, under the forest eaves, north and west of here. Or I did. The forest's closed. That's all the wardens will say: "closed".
  brf_mossman: I've known one of them thirty years. Last month she greeted me twice in one afternoon, the second time as if I'd just arrived. And she looked at her own arm as if someone else had written on it.
  if has_writ
    brf_mossman: You've the Princess's writ? Then go and ask them yourself. Mosswater first; nobody walks into the Thornwald without a Sylvar says so. Tell them Edrin still has their amber, and still means to pay for it.

[npc brf_pilgrim]
name = Brother Osgar
sprite = char.monk
face = face.folk.monk.3
script:
  brf_pilgrim: I am walking to Saint Aumra's Rest, on its hill beyond Highcalder, to sing the Lauds of the Hand. It has five verses. I have sung it all my life.
  brf_pilgrim: On the road this spring I found I was leaving a breath after the third. A full breath, as if for a verse. There is nothing there to sing. But the breath is the right length.

[npc brf_fairgoer]
name = Drover Hask
sprite = char.farmer
face = face.folk.farmer.2
script:
  if pryce_exposed
    brf_fairgoer: Home tomorrow. My wife'll have let my side of the bed.
  else
    brf_fairgoer: Sold my beasts the first day, and I've been stuck this side of the water three weeks spending what they fetched. That's not a fair, that's a siege.

[npc brf_piper]
name = Wenna
sprite = char.child_f
face = face.folk.child_f.3
script:
  brf_piper: I'm selling ribbons. Red for luck, blue for true, white for... Mam says don't sell the white this year. People don't like white this year.

# ------------------------------------------------------------------ the fair

[npc brf_auctioneer]
name = Master Gavell
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if q.brf_sixth == 10 or q.brf_sixth == 20
    brf_auctioneer: Thorn of Netherby? Lot six. Five Red Devon heifers. I have it in the book.
    * He shows you the book. Lot six: a column of five entries, each with a weight and a price. Beneath them the page is ruled for a sixth. The ruling is there. The line is perfectly, cleanly empty.
    brf_auctioneer: I always rule the lines after I count the beasts. Never before. ...I must have ruled one over. I've never ruled one over in thirty years.
    brf_auctioneer: Don't tell her that. Tell her five. A woman can lose a heifer and get over it. I don't know what she does about a heifer that never was.
    set brf_saw_book
  elif aldric_dead
    brf_auctioneer: No fair this year. Who'd drive cattle through that? I've a gavel and nothing to knock down.
  else
    brf_auctioneer: Lot nine, a pair of plough-oxen, steady, one careful owner. Do I hear four pounds? You, with the lantern. You scratched your ear. That's a bid.
    brf_auctioneer: No? Then keep your hands still at a cattle fair. It's the first law of commerce.

[npc brf_aggie]
name = Aggie Thorn
sprite = char.farmer
face = face.folk.farmer.6
script:
  if q.brf_sixth == 100
    if brf_sixth_truth
      brf_aggie: I hung her bell on the gate at home. I can't bring her face to mind, nor her name. But I ring it when I pass. Somebody should hear it.
    else
      brf_aggie: Five. I've said it over till it sounds right. Five heifers. I must be getting old. ...I keep saving a place at the trough, though. Isn't that foolish?
  elif q.brf_sixth == 20
    brf_aggie: Well? You've been in the pen. You've a face on you. Did I have six or did I have five?
    choice
      "You had six. This was hers."
        take brf_cow_bell
        * You put the bell in her hand. She turns it over. THORN 6. She runs her thumb across the number the way you would across a child's hair.
        brf_aggie: I stamped these myself. Winter before last. I'd not stamp a six for a beast I didn't have.
        brf_aggie: I can't see her. I'm trying. There's a gap in the row where she stood and my eye slides off it.
        brf_aggie: But I'm not mad. You've told me I'm not mad. D'you know what that's worth? I was going to go home and count my own children.
        brf_aggie: Here. It's my grandmother's. It's lucky; she had eleven of us and buried none.
        give lucky_coin
        set brf_sixth_truth
        rep monks 1
      "Five. You miscounted, that's all."
        * You keep your hand closed on the bell in your pocket.
        brf_aggie: Five. ...Aye. Five. I drove them in the dark, half of it, and I've not slept. A body can miscount in the dark.
        brf_aggie: Thank you. I'd rather be a fool than the other thing. Take this for your trouble, and don't tell them at Netherby that Aggie Thorn can't count to six.
        gold 45
        * She goes back to her five heifers, lighter. The bell in your pocket weighs about what a bell weighs.
    quest brf_sixth 100
    xp 90
  elif q.brf_sixth == 10
    brf_aggie: The pen's there behind me. Go and look. And ask that drover of mine, Hask's cousin, the tall one. He walked behind them the whole way.
  else
    brf_aggie: Six. I drove six. I know my own beasts. I named them, I stamped their bells, I walked them two days from Netherby, and this morning there's five in the pen and every soul in Brindleford telling me there were always five.
    brf_aggie: The auctioneer's book says five. My own drover says five. And I stand here KNOWING it was six and not able to tell you the sixth one's name.
    choice
      "I believe you. Let me look."
        brf_aggie: You... do? Just like that? Nobody's believed me since sunup. Go on, then. Look all you like.
        quest brf_sixth 10
      "People miscount."
        brf_aggie: People do. I don't. But go on, look in the pen and tell me I'm wrong; at least you'll have looked.
        quest brf_sixth 10
      "I'm sorry. I can't help."
        brf_aggie: No. Nobody can. That's what's so restful about it.

[npc brf_drover]
name = Long Dickon
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.brf_sixth == 10 or q.brf_sixth == 20
    brf_drover: Five. I walked behind them two days. Five tails. I'd know.
    brf_drover: ...Only I'll tell you a thing, and I've not told the mistress. At the ford by the third milestone I looked at the mud. You do, driving; you check for a lame one.
    brf_drover: Six sets of prints going into the water. Five coming out. And nothing in the river. I looked. I stood and looked until the dog fretted.
    set brf_saw_prints
  else
    brf_drover: Cattle's honest. A cow never told you it was a horse. I can't say as much for the coper yonder.

[npc brf_coper]
name = Sly Jocelyn
sprite = char.thief
face = face.folk.thief.3
script:
  brf_coper: Finest horseflesh in Caldermark, and the reason they're cheap is the bridge, not the horses, whatever anyone's told you.
  brf_coper: That grey? Sound in wind and limb. That cough is a mannerism.

[npc brf_horse]
name = A Horse
sprite = char.horse
face = face.folk.horse.0
script:
  * The horse coughs, in what may be a mannerism.

[script brf_pen]
script:
  if q.brf_sixth == 10
    * Aggie Thorn's pen. Five red heifers stand along the north rail, shoulder to shoulder. They leave a space at the end of the row, one heifer wide, and none of them will stand in it.
    * In the space the ground is white. Not trodden, not limed. White.
    * Lying in the middle of it, perfectly clean, is a cow-bell on a leather strap. The strap is buckled. Nothing has slipped out of it. There is simply nothing in it.
    give brf_cow_bell
    * You are the only person in Brindleford who can see that this is a bell for something.
    quest brf_sixth 20
  elif q.brf_sixth >= 20
    * Five heifers, and a space. They still won't stand in it.
  else
    * A pen of red heifers. They regard you with the mild, damp attention of cattle.

# ------------------------------------------------------------------ two rings

[npc brf_marren]
name = Widow Marren
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  if q.brf_rings == 100
    if brf_rings_end == 3
      brf_marren: Both of them. On the one hand, look. I've not had the garnet on since the year John took ill. It's too fine for me. I wear it to feed the hens and I feel like the Queen of Qasreth.
    elif brf_rings_end == 2
      brf_marren: Master Quill came round himself. Stood on my step with his hat in his hand and said the pledge was forfeit, and then didn't ask for it. I think you've embarrassed him. It'll do him good.
    else
      brf_marren: I've my wedding ring and that's the one that matters. The other... three more shillings. I've found harder things than three shillings.
  elif q.brf_rings == 30
    brf_marren: Have you decided, dear? I'll not hold it against you, whichever.
    run brf_rings_choice
  elif q.brf_rings == 20
    * You show her both rings. She takes the plain one at once and holds it shut in her fist. Then she sees the garnet, and goes quiet.
    take brf_ring_plain
    brf_marren: That's mine. The plain one. Thirty-one years on this hand.
    brf_marren: ...And so's the other, in a manner of speaking. John gave it me when the barley came good, the one year it did. When he took ill I pledged it to Master Quill for the physician. Nine years I've been buying it back, a penny a week. I'm three shillings short.
    brf_marren: It was in his window, not mine. The crows took it from him. So by rights it's his till I've paid. I'll not tell you different.
    quest brf_rings 30
    run brf_rings_choice
  elif q.brf_rings == 10
    brf_marren: The bean-field over the bridge, dear, where the scarecrow is. They sit on its hat and laugh at it.
  else
    brf_marren: I took it off to do the washing. Thirty-one years I've taken it off to do the washing and set it on the sill. And down comes a crow, bold as a bailiff.
    brf_marren: They roost over the river, at the scarecrow in the bean-field. I'd go myself, but there's a whole parliament of them, and I'm seventy and they know it.
    choice
      "I'll fetch it back."
        brf_marren: Would you? Mind your eyes. They go for anything that shines, and you've an honest face, which is nearly the same.
        quest brf_rings 10
      "Crows. I'm a lamplighter, not a scarecrow."
        brf_marren: No, the scarecrow's worse at it than you'd be. Still. If you change your mind.
        quest brf_rings 10
      "Not just now."

[script brf_rings_choice]
script:
  choice
    "Keep it. You've paid for it nine years over."
      take brf_ring_fine
      brf_marren: Oh, I shouldn't. Master Quill will... well. Let him come and say it to my face. I've known him since he was in skirts.
      set brf_rings_end 2
      rep marginals 1
      quest brf_rings 100
      xp 90
    "I'll settle the three shillings with Quill. Thirty gold." if gold >= 30
      gold -30
      take brf_ring_fine
      brf_marren: You'll... no. You can't. A stranger? ...You can. You have. Sit down, I'm going to cry and then I'm going to feed you.
      heal
      give draught
      set brf_rings_end 3
      rep crown 1
      quest brf_rings 100
      xp 120
    "It's Quill's by rights. I'll take it to him."
      brf_marren: That's the honest thing, and I'd think less of you for the other. Three shillings. I'll get there.
      set brf_garnet_to_quill
    "Let me think."

[npc brf_silas]
name = Silas Quill
sprite = char.merchant
face = face.folk.merchant.0
script:
  if brf_garnet_to_quill and q.brf_rings == 30
    * You put the garnet on the counter. He looks at it, and at you, and seems to be doing a sum he doesn't like the answer to.
    take brf_ring_fine
    brf_silas: Returned. By a stranger. Who could have sold it in Highcalder for five pounds and I'd never have known.
    brf_silas: Here. Finder's fee. It's in the ledger as "sundries"; don't make me explain it.
    gold 50
    brf_silas: ...Three shillings. Nine years, a penny a week, never missed. Do you know how rare that is, in my trade? I've had dukes default.
    brf_silas: I'll take it round to her tonight. Tell no one. I have a reputation.
    set brf_rings_end 1
    quest brf_rings 100
    xp 100
  elif q.brf_rings == 20
    brf_silas: A garnet ring? Crows had it out of my window Tuesday. It's a pledge; it's not mine to lose. If you've found it, the owner's the widow next door, and she'll tell you the rest better than I.
  elif !corwin_joined
    brf_silas: Quill and Pledge. I lend on goods and I buy paper. Ser Corwin's slate? Sold it on to the toll-farm's men, a fortnight back. It was business. I don't have to like the people I do business with, and I didn't.
    shop brf_pawn
  else
    brf_silas: Quill and Pledge. I lend on anything but promises.
    if party corwin
      corwin: You sold my paper to a pair of cudgels, Silas.
      brf_silas: I did, ser. And I'd carried it four years before that at no interest, which you were too drunk to notice.
      corwin: ...Fair.
    shop brf_pawn

[script brf_crowfield]
script:
  if q.brf_rings == 10
    * The scarecrow has a hat, and the hat has crows on it: three big ones, glossy, each with something bright in its beak. They watch you come up the bean-row with the calm of creditors.
    battle crow_thief crow_thief crow_thief
    if won
      * The parliament adjourns. In the crown of the scarecrow's hat there is a hoard: a spoon, a thimble, eleven buttons, a spur, and two rings.
      * One is plain gold, worn thin. One is heavy, with a garnet, and has never done a day's work.
      give brf_ring_plain
      give brf_ring_fine
      give old_coin
      quest brf_rings 20
    else
      * You retreat down the bean-row with your hands over your eyes. The crows do not pursue. They don't need to.
  else
    * A scarecrow in a bean-field. The crows have long since stopped being afraid of it; lately it seems a little afraid of them.

# ------------------------------------------------------------------ the chapel

[npc brf_verity]
name = Sister Verity
sprite = char.priest
face = face.folk.priest.7
script:
  if aldric_dead
    brf_verity: I am reading the King's name every hour. Aldric, ninth of that name. If enough of us say it, it stays said. That is all a chapel is for.
  else
    brf_verity: On Morrow's Day we read the parish dead aloud, every name since the chapel was built. It takes from noon till dusk.
    brf_verity: This year it took until an hour before dusk. I read every name on the roll. I did not skip. And the candle had an hour left in it.
    brf_verity: I have not told the congregation that the dead are getting fewer. I do not know how one would put it.
    choice
      "They're being erased. Somebody is doing it."
        brf_verity: Then somebody is robbing graves of the only thing in them that was worth anything. Aumra named us so we could be called. If you find who, child, call him something for me.
      "A blessing for the road, Sister?"
        brf_verity: The First Hand that wrote you keep you legible. Go safely.
        heal
      "I'm sorry."
        brf_verity: So am I. It is not very useful, is it? But it's a start.

[npc brf_mourner]
name = An Old Man
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  brf_mourner: I come and sit. I lost my wife... or I'm going to. I've the grief already and I can't find what it's for. So I sit, in case it comes to me.

[script brf_rub_chapel]
script:
  * You rub the bare stone beside the pews. Under the whitewash there was once a painted list, and it comes up grey:
  "The wall": PRAY FOR THE SOULS OF HARROW'S FORD, WHO GAVE THE BELL.
  * The chapel bell is real. You can see it from here. It has an inscription round the rim that everybody in Brindleford assumes is Latin.
  if !brf_rub_chapel_done
    xp 25
    set brf_rub_chapel_done
    if party corwin
      corwin: ...Forty-one households. A mill. A smith called Aylward who shod my horse and wouldn't take money from the Watch.
      corwin: I never found anywhere it was written down. Leave me a minute, lamplighter.

[script brf_rub_stone]
script:
  * A boundary stone behind the pawnshop, half sunk. Under your charcoal the old cutting stands out pale, in letters squarer than any in use now:
  "The stone": ASTERANE MADE THIS ROAD. WHO WALKS IT REMEMBERS US.
  * Under that, much later, cut with a penknife: "who?"
  if !brf_rub_stone_done
    xp 25
    set brf_rub_stone_done
