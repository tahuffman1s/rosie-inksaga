# Quire 1, first part: Brindleford, the bridge, and Ser Corwin Hale.

[quest mq01]
name = The King's Peace
past = You carried Osric's letter to Highcalder. Ser Corwin and Saffi joined you. At Greywatch Keep you found that Chancellor Pryce had betrayed the kingdom.
kind = main
region = Caldermark
level = 3
stage 10 = Follow the mill road east to Brindleford, the first town on the way to Highcalder.
stage 20 = The Brindle bridge is shut by order. Speak to the toll-sergeant standing on it.
stage 30 = The sergeant will open the bridge if a knight vouches for you. The only knight in Brindleford is Ser Corwin Hale. He is in the Speckled Hen.
stage 40 = Ser Corwin has joined you. Take him to Sergeant Oxley on the bridge. He will vouch for you, and she will let you cross. (There is said to be another way, under the hills: the Barrowdowns, north-west of Brindleford. There are monsters in the old graves.)
stage 45 = The bridge is open to you. Follow the High Road east to Highcalder.
stage 50 = Highcalder. Take Osric's letter to the Athenaeum, in the north-west of the city. Give it to the Archmagister herself.
stage 60 = Archmagister Lune wants you to warn the court. Calder Keep stands on King's Hill, through the north arch of the city.
stage 70 = The Chancellor has sent you to inspect Greywatch Keep, in the north above Highcalder. It has stopped answering letters.
stage 80 = The soldiers of Greywatch have Faded. The order that opened its gate bears Chancellor Pryce's seal. Take it to Princess Rosalind at Calder Keep.
stage 90 = You have the Royal Writ. Speak to Archmagister Lune at the Athenaeum before you go.

[quest brf_sixth]
name = The Sixth Heifer
kind = side
region = Caldermark
level = 4
stage 10 = Aggie Thorn of Netherby says she drove six heifers to Brindleford fair. Everyone else says five. Look in her pen, the eastern one on the fairground, and ask the drover and the auctioneer.
stage 20 = There is a white patch of ground in the pen. On it lay a bell stamped THORN 6. Aggie is waiting for an answer. Decide what to tell her.

[quest brf_rings]
name = Two Rings
kind = side
region = Caldermark
level = 4
stage 10 = Crows have taken Widow Marren's wedding ring from her windowsill. They roost at the scarecrow in the bean-field over the bridge, south of the toll house.
stage 20 = The crows had two rings: Marren's plain one, and one with a garnet. Marren lives in the south of the town. Silas Quill, the pawnbroker next door to her, has lost something from his window.
stage 30 = The garnet ring is Marren's too. She pawned it to Silas Quill nine years ago and still owes three shillings on it. Give it to one of them, or pay thirty gold to settle it.

# ------------------------------------------------------------------ arriving

[script brf_enter]
script:
  run intro2_enter_brf
  if q.mq01 == 10
    * You reach Brindleford. There is a market square, a cattle fair, and a stone bridge over the river Brindle.
    scene look 24,12
    * The bridge is shut. A sergeant stands in the middle of it.
    quest mq01 20
  elif corwin_joined and !intro_law_seen and !aldric_dead and day
    run intro_law

[npc brf_sergeant]
name = Sergeant Mabel Oxley
sprite = char.guard
face = face.folk.guard.4
script:
  if pryce_exposed
    brf_sergeant: I heard the news. The order to shut my bridge came from the Chancellor, and he was a traitor. I turned honest people back for six weeks because of him.
    brf_sergeant: The bridge is open to everyone now. I won't shut it again.
  elif corwin_joined and !brf_vouched and q.mq01 < 50
    if party corwin
      scene come brf_corwin 23,11
      brf_sergeant: Ser Corwin! You're out of the inn. And on your feet.
      corwin: I'm vouching for the lamplighter, Mabel. A knight's word for a traveller. It's the old law.
      brf_sergeant: I know the law, ser. You taught it to me.
    else
      brf_sergeant: Ser Corwin gave his word for you, and that's good enough.
    if not has brf_bridge_token
      brf_sergeant: Take this. They'll ask you for it at the gate of Highcalder.
      give brf_bridge_token
    scene walk brf_sergeant 27,12
    set brf_vouched
    quest mq01 45
    brf_sergeant: Go on, then, before I think about it.
  elif corwin_joined
    brf_sergeant: The bridge is open to you. Not to the goose man. If he asks, you never saw me.
  elif q.mq01 <= 20
    brf_sergeant: The bridge is shut. Orders from Highcalder. Nobody goes east without a writ. That's a paper with a royal seal.
    choice
      "I have to get to Highcalder."
        brf_sergeant: So do four dozen drovers. I'll tell you what I told them. No writ, no crossing.
      "Why is it shut?"
        brf_sergeant: The order doesn't say. But no rider has come down from Greywatch Keep in two months. Something is wrong up there.
      "I have a letter for the Athenaeum."
        brf_sergeant: Is it a writ? No? Then it won't get you over the bridge. Sorry.
    brf_sergeant: Look, I don't like it either. There is one other way. By old law, a knight can vouch for a traveller. If a knight gives his word for you, I can let you pass.
    brf_sergeant: There's only one knight in Brindleford. Ser Corwin Hale. You'll find him in the Speckled Hen, on the north side of the square. He's been drinking there for nine years.
    brf_sergeant: He was Knight-Commander once. His word is still good here, if he's sober enough to give it.
    quest mq01 30
  else
    brf_sergeant: Try the Speckled Hen, north side of the square. Bring me Ser Corwin, and I'll let you cross.

[npc brf_tollman]
name = Dob the Tollman
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if pryce_exposed
    brf_tollman: Six weeks with no tolls, and now everyone comes at once. My hand hurts from counting.
  elif corwin_joined
    brf_tollman: It's tuppence a head, but knights and their friends go free. That's you. Don't tell the drovers.
  else
    brf_tollman: It's tuppence a head when the bridge is open. It's shut, so I just stand here. They still pay me.

[npc brf_pinch]
name = Clerk Pinch
sprite = char.scholar
face = face.folk.scholar.1
script:
  if pryce_exposed
    brf_pinch: I have the closing order here. It says "by the King's command", but the King never saw it. I believed it because of the seal. I should have asked more questions.
  else
    brf_pinch: The order to shut the bridge came from the Chancellor himself. It gave no reason. I wrote to ask why, and my letter came back unopened.
    brf_pinch: There was a note with it: "Reasons are not the business of clerks." In thirty years I have never had an answer like that.

# ------------------------------------------------------------------ the Speckled Hen

[npc brf_hobb]
name = Hobb Tanner
sprite = char.innkeeper
face = face.folk.innkeeper.3
script:
  brf_hobb: Welcome to the Speckled Hen. Mind the step.
  if !intro_step
    * You did not mind the step. Nobody looks up.
    if night
      brf_hobb: You've been out there in the dark? The last one who tried that came in at three in the morning without his boots. There's a bed for ten gold.
    else
      brf_hobb: You look as if you'd slept in a ditch. There's a bed for ten gold. You lie down like that, and you get up new. I've seen it work on Jem.
    set intro_step
  choice
    "A bed for the night."
      run intro2_hen_full
      if brf_slate_paid
        brf_hobb: For you, it's free. You paid Ser Corwin's slate. I never thought I'd see that money.
        inn 0
      else
        inn 10
    "Does anyone play cards?"
      if intro_blot_seen
        brf_hobb: Wat's in the corner with a pack of cards. He'll play Blot with anyone.
        cards drover
      else
        run intro_blot
    "What's the news?"
      if aldric_dead
        brf_hobb: The King is dead. We heard the bells of Highcalder from here. I closed the bar for an hour. I haven't done that since my father died.
      elif pryce_exposed
        brf_hobb: The bridge is open, and the Chancellor turned out to be a villain. Barley still costs the same.
      elif corwin_joined
        brf_hobb: Ser Corwin has left my inn on his own two feet. After nine years! That's the biggest news we've had.
      else
        brf_hobb: The bridge is shut and the drovers are angry. And there are two men from the toll office in my corner. They want to take Ser Corwin's sword. I wish they'd leave.
    "About Ser Corwin's debt..." if corwin_joined and !brf_slate_paid
      brf_hobb: It's about forty gold. I never pressed him for it. He mended my roof one wet winter and wouldn't take money, so I paid him in ale. Then he kept drinking.
      choice
        "Here's forty. Now he's paid up." if gold >= 40
          gold -40
          set brf_slate_paid
          brf_hobb: Well! Thank you. From now on you sleep here for free, whenever you pass.
          if party corwin
            corwin: You didn't have to do that, lamplighter.
            corwin: ...I'll mend something of yours sometime. I'm good at fences.
          rep crown 1
        "It'll have to wait."
          brf_hobb: It's waited nine years. It can wait longer.
    "Nothing."

[npc brf_cook]
name = Bess Tanner
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if !taught_cooking
    run intro_cook
  elif corwin_joined
    brf_cook: So he's gone. I used to send him supper even when he didn't order any. Make sure he eats, will you? He forgets.
  else
    brf_cook: We have mutton pie or pease pudding. The pie is from yesterday. I'd take the pudding.

[npc brf_corwin]
name = Ser Corwin
sprite = char.corwin
face = face.corwin
move = asleep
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
  * A big grey man in a rusty mail shirt is asleep at the table by the hearth. Two men stand over him. One has his hand on the old sword that leans there.
  "First bully": You owe forty gold here, Ser Rusty. Master Quill sold us the debt, so now you owe it to us. We've waited long enough.
  "Second bully": We'll take the sword and call it thirty. Then you only owe us ten.
  scene rise brf_corwin
  * The grey man opens one eye.
  brf_corwin: Leave the sword, lads. It's old and full of notches. You won't get thirty for it.
  "First bully": Shut up, old man.
  choice
    "Take your hand off his sword."
      "Second bully": And who's this? A lamplighter! Go home and light a lamp.
      brf_corwin: Now that was rude. Help me up, lamplighter. No, the other arm. That one's bad. ...They're both bad. Help me up anyway.
      "First bully": Sit down, old man.
      brf_corwin: I've had worse. I've had worse this week.
      join corwin
      battle toll_bully toll_bully nolose
      if won
        scene leave brf_bully_b
        scene leave brf_bully
        * Neither of them minds the step.
        set brf_how 1
        xp 60
      else
        scene walk brf_hobb 7,7
        * It goes badly. Then Hobb Tanner is there, with a skillet in each hand.
        brf_hobb: Out! Both of you! I won't have your kind in my house. OUT!
        scene leave brf_bully_b
        scene leave brf_bully
        * The sword is still there.
        scene walk brf_hobb 6,5
        set brf_how 3
        heal
      brf_corwin: Hm. I'm slower than I was.
    "I'll pay it. Forty, was it?" if gold >= 40
      gold -40
      "First bully": ...Oh. Well, that settles it. Here's his paper.
      * They count the money twice and look disappointed.
      scene leave brf_bully_b
      scene leave brf_bully
      set brf_how 2
      set brf_slate_paid
      brf_corwin: You shouldn't have done that.
      brf_corwin: It's a waste of good money. I let people down, lamplighter. I let down a whole village once. Harrow's Ford.
      join corwin
    "None of my business."
      scene sleep brf_corwin
      * The grey man closes his eye again. The bully keeps his hand on the sword.
      end
  * He takes a proper look at you: the coat, the knife, the dented lantern. Then he studies your face.
  brf_corwin: Something bad has happened to you. Let me guess. I was good at this once.
  brf_corwin: Somebody is gone. And nobody else remembers them.
  choice
    "His name is Osric Vane. He raised me."
      brf_corwin: I don't know the name. But I believe you.
    "How do you know that?"
      brf_corwin: I've seen it before. I had the same look on my own face.
    "Men in white masks took him."
      brf_corwin: White masks. So they're here too.
  brf_corwin: Nine years ago I was commander at Greywatch Keep. We met forty of them on the north road. Grey robes, blank masks. They walked through a village called Harrow's Ford. When they were done, the village was gone.
  brf_corwin: My orders were to fall back, not fight, and write nothing down. So I fell back. When I got home, none of my men remembered that there had been a village.
  brf_corwin: Only I did. So I gave up my command and came here to drink until I forgot it too. It hasn't worked.
  if q.mq01 >= 50
    run brf_corwin_late
  else
    run brf_corwin_vouch
  scene take 10,7
  * Ser Corwin Hale picks up his old sword and buckles it on.
  brf_corwin: Two things. I don't start conversations. If I look as if I'm chewing on something, ask me.
  brf_corwin: And if you ever have more friends than you can feed, leave me at an inn for a while. I'm good at inns.
  scene leave brf_corwin
  set corwin_joined
  rep crown 2
  if q.mq01 < 40
    quest mq01 40

# Who came into Highcalder by the old kings' road and never needed him at the bridge.
[script brf_corwin_late]
script:
  choice
    "The King wants somebody to look at Greywatch."
      brf_corwin: Aldric does? He should have asked nine years ago.
    "They told me you know the road to Greywatch."
      brf_corwin: I know every stone of it. I've counted them in my sleep.
    "Come with me. You're no use to anyone here."
      brf_corwin: Ha. That's true enough.
  brf_corwin: I'll walk with you. Highcalder, and Greywatch too, if it comes to that. You have my word. It used to be worth something.
  brf_corwin: Don't thank me. I want to know who gives the orders these days.

[script brf_corwin_vouch]
script:
  choice
    "I need a knight to vouch for me at the bridge."
      brf_corwin: Do you? And where are you going in such a hurry?
    "I have a letter for the Archmagister, in Highcalder."
      brf_corwin: Hesper Lune. A clever woman. She may even know what to do.
    "Come with me. You're no use to anyone here."
      brf_corwin: Ha. That's true enough.
  brf_corwin: Highcalder is three days east by the High Road. The road isn't safe now. And if the masks have come this far, somebody at court must know about it.
  brf_corwin: I'll vouch for you at the bridge. And I'll walk you to Highcalder. You have my word. It used to be worth something.
  brf_corwin: Don't thank me. I want to know who gives the orders these days.

[npc brf_drinker]
name = Jem Ruddock
sprite = char.farmer
face = face.folk.farmer.2
script:
  if corwin_joined
    brf_drinker: It's quiet in here without Ser Corwin. I miss him.
  else
    brf_drinker: See the big fellow by the fire? He was Knight-Commander of all Caldermark once. Now he mends my fences for beer. They're good fences, too.

[npc brf_bard]
name = Lissom the Piper
sprite = char.bard
face = face.folk.bard.2
script:
  brf_bard: I know a ballad called "The Nine Bells of Harrow's Ford". It just came to me one night on the north road, every word of it.
  brf_bard: But there's no such place as Harrow's Ford. I've asked everywhere. People still cry when I sing it, and they can't say why.
  if party corwin
    corwin: Sing it somewhere else, piper.
    corwin: ...No. Sing it. Sing it everywhere. People should hear it.

[npc brf_maid]
name = Tilly
sprite = char.villager_f
face = face.folk.villager_f.0
move = wander
script:
  if corwin_joined
    brf_maid: I swept under Ser Corwin's stool this morning, for the first time in nine years. I found three shillings and a spur.
  else
    brf_maid: Don't sit by the window. There's a draught.

[npc brf_lodger]
name = Master Ambry
sprite = char.merchant
face = face.folk.merchant.1
script:
  if pryce_exposed
    brf_lodger: The bridge is open at last! My wool will get to Port Sable by midsummer.
  else
    brf_lodger: I sell wool. I have forty bales stuck in Hobb's barn, and my buyer in Port Sable must think I've run off with his money.

# ------------------------------------------------------------------ the square

[npc brf_nell]
name = Nell Tanner
sprite = char.merchant
face = face.folk.merchant.5
script:
  brf_nell: Welcome to Tanner's Sundries. My brother Hobb keeps the inn, and I keep the shop.
  if q.mq01 < 50 and !brf_nell_tip
    brf_nell: Are you taking the High Road? Then buy salve as well as tinctures. And don't sleep outside near the Barrowdowns. Dead things come out of those mounds at night.
    set brf_nell_tip
  shop brf_general

[npc brf_shopper]
name = Goodwife Harrow
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  brf_shopper: Harrow is my married name. My husband's family came from somewhere in the north. He starts to tell me where, and then he can't remember.

[npc brf_smith]
name = Aldith Brand
sprite = char.smith
face = face.folk.smith.5
script:
  if !taught_smithing
    run intro_smith
  brf_smith: Swords, knives, mail. I make it all myself. Not that rusty thing Ser Corwin wears, though.
  if party corwin
    corwin: It still works.
    brf_smith: It's a disgrace, ser. Bring it in and I'll clean it for free.
  shop brf_arms

[npc brf_prentice]
name = Col
sprite = char.child_m
face = face.folk.child_m.0
script:
  if intro_told_col
    brf_prentice: You TOLD her!
  brf_prentice: I work the bellows. Mistress Brand says I can use the hammer in seven years.

[npc brf_cheesewife]
name = Mother Curd
sprite = char.villager_f
face = face.folk.villager_f.3
script:
  if pryce_exposed
    brf_cheesewife: I sold six weeks of cheese in one morning! It's all gone to Highcalder.
  else
    brf_cheesewife: Brindle Blue cheese! It should have gone to Highcalder a month ago. It's very ripe. Sixpence, and I'd eat it soon.
    choice
      "I'll take some." if gold >= 6
        gold -6
        give travel_bread
        brf_cheesewife: I've put it in some bread for you. It helps with the smell.
      "No, thank you."
        brf_cheesewife: I don't blame you.

[npc brf_pedlar]
name = Jack Farthing
sprite = char.merchant
face = face.folk.merchant.2
script:
  brf_pedlar: Lozenges for your throat! Tea for your nerves! And a lucky coin. I've had it eleven years and nothing bad has happened to me.
  shop brf_pedlar

[npc brf_crier]
name = The Crier
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if aldric_dead
    brf_crier: Oyez. The King is dead. I'm supposed to cry "long live the Queen", but nobody has told me where she is.
  elif pryce_exposed
    brf_crier: Oyez! By order of Princess Rosalind, the Brindle bridge is open! The old Chancellor's orders no longer count! If you see a man in a white mask, run first and report it after!
  else
    brf_crier: Oyez! The bridge is still shut! The fair will go on for three more days! Lost: one heifer, or maybe not! God save King Aldric, whose candle still burns!
    brf_crier: ...It's nearly burned down, they say. And when it goes out, he dies. I'm not supposed to cry that part.

[npc brf_tout]
name = Hal Greenwood
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  brf_tout: That door behind me is the Wayfarers' Lodge, friend. We post bounties every week, and we pay on the spot.
  brf_tout: Boars, bandits, monsters from the barrows. Anyone can sign up. Just do the job and bring back proof.

[npc brf_washer]
name = Peg Suds
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if q.hq_ring == 20
    * You hold out the ring. Peg looks at it for a long time before she takes it.
    brf_washer: My Tam gave me this. The odd thing is that I'd forgotten his face this spring. And now it's come back.
    take hq_ring
    brf_washer: You take this. He'd want you to have it. He was always giving things away.
    gold 150
    give salve
    xp 120
    quest hq_ring 100
    end
  if corwin_joined
    brf_washer: I washed that knight's one shirt every Monday for nine years. He paid me by mending buckets. I have a lot of buckets.
  else
    brf_washer: The river's low. You can see the old bridge stones under the new ones. There's writing on them, and it's backwards.

[npc brf_child]
name = Robin
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  brf_child: Old Tom Nobody walks the High Road! If you meet him he asks you his name, and if you don't know it he takes YOURS!
  brf_child: My sister says that's not true. But she doesn't know everything. She doesn't know where I hid her doll.

[npc brf_dog]
name = A Dog
sprite = char.dog
face = face.folk.dog.1
move = wander
script:
  * A drover's dog. It herds you two steps to the left and wags its tail.

[npc brf_angler]
name = Old Wybert
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if !taught_fishing
    run intro_fish
    end
  brf_angler: I've fished from this bank for forty years. I never catch much. I just like it here.
  brf_angler: Something came down the river last week, from the north. It was big and white, like a bed sheet. It went under the bridge and never came out the other side. I haven't told the sergeant. She has enough to worry about.

[npc brf_carter]
name = Ned Carter
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.mq00 == 100 and !pryce_exposed
    brf_carter: You're from Hollowmere? I cart flour from the mill there. Good people. The lamplighter is a clever old... no. The lamplighter's young, isn't it? I must be thinking of somewhere else.
  else
    brf_carter: I have a cart and a horse, and now there's a road open again. About time!

[npc brf_mossman]
name = Edrin of Mosswater
sprite = char.merchant
face = face.folk.merchant.2
script:
  brf_mossman: I used to trade with the Sylvar, the forest folk. We met at Mosswater, at the edge of the forest, north and west of here. Now the forest is closed, and the wardens won't say why.
  brf_mossman: I've known one of them for thirty years. Last month she greeted me twice in one afternoon. She'd forgotten the first time. And she kept staring at the writing on her arm, as if she couldn't read it.
  if has_writ
    brf_mossman: You have the Princess's writ? Then go and ask them yourself. Start at Mosswater. Nobody gets into the Thornwald unless the Sylvar let them. And tell them Edrin still means to pay for their amber.

[npc brf_pilgrim]
name = Brother Osgar
sprite = char.monk
face = face.folk.monk.3
script:
  brf_pilgrim: I am walking to Saint Aumra's Rest, on its hill beyond Highcalder. I will sing the Lauds of the Hand there. It has five verses. I have sung it all my life.
  brf_pilgrim: This spring I noticed I always stop after the third verse, as if there should be another one. I think a verse is missing, but I can't remember it.

[npc brf_fairgoer]
name = Drover Hask
sprite = char.farmer
face = face.folk.farmer.2
script:
  if pryce_exposed
    brf_fairgoer: I'm going home tomorrow. My wife will be glad. I hope.
  else
    brf_fairgoer: I sold my cattle on the first day. Then they shut the bridge. I've been stuck here three weeks, and the money's nearly gone.

[npc brf_piper]
name = Wenna
sprite = char.child_f
face = face.folk.child_f.3
script:
  if !taught_board
    run intro_board
    end
  if pryce_exposed
    brf_piper: Mabel came home! She was in the toll house all the time. She had her own chair.
  brf_piper: I'm selling ribbons! Red is for luck and blue is for true love. Mam says not to sell the white ones. People are scared of white this year.

# ------------------------------------------------------------------ the fair

[npc brf_auctioneer]
name = Master Gavell
sprite = char.noble_m
face = face.folk.noble_m.4
script:
  if q.brf_sixth == 10 or q.brf_sixth == 20
    brf_auctioneer: Thorn of Netherby? That's lot six. Five Red Devon heifers. It's here in the book.
    * He shows you the book. Lot six has five entries, each with a weight and a price. Below them is a sixth line. It is empty.
    brf_auctioneer: That's odd. I draw the lines after I count the cattle, never before. ...I must have drawn one too many. I've never done that in thirty years.
    brf_auctioneer: Don't tell Aggie Thorn. Just say it was five. She's upset enough.
    set brf_saw_book
  elif aldric_dead
    brf_auctioneer: No fair this year. Nobody will bring cattle here with all that going on.
  else
    brf_auctioneer: Lot nine, a pair of plough oxen, one careful owner! Do I hear four pounds? You with the lantern! You scratched your ear. That's a bid.
    brf_auctioneer: No? Then keep your hands still at an auction.

[npc brf_aggie]
name = Aggie Thorn
sprite = char.farmer
face = face.folk.farmer.6
script:
  if q.brf_sixth == 100
    if brf_sixth_truth
      brf_aggie: I hung her bell on the gate at home. I still can't remember her name. But I ring the bell when I go by.
    else
      brf_aggie: Five. I keep telling myself it was five. I must be getting old. ...But I still leave a place for a sixth at the trough. Isn't that silly?
  elif q.brf_sixth == 20
    brf_aggie: Well? You've looked in the pen. Did I have six, or did I have five?
    choice
      "You had six. This was hers."
        take brf_cow_bell
        * You put the bell in her hand. She turns it over and reads it. THORN 6.
        brf_aggie: I stamped these bells myself, the winter before last. I wouldn't stamp a six if I only had five.
        brf_aggie: I still can't remember her. I'm trying, and there's just a gap.
        brf_aggie: But I'm not mad. Thank you. I was so frightened. I was going to go home and count my children.
        brf_aggie: Here, take this. It was my grandmother's lucky coin. She had eleven children and every one of them lived.
        give lucky_coin
        set brf_sixth_truth
        rep monks 1
      "Five. You miscounted."
        * You keep your hand closed on the bell in your pocket.
        brf_aggie: Five. ...All right. Five. I drove them half the way in the dark, and I haven't slept. Anyone can miscount in the dark.
        brf_aggie: Thank you. It's better to be wrong than to be mad. Take this for your trouble. And please don't tell them at Netherby.
        gold 45
        * She goes back to her five heifers. She looks relieved. You still have the bell in your pocket.
    quest brf_sixth 100
    xp 90
  elif q.brf_sixth == 10
    brf_aggie: The pen is right behind me. Go and look. And ask my drover, Long Dickon. He walked behind them the whole way.
  else
    brf_aggie: I drove six heifers here! I know my own cattle. I walked with them for two days from Netherby. This morning there are five in the pen, and everyone in Brindleford says there were always five.
    brf_aggie: The auctioneer's book says five. Even my own drover says five. But I KNOW it was six. I just can't remember the sixth one's name.
    choice
      "I believe you. Let me look."
        brf_aggie: You... do? Nobody else has believed me all day. Go on, then. Look all you like.
        quest brf_sixth 10
      "People miscount."
        brf_aggie: Other people do. I don't. But go and look in the pen. If you still think I'm wrong, you can tell me so.
        quest brf_sixth 10
      "I'm sorry. I can't help."
        brf_aggie: No. Nobody can.

[npc brf_drover]
name = Long Dickon
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  if q.brf_sixth == 10 or q.brf_sixth == 20
    brf_drover: Five. I walked behind them for two days. I counted five tails.
    brf_drover: ...There's one thing, though. I haven't told the mistress. At the ford by the third milestone I looked at the tracks, to check for a lame one.
    brf_drover: Six cows went into the water. Five came out. I searched the river, and there was nothing there.
    set brf_saw_prints
  else
    run intro2_dickon
    brf_drover: I like cattle. They're honest. Don't buy a horse from that fellow over there.

[npc brf_coper]
name = Sly Jocelyn
sprite = char.thief
face = face.folk.thief.3
script:
  if intro_law_seen
    brf_coper: These are all paid for. I have papers. Would you like to see my papers?
  brf_coper: The finest horses in Caldermark! They're only cheap because the bridge is shut. There's nothing wrong with them.
  brf_coper: That grey one? Perfectly healthy. It always coughs like that.

[npc brf_horse]
name = A Horse
sprite = char.horse
face = face.folk.horse.0
script:
  * The horse coughs.

[script brf_pen]
script:
  if q.brf_sixth == 10
    * Aggie Thorn's pen. Five red heifers stand as close to the rails as they can get. In the middle of the pen the ground is pure white.
    * A clean cow-bell lies on it. Its leather strap is still buckled, as if it were around a neck.
    scene take 12,21
    give brf_cow_bell
    * A sixth heifer has been erased. Only you seem to notice.
    quest brf_sixth 20
  elif q.brf_sixth >= 20
    * Five heifers. They still won't go near the middle.
  else
    * Red heifers. They look at you and chew. A cow-bell lies in the middle of the pen. Nobody has picked it up.

# ------------------------------------------------------------------ two rings

[npc brf_marren]
name = Widow Marren
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  if q.brf_rings == 100
    if brf_rings_end == 3
      brf_marren: I have both of them. Look! I haven't worn the garnet since the year John fell ill. It's far too fine for me. I wear it to feed the hens.
    elif brf_rings_end == 2
      brf_marren: Master Quill came round himself. He said the garnet was his now, because I still owed on it. Then he went red and told me to keep it.
    else
      brf_marren: I have my wedding ring, and that's the one that matters. I only need three more shillings for the other.
  elif q.brf_rings == 30
    brf_marren: Have you decided, dear? I won't be cross, whatever you choose.
    run brf_rings_choice
  elif q.brf_rings == 20
    * You show her both rings. She takes the plain one at once and holds it tight. Then she sees the garnet and goes quiet.
    take brf_ring_plain
    brf_marren: That's my wedding ring. I've worn it thirty-one years.
    brf_marren: ...The other was mine too. John gave it to me after a good harvest. When he fell ill, I pawned it to Master Quill to pay the doctor. I've been buying it back for nine years, a penny a week. I still owe three shillings.
    brf_marren: The crows took it from his window, not mine. So it's really his until I've paid. I won't lie to you about that.
    quest brf_rings 30
    run brf_rings_choice
  elif q.brf_rings == 10
    brf_marren: The scarecrow is in the bean-field over the bridge, dear. The crows sit on its hat.
  else
    brf_marren: I took off my wedding ring to do the washing and put it on the windowsill. I've done that for thirty-one years. Then a crow flew down and took it!
    brf_marren: They roost over the river, at the scarecrow in the bean-field. I'd go myself, but there are a lot of them, and I'm seventy.
    choice
      "I'll fetch it back."
        brf_marren: Would you? Thank you, dear. Watch your eyes. They go for anything shiny.
        quest brf_rings 10
      "Crows? I only light lamps. But I'll try."
        brf_marren: That's kind of you, dear. Watch your eyes. They go for anything shiny.
        quest brf_rings 10
      "Not just now."

[script brf_rings_choice]
script:
  choice
    "Keep it. You've been paying for nine years."
      take brf_ring_fine
      brf_marren: Oh, I shouldn't. Master Quill will... well, let him come and say it to my face. I've known him since he was a baby.
      set brf_rings_end 2
      rep marginals 1
      quest brf_rings 100
      xp 90
    "I'll pay the rest to Quill. Thirty gold." if gold >= 30
      gold -30
      take brf_ring_fine
      brf_marren: You'll... no. You can't. You don't even know me! ...Oh, thank you. Sit down. I'm going to cry, and then I'm going to feed you.
      heal
      give draught
      set brf_rings_end 3
      rep crown 1
      quest brf_rings 100
      xp 120
    "It belongs to Quill for now. I'll take it to him."
      brf_marren: Yes, that's the honest thing to do. It's only three shillings more. I'll get there.
      set brf_garnet_to_quill
    "Let me think."

[npc brf_silas]
name = Silas Quill
sprite = char.merchant
face = face.folk.merchant.0
script:
  if brf_garnet_to_quill and q.brf_rings == 30
    * You put the garnet ring on the counter. He looks at it for a while, and then at you.
    take brf_ring_fine
    brf_silas: You brought it back? You could have sold it in Highcalder for five pounds. I'd never have known.
    brf_silas: Here's a reward. Don't tell anyone I gave it to you.
    gold 50
    brf_silas: ...She only owes three shillings. She's paid a penny a week for nine years and never missed one. I've had dukes who didn't pay me.
    brf_silas: I'll take it round to her tonight. Keep that quiet too. People think I'm hard, and it's good for business.
    set brf_rings_end 1
    quest brf_rings 100
    xp 100
  elif q.brf_rings == 20
    brf_silas: A garnet ring? Crows took it from my window on Tuesday. Someone pawned it, so I have to get it back. It belongs to the widow next door. If you've found it, talk to her first.
  elif corwin_joined and !taught_locks
    run intro_silas_box
  elif !corwin_joined
    brf_silas: This is Quill and Pledge. I lend money on goods, and I buy debts. Ser Corwin's? I sold that to the toll office men two weeks ago. I didn't like them, but they paid.
    shop brf_pawn
  else
    brf_silas: Quill and Pledge. Bring me something worth money, and I'll lend you some.
    if party corwin
      corwin: You sold my debt to a pair of thugs, Silas.
      brf_silas: I did, ser. And before that I kept it for four years and charged you nothing. You were too drunk to notice.
      corwin: ...Fair.
    shop brf_pawn

[script brf_crowfield]
script:
  if q.brf_rings == 10
    * Three big crows. Each one has something shiny in its beak. They watch you come closer.
    battle crow_thief crow_thief crow_thief
    if won
      scene hide brf_crow
      * That was the last of the crows. In the scarecrow's hat you find a spoon, a thimble, eleven buttons, a spur, and two rings.
      * One ring is plain gold and worn thin. The other is heavy, with a red garnet.
      give brf_ring_plain
      give brf_ring_fine
      give old_coin
      quest brf_rings 20
    else
      scene hero 29,18
      * You run with your hands over your eyes. The crows do not follow.
  elif q.brf_rings >= 20
    * The scarecrow. There is nothing in its hat now but straw.
  else
    * A scarecrow in a bean-field. The crows are not afraid of it.

# ------------------------------------------------------------------ the chapel

[npc brf_verity]
name = Sister Verity
sprite = char.priest
face = face.folk.priest.7
script:
  if aldric_dead
    brf_verity: I read the King's name aloud every hour. Aldric, ninth of that name. If enough of us say it, he will not be forgotten.
  else
    brf_verity: Once a year, on Morrow's Day, we read out the names of all the dead of this parish. It always takes from noon until dusk.
    brf_verity: This year we finished an hour early. I read every name on the list. I did not skip any.
    brf_verity: Some names must be missing. I have not told anyone. I do not know how to say it.
    choice
      "They're being erased. Somebody is doing it."
        brf_verity: Who would do that to the dead? Their names are all we have left of them. If you find out who it is, please stop them.
      "A blessing for the road, Sister?"
        brf_verity: May the gods keep your name safe. Go carefully.
        heal
      "I'm sorry."
        brf_verity: So am I. Thank you.

[npc brf_mourner]
name = An Old Man
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  brf_mourner: I come here to sit. I lost my wife... I think. I feel sad all the time, and I can't remember why. So I sit here and try to.

[script brf_rub_chapel]
script:
  * You rub the bare stone beside the pews with charcoal. There was once a painted list under the whitewash. Some words show up:
  "The wall": PRAY FOR THE SOULS OF HARROW'S FORD, WHO GAVE THE BELL.
  * The chapel bell hangs above you. There is writing around its rim. Everybody in Brindleford thinks it is Latin.
  if !brf_rub_chapel_done
    xp 25
    set brf_rub_chapel_done
    if party corwin
      corwin: ...Forty-one households. A mill. A smith called Aylward, who shod my horse and wouldn't take any money.
      corwin: I never found the name written down anywhere before. Give me a minute, lamplighter.

[script brf_rub_stone]
script:
  * An old boundary stone behind the pawnshop, half sunk in the ground. You rub it with charcoal and square, ancient letters show up:
  "The stone": ASTERANE MADE THIS ROAD. WHO WALKS IT REMEMBERS US.
  * Someone has scratched one more word under it with a penknife: "who?"
  if !brf_rub_stone_done
    xp 25
    set brf_rub_stone_done
