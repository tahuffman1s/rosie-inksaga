# The Wayfarers' Lodge: stewards, regulars, and the ten jobs that end under the Barrowdowns.

# ================================================================ Brindleford

[npc gld_hetty]
name = Hetty Marl
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if !gld_met_hetty
    set gld_met_hetty
    gld_hetty: Boots. No, don't wipe them, I want to look. Hm. Vale mud, and you've walked on the verge to save the leather. Sensible. I drove cattle thirty years; I can tell most of a creature from its feet.
    gld_hetty: Hetty Marl. I keep the Brindleford hall, the board, and the peace, in that order.
  elif aldric_dead
    gld_hetty: The fair's cancelled. First time since my grandmother's day. I've put the bunting away folded, mind. Folded means you intend to get it out again.
  elif gld_member
    gld_hetty: There's my lamplighter. Still sound in the wind? Good. Sit before you ask me anything; you look like a heifer that's seen the gate.
  else
    gld_hetty: Back again. You're either lost or interested, and you don't walk lost.
  run gld_desk

[script gld_work_brf]
script:
  if q.gld_l01 == 0
    gld_hetty: Work, is it. The Lodge isn't a guild, whatever the guilds say. It's a wall with hooks on, and a board, and a rule: we don't ask who you were. We ask if you finished.
    gld_hetty: You want a hook, you finish something.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_hetty: The board's behind you. It doesn't bite. Most of what's on it does.
  elif q.gld_l01 == 20
    gld_hetty: Done, is it? And you came back to say so, which is the half most of them forget. Hold still.
    run gld_join_finish
    gld_hetty: There. Don't lose it. The replacement fee is my opinion of you.
  elif q.gld_l02 == 0
    gld_hetty: I've one I won't put on the board, because the board gets read by fools. Garrow Pike, drover, says the Old Sow came out of the hedge at the fair field and gored two of his bullocks. Wants her dead. Paying forty, which for Pike is a religious experience.
    gld_hetty: She's a quillboar the size of a hay-cart and she's lived in that hedge since before the fair had a fence. Thirty years and she's never touched stock. Go and see what changed. The fair field's past the bridge; you can't miss the pens.
    quest gld_l02 10
  elif q.gld_l02 == 10
    * You find the fair field, and the hedge, and in the ditch behind the slaughter pens, the Old Sow: grey-muzzled, quills like spears, watching you with one small tired eye.
    * Behind a hurdle in Pike's own pen, tied shut with his own twine: seven striped piglets, squealing. Their quills are just coming in. Each one is a goose-quill tipped with ink.
    choice
      "Cut the twine. Let her take them home."
        * The piglets pour out like spilt barley. The Sow does not charge. Two of her yearlings do, on principle.
        battle quillboar quillboar hedge_sprite
        if won
          * When it is over she is gone, and the hedge is closing behind seven small striped backs. On the hurdle she has left one quill, a foot long. Payment or warning. Possibly both.
          set gld_sow_spared
          quest gld_l02 20
      "A bounty's a bounty. Kill her."
        battle quillboar_sow quillboar
        if won
          * She goes down the way a wall does. The piglets in the pen go quiet all at once. You find you are counting them. Seven.
          quest gld_l02 20
      "Not yet."
  elif q.gld_l02 == 20
    if gld_sow_spared
      gld_hetty: Penned her farrow. For the quills. The Athenaeum pays a shilling a quill for self-inking; he'd have had a flock of pens on trotters. And when the mother came to the hurdle, his bullocks were in the way.
      gld_hetty: So. Pike's forty goes to you, for a job done right, and Pike's name goes on my other board. The one I keep in my head.
      gold 60
      give light_2
      rep lodge 3
    else
      gld_hetty: Dead. Well. That's what the notice said. And the piglets in his pen? ... Yes. I thought there might be piglets.
      gld_hetty: Here's Pike's forty. I'll not add to it. You did the job that was written; next time read what's under the writing. That's the trade.
      gold 40
      rep lodge 1
    xp 90
    add gld_jobs 1
    quest gld_l02 100
    gld_hetty: Bram Oakhand at Highcalder will have more for you. Tell him Hetty says you walk on the verge.
  else
    gld_hetty: Nothing off the books today. The board's fresh, and the Highcalder hall always has more trouble than sense.
    if gld_jobs >= 4
      gld_hetty: I hear your name from carters now. They say it the way they say "dry road".

[quest gld_l02]
name = The Old Sow's Share
kind = guild
region = Caldermark
level = 5
stage 10 = A drover wants the Old Sow of the fair-field hedge dead. Hetty wants to know what changed after thirty quiet years. Ask Hetty for work again to walk out to the fair field.
stage 20 = The matter of the Old Sow is settled. Tell Hetty Marl how.

[npc gld_pell]
name = Old Pell
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if tom_named
    gld_pell: Tom Cartwright! Snored like a saw-pit. Owed me four pence and a boot-lace. How does a man forget a man who owes him four pence? I'm ashamed of the pair of us.
  elif tom_c2
    gld_pell: I keep looking at that second bed. Six years I've had that room, and six years I've made both beds of a morning. Never asked myself why. You don't, do you? You just make the bed.
  elif osric_taken and !gld_pell_asked
    set gld_pell_asked
    gld_pell: You're from Hollowmere way? Who keeps the lamps there now? There was a... no. It's gone. I had a name on my tongue and it's gone like a dropped stitch.
    choice
      "Osric Vane. He raised me."
        gld_pell: Osric. No. Nothing. But you say it like a man says a true thing, so I'll take your word, and I'll say it tonight before I sleep. Somebody ought to.
      "Never mind."
        gld_pell: I do mind, that's the devil of it. I mind and I don't know what about.
  else
    gld_pell: Forty-four years a wayfarer and what did it get me? One knee, a bunk by the stove, and the right to tell young Jory he's holding it wrong. I'd not change a day.
    gld_pell: There's a song we had on the road. "Old Tom Nobody knocks at the door, asks you his name and he asks you once more..." There was a third line. There was always a third line.

[npc gld_jory]
name = Jory Stubbs
sprite = char.villager_m
face = face.folk.villager_m.3
move = wander
script:
  if gld_barrow_done
    gld_jory: You went down the King's Barrow. And came UP. Hetty says I'm not to ask what it was like. What was it like? ... No. Don't. I've seen your face. I'll take another turnip job.
  elif gld_bounties >= 10
    gld_jory: I've done three now! Two rat cellars and a goose. The goose is not on my hook because Hetty says a goose is "a domestic matter". It had a knife.
  elif gld_member
    gld_jory: You've a token! I've had mine a month. I keep checking the name's still on it. Hetty says that's a bad habit and then she checks hers.
  else
    gld_jory: Are you joining? You should join. You get a hook, and a bunk, and Old Pell tells you everything you're doing wrong, free of charge, for ever.

# ================================================================ Highcalder

[npc gld_bram]
name = Bram Oakhand
sprite = char.knight
face = face.folk.knight.1
script:
  if !gld_met_bram
    set gld_met_bram
    * He is the size of a door and speaks as if he were trying not to wake someone. His right hand is carved oak, jointed, worn dark where it grips.
    gld_bram: Mind the hand. It's stronger than it knows. ... Bram Oakhand. Lodgemaster, for my sins, which were mostly committed on foot.
    gld_bram: Forty-one hooks on that wall. I count them every night. It's not a ritual. It's arithmetic. You'd be surprised how often arithmetic needs doing twice, these days.
  elif hesper_erased and !gld_barrow_done
    gld_bram: The hall's open. The hall stays open. I've put the bar across the back and bedded sixty from the Low Wards in the bunk-room, and if any man in a white mask wants to discuss it, I have a hand that doesn't tire.
  elif gld_barrow_done
    gld_bram: I sleep, now. Did you know? Right through. Thirty years I woke at the hour we went in. Now I wake when the bread comes.
  elif gld_member
    gld_bram: {wren}. Sit. You're favouring the left foot. ... No? Then I'm getting old and inventing things to fuss over. Sit anyway.
  else
    gld_bram: Come in out of the street. Nobody's turned from this door who came through it on their own feet.
  run gld_desk

[script gld_work_hcl]
script:
  if q.gld_l01 == 0
    gld_bram: Work. Yes. Here's how it is. We aren't knights; nobody swore us. We aren't soldiers; nobody pays us to stand still. We're the people a village sends for when the knights are busy and the soldiers are elsewhere. Which is always.
    gld_bram: One job, done and witnessed. Then a hook.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_bram: The board's by the hearth. Take a small one. There's no glory in a large first job, only a short career.
  elif q.gld_l01 == 20
    gld_bram: Finished, and walked back to say so. Good. I'll strike it myself. The left hand does the fine work now; the right just holds the punch still. It's very good at holding still.
    run gld_join_finish
    gld_bram: Forty-two. ... Forty-one and you. I'll do the sum again tonight.
  elif q.gld_l03 == 0
    gld_bram: I've a notice here with two names on it. Ansel Voss posted it himself, a fortnight back: wights on the Downs road, walking by daylight, something fluttering round them. He posted it, and then he took it, because nobody else would.
    gld_bram: His hook's empty. I don't mean empty of him. I mean the token's not come home. A wayfarer's token comes home, {wren}. That's the one promise we make.
    gld_bram: Finish his job. Bring me the token. The Downs road is west; you'll know the place by the crows not landing.
    quest gld_l03 10
  elif q.gld_l03 == 10
    * West, on the Downs road, where the crows are not landing. Two crowned shapes stand over a third, and round their heads a folded paper beats like a trapped bird.
    battle barrow_wight barrow_wight unread_letter
    if won
      * Ansel Voss lies as if he had sat down to rest. The token is in his fist. The paper that was fighting you drops beside him and is only a letter: sealed, addressed "Mother, at the Lodge."
      give gld_voss_token
      give gld_voss_letter
      quest gld_l03 20
  elif q.gld_l03 == 20
    take gld_voss_token
    * Bram takes the token in the oak hand and closes it very gently, the way you would close it on an egg.
    gld_bram: Eleven notches. He was proud of the notches. ... And a letter. To his mother. She does the Lodge's washing, did you know? Thirty years. She's out the back now with the sheets.
    gld_bram: It's sealed. It fought you, you say. A letter that's never read goes sour; they get up and fly at people. This one's a fortnight old and it was already biting. He must have meant it very much.
    choice
      "Give it to her sealed. It's hers."
        gld_bram: Yes. That's right. I'll stand by while she reads it. I've done it before. You don't say anything. You just make sure there's a chair.
        set gld_voss_sealed
      "Read it first. If it's cruel, she needn't know."
        * Bram breaks the seal with his thumb. He reads slowly; his lips move.
        gld_bram: "Mother. I have taken the Downs job because nobody else would and because I am tired of being the one who is careful. If this goes badly, the money under the third floorboard is for the roof. Do not let Bram blame himself, he will try."
        gld_bram: ... He will try. Cheek of the boy. ... It's not cruel. I'll give it her. Open; I'll tell her I did that. You shouldn't start with her on a lie.
      "Burn it. Let her remember him as he was."
        gld_bram: No. I'll not do that, and I'll thank you not to ask twice. The Lodge doesn't decide what people are strong enough to know. That's how the other lot think.
        set gld_voss_sealed
    take gld_voss_letter
    gold 150
    give heavy_3
    xp 220
    rep lodge 4
    add gld_jobs 1
    quest gld_l03 100
    gld_bram: His pay, and his spare mail; he'd no kin but her and she can't wear it. The token goes back on the hook. Face to the wall. That's how you'll know which of them aren't coming for supper.
  elif gld_jobs >= 6 and q.gld_l10 == 0
    run gld_barrow_offer
  elif q.gld_l10 >= 10 and q.gld_l10 < 100
    run gld_barrow_talk
  else
    gld_bram: Nothing of mine today. Other halls have their own troubles: Tamsel in the Bough-City, Hulda under the mountain, Farid in Zahirat with his three copies. Josune at Port Sable. Mudge in the fen. Annic, at Lastlight, if you ever get so far. I hope you don't need to.
    if gld_jobs >= 3 and gld_jobs < 6
      gld_bram: There's one more notice. The oldest on the board; it's under all the others. Not yet. When you've walked a few more halls I'll move the pins.

[quest gld_l03]
name = Dead Man's Bounty
kind = guild
region = Caldermark
level = 8
stage 10 = Ansel Voss posted a bounty for wights on the Downs road, took it himself, and has not come back. Ask Bram for work again to go out after him.
stage 20 = Voss is dead and his job is done. Take his token and his letter back to Bram Oakhand.

[npc gld_kit]
name = Kit Larkin
sprite = char.villager_f
face = face.folk.villager_f.1
move = wander
script:
  if hesper_erased
    gld_kit: I'm on the door tonight. Bram says if they come it'll be through the front, because people who think they're right always use the front. I've got a boat-hook. It's a good boat-hook.
  elif pryce_exposed and !gld_kit_pryce
    set gld_kit_pryce
    gld_kit: The Chancellor! Pryce! I carried a letter for him once. He tipped. He TIPPED. You can't trust anything.
  elif gld_jobs >= 5
    gld_kit: They've started a second line under your notches in the day-book. Only Bram and a woman called Hask ever had a second line, and Hask's hook faces the wall.
  else
    gld_kit: Don't sit on the bench under the wall of names. It's not forbidden. It's just that Bram comes and stands near you and is sad, very quietly, and you can't eat.
    gld_kit: I had the bookwyrm job on Binders' Row. It ate my spare boots while I was fighting its brother. I put in for the boots. Sib says boots are "an act of gods".

[npc gld_sib]
name = Quartermaster Sib
sprite = char.merchant
face = face.folk.merchant.4
script:
  if !gld_member
    gld_sib: Stores are for hooks. You've no hook. I can sell you a look at the stores, which is free, and worth it.
  else
    gld_sib: Everything on these shelves came back from a job. Some of it came back without the person. I don't say which. It's all been washed.
    choice
      "Let me see the stores."
        shop gld_shop_lodge_a
      "Which ones came back alone?"
        gld_sib: The good boots. It's always the good boots. People in bad boots turn round sooner.
      "Nothing."

[npc gld_maud_lodge]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.gld_t10 >= 100
    gld_maud_lodge: Violets for the wall, dear, same as every week. Don't look at me like that in here. In here I'm an old woman with a basket. I'm an old woman with a basket everywhere; that's rather the point.
    choice
      "A posy, then. Tuppence."
        if gold >= 2
          gold -2
          give gld_violet
          gld_maud_lodge: There. And mind how you go; you've a look of somebody who's been reading the small print.
        else
          gld_maud_lodge: No tuppence? Then it's a gift, and you owe me a favour, and I always collect.
          give gld_violet
      "Carry on, Maud."
        gld_maud_lodge: I generally do.
  else
    if aldric_dead
      gld_maud_lodge: I've brought twice the violets. There's twice the wall to cover, this week. Bram won't take them without paying, the great soft thing, so I let him pay and put it in the widows' box on my way out.
    else
      gld_maud_lodge: Violets, dear? I bring them for the wall of names every week. Forty-one little bunches. Bram counts them. I let him think I don't.
    choice
      "A posy. Tuppence."
        if gold >= 2
          gold -2
          give gld_violet
          gld_maud_lodge: Bless you. Put it somewhere you'll forget and find again. That's when they do the most good.
        else
          gld_maud_lodge: Not a penny on you? Dear me. Take it anyway. I've been poor; it's mostly waiting.
          give gld_violet
      "You're at the market too, aren't you?"
        gld_maud_lodge: Corner of the Lanternmarket, forty years. Before that the corner opposite. You'd be amazed what walks past a flower stall. Nobody looks at the flower-seller. They look at the flowers, if I'm lucky.
      "No, thank you."
        gld_maud_lodge: Another day, then. They keep. Not for ever, but what does.

# ================================================================ Ilvanwy

[npc gld_tamsel]
name = Tamsel Rowanwake
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.6
script:
  if !gld_met_tamsel
    set gld_met_tamsel
    gld_tamsel: Be welcome under the bough. I am Tamsel Rowanwake, who keeps this hall. The board is the living branch beside you. We pin notices with thorns. The tree does not mind; I have asked it.
    gld_tamsel: You will find us slow. A Sylvar bounty may hang for a decade before it is thought urgent. The human members find this trying. I find them very loud. We get on.
  elif jars_smashed
    gld_tamsel: My people are weeping in the walkways, and cursing, and remembering where they left things forty years ago. It is terrible. It is the best week this city has had in a century. Thank you.
  elif jars_kept
    gld_tamsel: Some of us chose to stay light. I see them on the bridges, smiling. I do not judge it. I notice only that none of them has taken a bounty since. One needs a grief or two, to want to mend things.
  else
    gld_tamsel: You walk more quietly than last time. The forest has been teaching you. It teaches everyone; mostly it teaches them where the roots are, by the shin.
  run gld_desk

[script gld_work_ilv]
script:
  if q.gld_l01 == 0
    gld_tamsel: You are not of the Lodge. That is easily mended, and humans mend so quickly. One task, completed. Then your name hangs with ours.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_tamsel: The branch is there. Choose a notice. Do mind the thorns; they are the tree's opinion of haste.
  elif q.gld_l01 == 20
    gld_tamsel: It is done? So soon. I had only just stopped thinking about it. Hold out your hand.
    run gld_join_finish
    gld_tamsel: Brass. It will outlast you by some centuries. I mean that as comfort; I am told it does not always arrive as comfort.
  elif q.gld_l04 == 0
    gld_tamsel: There is a bear. She has come out of Harrow Holt, south of the eaves, three times this autumn. She breaks into the trappers' stores, eats nothing, and stands in the wreck looking puzzled. Then she goes home and does it again.
    gld_tamsel: The Mosswater families have posted her dead for a hundred and fifty gold. I have known that bear for sixty years. She used to know me. Take this honey. Find what is wrong before you find your sword.
    give gld_honey
    quest gld_l04 10
  elif q.gld_l04 == 10
    gld_tamsel: Harrow Holt lies south and west, where the Thornwald thins toward the marsh. She dens deep in it. You have the honey?
  elif q.gld_l04 == 20
    if gld_bear_saved
      gld_tamsel: A memory-eater. Riding her like a tick, and sipping. She was not raiding the stores. She was looking for something she could not remember wanting. ... I know many people of whom that is true, this year.
      gld_tamsel: The families shall pay for the pest that was real, and I shall add to it. And I shall take her a comb of honey in the spring and see whether she knows me.
      gold 220
      give bow_4
      give seed_life
      rep lodge 4
      rep wardens 2
    else
      gld_tamsel: She is dead. ... Yes. That was the notice. You have done what was asked by nine frightened families, and I will not call that wrong.
      gld_tamsel: Here is their gold. I find I do not wish to add to it. I had sixty years of that bear. I am the only one who has them now.
      gold 150
      rep lodge 1
    xp 420
    add gld_jobs 1
    quest gld_l04 100
  else
    gld_tamsel: Nothing but what hangs on the branch. If you travel on: Hulda Keelstone keeps the Gravenhold hall, and has never once smiled at me, and sends a carved stone every midwinter. I have forty of them.

[quest gld_l04]
name = The Bear Who Forgot
kind = guild
region = Thornwald
level = 14
stage 10 = A bear from Harrow Holt keeps breaking into trappers' stores and taking nothing. Tamsel gave you honey and asked you to find what is wrong. Harrow Holt lies on the Thornwald's southern eaves, toward the fen; she dens on its second level.
stage 20 = The bear will trouble no one again. Tell Tamsel Rowanwake at the Ilvanwy hall.

[script gld_bear_scene]
script:
  if q.gld_l04 != 10
    end
  * A hollow under a fallen heart-oak. The bear is sitting in it like a person who has come into a room and forgotten why. She looks at you. She looks at her paws. She has done this before.
  * There is something on her shoulder. You see it only because the fur lies wrong: a long snout, a hunched back, and a row of little jars that clink.
  choice
    "Open the honey. Draw her off and get a look at that thing."
      * The bear's nose comes up. For a moment she is all bear: she lumbers to the crock, and the thing on her back, unbalanced, drops off and unfolds.
      take gld_honey
      battle memory_eater jar_thing jar_thing
      if won
        * The jars break. What spills is not liquid: a smell of snow, a cub's weight on a back, the way to a certain stream. The bear lifts her head from the honey and looks at the trees as if somebody had lit them.
        * Then she yawns, enormously, and goes to bed. It is a month past time.
        set gld_bear_saved
        quest gld_l04 20
    "She's the bounty. Finish it."
      battle forgetful_bear
      if won
        * She fights like something that has forgotten how and remembers halfway through. When she falls, a hunched shape leaps from her back and is gone into the bracken, jars clinking, full.
        take gld_honey
        quest gld_l04 20
    "Back away."

[npc gld_dunmore]
name = Dunmore the Trapper
sprite = char.farmer
face = face.folk.farmer.2
script:
  if jars_smashed
    gld_dunmore: Found my way home! Walked straight there. Wife looked at me and said "eleven days, Dunmore" and I said the paths moved and she said they did not move to the alehouse. They did, though.
  else
    gld_dunmore: I live a mile from here. One mile. I've been trying to walk it for eleven days. The paths keep putting me back at this door. Tamsel says the forest is "distracted". I've started paying for the bunk by the week.
    gld_dunmore: Used to be you could ask a Warden. Now you ask a Warden and he points, and then he looks at his own hand like he's not sure whose it is.

[npc gld_ysolt]
name = Ysolt Fernhallow
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
move = wander
script:
  if elowen_joined and !gld_ysolt_elowen
    set gld_ysolt_elowen
    gld_ysolt: Ashbough walks with you. I trained under her, eighty years. She corrected my draw every day for the first twenty. She has not done it lately. I find I would give a great deal to be told my elbow is low.
  elif gld_jobs >= 4
    gld_ysolt: I have read your notches. You complete things. It is a strange human talent, ending; we are not good at it. We let matters fray. You tie them off and cut.
  else
    gld_ysolt: I took a bounty in the year of the long frost. I am still considering how to begin. Do not laugh; the thornling in question is also still there. We nod.

# ================================================================ Gravenhold

[npc gld_hulda]
name = Hulda Keelstone
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if !gld_met_hulda
    set gld_met_hulda
    gld_hulda: STATE YOUR BUSINESS. No, don't; it's a formality, I have to shout it, it's in the charter. Hulda Keelstone, Registrar of Bounties and Small Claims, Gravenhold Lodge. Sit on the stone, not the other stone. The other stone is evidence.
  elif moot_swayed
    gld_hulda: The gates are open and I have had FORTY-SIX new notices in a week. Forty-six! Every one of them someone who wants a thing done and is prepared to put it in writing. I could weep. I have not, it would mark the slate.
  elif brakka_joined
    gld_hulda: You travel with the Ironvow girl. Then you know what it is to be served. Sixty filings against a mountain. I have stamped every one. It is the finest body of hopeless paperwork in the Deepholds and I will hear nothing against it.
  else
    gld_hulda: The Moot has shut the gates. The Lodge's charter says OUR door opens on any who knock. I have pointed out the contradiction in writing. The Moot has replied in writing. We are both very happy.
  run gld_desk

[script gld_work_grv]
script:
  if q.gld_l01 == 0
    gld_hulda: Not a member. Then you want Form One, which is: do one job, and return. There is no Form Two. Humans designed the Lodge. It shows.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_hulda: The board is the slate rack. Take a tile. Do NOT take two tiles. The last man who took two tiles is the subject of a tile.
  elif q.gld_l01 == 20
    gld_hulda: Completed and attested. Hold still. I strike tokens the Graven way: once, and correctly.
    run gld_join_finish
    gld_hulda: That name will read the same in four hundred years. You are welcome. Most of you aren't prepared for that.
  elif q.gld_l05 == 0
    gld_hulda: I have a matter. The surveyor Odda Brightseam was eaten by a troll at the Seventh Sump, last month. Her family claims weregild. From the troll.
    gld_hulda: The law is clear. Weregild is owed by the slayer. Notice must be served on the slayer BY HAND, and the slayer must be alive to receive it. After which, it being a troll and having no purse, the estate may be collected from. You follow.
    gld_hulda: So. Serve this on the troll. Then render it an estate. In that order, or the whole claim fails and I shall have to do it again with another troll.
    give gld_slate
    quest gld_l05 10
  elif q.gld_l05 == 10
    * The Seventh Sump: black water, a smell of old pennies. The troll is pale and blind and turns its head to the sound of your boots. You hold up a slate the size of a door and, feeling the whole weight of the law, read it aloud.
    * The troll listens to the end. Then it eats the slate.
    take gld_slate
    battle deep_troll gravel_imp gravel_imp
    if won
      * Notice served; estate rendered. In the troll's hoard, among goat bones and boots: a surveyor's chain, a measuring rod, and a stamped brass beard-tag on a cord round the troll's own wrist.
      * The tag reads: OWED BY ODDA BRIGHTSEAM TO THE TROLL OF THE SEVENTH SUMP, FOR SAFE PASSAGE: THREE GOATS. A second stamp, later: UNPAID.
      quest gld_l05 20
  elif q.gld_l05 == 20
    gld_hulda: Served and collected. And the estate? Chain, rod... what is that in your hand.
    choice
      "A debt-tag. She owed the troll three goats."
        gld_hulda: ... She had an arrangement. With the troll. And DEFAULTED. Then the troll was a creditor exercising a lien. On her person. That's... that is NOVEL.
        gld_hulda: The weregild stands. The debt also stands. Three goats against a surveyor; I shall have to value both. The family will owe the troll's estate, which is you, about a goat and a half.
        gld_hulda: I am waiving it. But I am CARVING it. This will be cited. "Brightseam v. A Troll." Oh, they will teach this one.
        rep graven 3
        rep lodge 4
        give seed_guard
      "Nothing. Scrap."
        gld_hulda: Hm. You closed your hand like a man closing a book. Very well. The family is paid, the troll is dead, and whatever you are not telling me can go unrecorded. I dislike it. Unrecorded things fester.
        rep lodge 2
    gold 250
    give maul_4
    xp 480
    add gld_jobs 1
    quest gld_l05 100
  else
    gld_hulda: No further matters. The rack has tiles. If you go south, Farid al-Qalam at Zahirat does everything in three copies on PAPER. I have written to tell him it will end in tears. He wrote back three times.

[quest gld_l05]
name = Posthumous Proceedings
kind = guild
region = Deepholds
level = 14
stage 10 = A troll at the Seventh Sump ate a surveyor, and her family wants weregild. By Dvarrin law the notice must be served on the troll by hand while it lives. Ask Hulda for work again to go down to the Sump.
stage 20 = Notice served; estate rendered. Report to Hulda Keelstone at the Gravenhold hall.

[npc gld_grettir]
name = Odd Grettir
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.2
script:
  if q.gld_l05 >= 100
    gld_grettir: "Brightseam v. A Troll." I heard. A creditor troll! Do you know what this does to my slag-crab case? If a troll can hold a lien, a crab can hold a tenancy. I shall have to refile everything. HA! Wonderful.
  elif plume_stone
    gld_grettir: They say the Wyrm woke. They say you were there. Did anyone think to take its statement? No. Nobody ever takes a statement. Last creature of the First Writing and not one word on slate.
  else
    gld_grettir: I am suing a rockfall. Posthumously. It killed my cousin and then, being a rockfall, stopped. The court says it no longer exists as a party. I say it is lying in the tunnel in four hundred pieces, each of them liable.
    gld_grettir: You laugh. The Ironvow girl sues a whole mountain and nobody laughs at HER. Well. They laugh. But from further away.

[npc gld_marta_slate]
name = Brenna Chalkhand
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.4
move = wander
script:
  if moot_swayed
    gld_marta_slate: Open gates. I'd forgotten the smell of weather. It's rude, weather. It just arrives. I went out and stood in it for an hour.
  else
    gld_marta_slate: I carve the tiles for the board. Chalk first, then chisel. I've noticed something. Three times this month I've chalked a notice, turned for the chisel, and the chalk's gone. Not smudged. Gone. And I can't recall what it said.
    gld_marta_slate: So now I cut first and think after. Stone stays. You can argue with a stone but you can't make it un-say.

# ================================================================ Zahirat

[npc gld_farid]
name = Farid al-Qalam
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.2
script:
  if !gld_met_farid
    set gld_met_farid
    gld_farid: Peace, and a cool cup, and a seat out of the sun: these three the Zahirat hall offers every guest, and I offer them to you. In triplicate, if you'll forgive a steward's joke. Farid al-Qalam.
    gld_farid: Everything here is entered three times: one copy for the Lodge, one for the Calligarchy, one for the sand, which the Serrak file somewhere in the dunes and which nobody has ever asked to see. It is the copy I trust most.
  elif library_burned
    gld_farid: I smell it on my own sleeves. Ten thousand scrolls... I have made three copies of every sheet in this hall since the fire. My hand shakes. I keep copying. What else does a man do?
  elif library_saved
    gld_farid: They say a company of foreigners carried water in the Great Library. I have entered it in the day-book. Three copies. I entered it a fourth time for pleasure.
  else
    gld_farid: Welcome back to the shade. You find us in a strange season. The Library coughs, the Calligarch has a new physician, and my third copies come back from the dunes with the corners gone white.
  if q.tom_name >= 10 and !tom_c4
    run tom_clue_farid
  run gld_desk

[script gld_work_zah]
script:
  if q.gld_l01 == 0
    gld_farid: You are not yet on our books. A sorrow, swiftly cured: one bounty, completed. Then I enter you. Three times. You will never have been so thoroughly somewhere.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_farid: The board is there, beneath the lamp. Each notice has two brothers in my cabinet. Take the one; I will console the others.
  elif q.gld_l01 == 20
    gld_farid: Done! And reported, which is the rarer virtue. Permit me.
    run gld_join_finish
    gld_farid: Entered, entered, and entered. Should the world forget you, friend, it will have to do so three times.
  elif q.gld_l06 == 0
    gld_farid: I have a difficulty of an unusual shape. Every notice on my board has three copies. Lately, some have four.
    gld_farid: The fourth is always in my own hand. I did not write it. And the fourth copies are bounties on people. The baker Yusuf: one hundred gold, dead. A water-seller. A child who flies kites near the archive window. No wayfarer has taken one, thank the First Hand. Yet.
    gld_farid: Someone is forging me. It begins in the archive room behind this hall. I am a coward about that room after dark. Will you look?
    quest gld_l06 10
  elif q.gld_l06 == 10
    * The archive: three cabinets, three thousand pigeonholes. In the lamp's edge, a scroll unrolls itself an inch, writes a line down its own length in Farid's hand, and rolls up again, pleased.
    * It is the Lodge's bounty ledger. It has teeth. It has been here for years, eating the odd third copy, and it has learned what a bounty is for.
    battle scroll_mimic scroll_mimic ink_elemental
    if won
      * Among the shreds: a dozen forged notices, never posted. Each names something that annoyed the ledger. A cat. The kite-flying child. A rival scroll in the tax office. And one more: "FARID AL-QALAM, STEWARD. THREE GOLD. DEAD."
      quest gld_l06 20
  elif q.gld_l06 == 20
    gld_farid: The ledger. My own ledger! Nine years I have confided in that scroll. I read it my poetry. ... That may have been the provocation.
    choice
      "It posted one on you. Three gold."
        gld_farid: Three. ... Three gold. In triplicate that is still only nine. I have been valued by my own stationery and found cheap.
        gld_farid: No, no, I am glad you told me. A man should know his price in the eyes of his enemies. I shall frame it. I shall hang it over the desk. Humility, in three copies.
        rep lodge 4
      "It posted them on its rivals. Scroll business."
        gld_farid: Feuding stationery. Well. One hears of it. I am relieved it was nothing personal. I should hate to think I had been disliked by a ledger.
        rep lodge 3
    gold 250
    give knife_4
    give seed_wit
    xp 520
    add gld_jobs 1
    quest gld_l06 100
  else
    gld_farid: The board has what the board has. And if your road bends to the sea, Josune Brack keeps the hall at Port Sable. She styles herself Captain. I have never asked of what. It would be unkind, and she would tell me.

[quest gld_l06]
name = The Fourth Copy
kind = guild
region = Qasreth
level = 15
stage 10 = Forged bounties in Farid's own hand are appearing in the Zahirat hall: bounties on bakers and children. Ask Farid for work again to search the archive room.
stage 20 = The forger is shredded. Tell Farid al-Qalam what it was.

[npc gld_ssethi]
name = Ssethi Nine-Dunes
sprite = char.serrak
face = face.folk.serrak.4
script:
  if saffi_revealed and !gld_ssethi_saffi
    set gld_ssethi_saffi
    gld_ssethi: The Calligarch's blood walks with you. I knew. A Serrak smells a palace: rosewater and being listened to. I said nothing. It was not mine to say.
  elif gld_jobs >= 5
    gld_ssethi: Your name is in the sand copy now. I have seen it. The wind read it and did not change it. That is as near as my people come to praise.
  else
    gld_ssethi: I take the noon bounties. The warm-blooded will not work at noon. They lie in the shade and call it wisdom.
    gld_ssethi: Farid asks where the third copies go. They go to the dune of the season, and are written into it with a stick, and the wind keeps what is true. Lately the wind keeps less. We have noticed. We do not panic. We count.

[npc gld_copyist]
name = Little Hamid
sprite = char.child_m
face = face.folk.child_m.3
move = wander
script:
  if library_burned
    gld_copyist: Master Farid cries when he thinks I'm not looking. So I look somewhere else. That's manners.
  else
    gld_copyist: I do the second copies! Master Farid does the first and the third. I am not allowed to do the third because the third goes to the lizards and must be "without ornament". I ornament. I can't help it. Look, I've given this scorpion a hat.

# ================================================================ Port Sable

[npc gld_josune]
name = "Captain" Josune Brack
sprite = char.sailor
face = face.folk.sailor.6
script:
  if !gld_met_josune
    set gld_met_josune
    gld_josune: Ahoy and belay! Come aboard! Mind the, ah, the low bit. The lintel. The boom. Captain Josune Brack, Port Sable hall, forty years before the mast of this very building.
    gld_josune: Before you ask: no, never had a ship. I get seasick on a wet quay. But a hall wants a captain same as a ship does, and I've never lost a hand overboard yet, which is more than the real ones can say.
  elif has_ship
    gld_josune: You've a SHIP. An actual... with a keel and the... Listen. Don't tell me what she's like. I'll only want one. Tell me she leaks.
  elif nib_joined
    gld_josune: That's the frog who had my watch. No, let him keep it; it's never been right, and he looks so pleased.
  else
    gld_josune: Back in port! Stow your gear, splice the, the main thing. Sit down. There's chowder. It's mostly weather, but it's hot.
  run gld_desk

[script gld_work_psb]
script:
  if q.gld_l01 == 0
    gld_josune: Not signed on? Then it's one voyage before the articles: one job off the board, there and back. Then you're crew.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_josune: Board's on the, er, starboard wall. The right. The one with the board on.
  elif q.gld_l01 == 20
    gld_josune: Home and dry! Hold out your fist, I'll strike your token. I do it with a marlinspike. I don't know what else a marlinspike's for and I'm too old to ask.
    run gld_join_finish
    gld_josune: Welcome aboard. That's not a figure of speech. Well, it is. But I mean it like it isn't.
  elif q.gld_l07 == 0
    gld_josune: Harbourmoot business, and I don't like it. Lantern Rock's been dark, you'll know that. Since it went, there's been a light on Gallows Head instead. A fire, lit every night. Three boats have followed it onto the Teeth.
    gld_josune: The Moot says wrecker. Four hundred gold for his head or his hands. And wreckers I'd hang myself. But a wrecker strips the wreck. Nobody's touched these. The cargo's still washing in.
    gld_josune: Go up Gallows Head tonight and see who's keeping a fire and why. Then come and tell me before you tell the Moot.
    quest gld_l07 10
  elif q.gld_l07 == 10
    * Gallows Head, after dark. A driftwood fire in an iron basket, and under the cliff, things hauling themselves out of the surf toward it, anchors dragging. An old man with a boat-hook is keeping them off the path, badly.
    battle wreck_ghoul wreck_ghoul brine_hag
    if won
      * He lowers the boat-hook. His eyes are milk-white; he is looking a yard to your left. Round his neck, on a thong: a Lodge token, worn smooth as a sea-pebble.
      "Old man": Is the light showing? I can't see it now. I can feel it. Lantern Rock's out, and the boats have to come home by something.
      "Old man": Tobiah Crane. Port Sable hall, till my eyes went. Josune gave me a pension and a chair. I didn't want a chair. ... Is it showing true? I set it by the feel of the wind on Gallows Head.
      * It is showing beautifully. On the wrong headland. Gallows Head is a mile south of the channel, and the Teeth are between.
      quest gld_l07 20
  elif q.gld_l07 == 20
    gld_josune: Tobiah. Oh, Tobiah, you daft blind old... He's on my WALL. He taught me to strike a token. Three boats.
    gld_josune: The Moot wants a wrecker. If I give them Tobiah they'll hang a man for trying to be a lighthouse.
    choice
      "Tell the Moot there's no wrecker. I moved his fire to the north head myself."
        gld_josune: You moved the... With him? He let you? ... And it shows true from there. Then there's a light on the channel tonight for the first time since the Rock went dark, and a blind man keeping it, and three crews I'll have to look in the eye.
        gld_josune: I'll tell the Moot the Lodge has the matter in hand. I'll tell the crews the truth. They can decide if they'd rather have an apology or a lighthouse. I know which I'd take.
        set gld_tobiah_light
        gold 250
        give storm_ward
        rep lodge 5
      "Three boats. The law's the law. Give them his name."
        gld_josune: ... Aye. Three boats. And there's widows who'll want a name, and they've a right to one. I'll take him in myself. He'll come if it's me. I'll not have him fetched.
        gld_josune: Here's the Moot's four hundred. Take it out of my sight.
        gold 400
        rep lodge 1
        rep flag -2
      "Your wall, your man. You decide."
        gld_josune: No. No, you don't get to hand it back, I sent you so I'd not be the only one who knew. ... Fine. We move the fire. We tell the crews. And I visit him Sundays with a compass and a very loud voice.
        set gld_tobiah_light
        gold 250
        rep lodge 3
    give bow_6
    xp 900
    add gld_jobs 1
    quest gld_l07 100
  else
    if gld_tobiah_light
      gld_josune: Tobiah's light was showing true last night. I checked. I check every night. From the window; I'm not going up there, it's a cliff.
    else
      gld_josune: Nothing special on the manifest. Board's fresh. If you're bound for the fen, Mudge keeps the Puddlewick hall. Wonderful steward. Eats the paperwork, mind, when the flies are thin.

[quest gld_l07]
name = The Wrecker's Light
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = A false light on Gallows Head has drawn three boats onto the rocks, yet nobody strips the wrecks. Ask Josune for work again to climb the Head after dark.
stage 20 = The "wrecker" is Tobiah Crane, a blind old wayfarer trying to be a lighthouse on the wrong headland. Tell Josune Brack.

[npc gld_oyster]
name = Oyster Crabb
sprite = char.pirate
face = face.folk.pirate.1
script:
  if plume_tides
    gld_oyster: The Admiral lost her figurehead to a lamplighter. It's all over the quay. She's telling it herself, and making herself sound worse than you did. That's how you know she liked you.
  elif gld_tobiah_light
    gld_oyster: Came in by the north head light last night, sweet as a nut. Blind Tobiah's fire. First time I've been steered right by a man who can't see since my wedding.
  else
    gld_oyster: I sailed under the Blotted Flag eleven years and I'll tell you what piracy is: it's fishing, but the fish argue. I joined the Lodge for the quiet.
    gld_oyster: Josune's never been to sea and she's the best captain I've served. Never once said "it'll blow over". They all say that. Then it blows over, right enough. Over you.

[npc gld_netta]
name = Netta Shoal
sprite = char.villager_f
face = face.folk.villager_f.4
move = wander
script:
  if dele_dead
    gld_netta: The motley one's dead? The one with the grin? Good. He stood on Fish Quay one morning and looked at my stall and said "stet", and laughed, and walked on. I've not slept right since. What if he'd said the other thing?
  elif has_ship
    gld_netta: You'll want a pilot for the Teeth. Don't take one who says he knows them. Take one who says nobody does.
  else
    gld_netta: I mend nets for the hall and I take the small bounties: rats, gulls, husbands. Not to harm! Just to find. They go missing off this quay like buttons.
    gld_netta: Used to be you'd find them drunk. Now sometimes you find a wet place on the boards and a wife who says she never married.

# ================================================================ Puddlewick

[npc gld_mudge]
name = Mudge
sprite = char.murkin_a
face = face.folk.murkin_a.4
script:
  if !gld_met_mudge
    set gld_met_mudge
    gld_mudge: A big-foot in Mudge's hall! Mind the floor; it is only mostly floor. Mudge is steward here, which means Mudge keeps the board dry, the bunks damp, and the accounts in Mudge's head, where the flies cannot get them.
    gld_mudge: Mudge once kept them on paper. Then came a hungry spring. It is a sore subject.
  elif plume_dusk
    gld_mudge: The monks let you read the moon's own book, Mudge hears. Mudge will not ask what it said. Mudge asked a monk once what his own page said. The monk said "short, and damp, and well liked." Mudge has been insufferable ever since.
  elif nib_joined
    gld_mudge: Is that NIB? Greatest Jumper of the Lower Lilies? He owes this hall for nine suppers and a window. ... No, no. Let him be. A frog who sings that song eats free in Mudge's hall. Mudge does not know why Mudge decided that. It felt owed.
  else
    gld_mudge: The big-foot returns, and has not sunk! Mudge is impressed. Mudge has lost three tax collectors that way. "Lost."
  run gld_desk

[script gld_work_pdw]
script:
  if q.gld_l01 == 0
    gld_mudge: Not on Mudge's books? Easy. One job, there and back, and Mudge punches a token. Mudge has a very small hammer for it. It was a tooth-hammer. Do not ask whose.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_mudge: The board is the reed screen. The notices are lily pads. Take a fresh one; the old ones curl, and then they say different things.
  elif q.gld_l01 == 20
    gld_mudge: Done and back! Hold still. Mudge will try to spell it. Big-foot names are all middle.
    run gld_join_finish
    gld_mudge: There! Mudge has spelled it the way it sounds when shouted across water. It is better that way.
  elif q.gld_l08 == 0
    gld_mudge: Now. Business. A hydra has moved into the Eel Meres and is eating the herds, and sometimes the herders. The Council posted a bounty. The Council, in its wisdom, wrote: "two hundred gold PER HEAD."
    gld_mudge: Per head! Of a hydra! Mudge told them. Mudge said, do you know what a hydra does when struck? They said, dies. Mudge said, eventually.
    gld_mudge: So go and kill it, and count carefully, and bring Mudge the number. Mudge will enjoy the Council meeting very much.
    quest gld_l08 10
  elif q.gld_l08 == 10
    * The Eel Meres at dusk: black water, floating pens torn open. Three heads rise out of the lilies and regard you from three directions with one opinion.
    battle mire_hydra leech_swarm leech_swarm
    if won
      * You count the heads as they fell: three, then five, then one that grew while you were counting. Seven, to be fair to the Council. Eight, to be fair to you.
      * The last and largest neck has a lump in it. It moves. You open it with some care, and a Murkin eel-herd climbs out, grey from crown to toe, looks at the water, and does not seem to know what it is.
      quest gld_l08 20
  elif q.gld_l08 == 20
    gld_mudge: EIGHT? Eight heads! Sixteen hundred gold! Oh, the Council will squeak. Mudge will read them their own notice, slowly, in the big voice.
    gld_mudge: ... And one of ours, you say. Swallowed whole and come out grey. That will be Dabbet, who herded the east pens. He has a wife on Second Stilt. She has not asked after him. Mudge wondered at that. Now Mudge does not wonder.
    choice
      "Take him home. She may not know him. He should still be home."
        gld_mudge: Mudge thinks so too. A stranger at the table is still at the table. And sometimes, Mudge has seen it, they sit long enough and the hands remember what the head has lost. Stirring a pot. That sort of thing.
        set gld_dabbet_home
        rep lodge 4
      "Let him go to the wisps. They're his people now."
        gld_mudge: The lights on the water. Yes. They are all somebody's Dabbet. He will not be lonely, which is more than his wife will be, not knowing what she lacks. ... Mudge will take her a fish now and then. No reason. Mudge will say it is a tax rebate.
        rep lodge 3
    gld_mudge: The Council paid for four heads and called it generous. Mudge took the rest out of their biscuit fund while they argued. Here.
    gold 800
    give light_6
    give seed_haste
    xp 1000
    add gld_jobs 1
    quest gld_l08 100
  else
    if gld_dabbet_home
      gld_mudge: Dabbet mended a net yesterday. Did not know his own name; knew the knot. His wife watched him the whole time with her mouth open. Mudge is not saying anything. Mudge is just saying.
    else
      gld_mudge: Nothing but the pads on the screen. And far north, Mudge hears, a hall at the end of everything, kept by a woman called Annic who writes one letter a year to every steward. Hers get shorter.

[quest gld_l08]
name = A Head for Figures
kind = guild
region = Gloamfen
level = 23
stage 10 = A hydra is eating the eel herds, and the Puddlewick Council has unwisely offered a bounty per head. Ask Mudge for work again to go out to the Eel Meres.
stage 20 = Eight heads, and a grey Murkin cut out of the last. Bring the count to Mudge.

[npc gld_plip]
name = Plip
sprite = char.murkin_b
face = face.folk.murkin_b.4
move = wander
script:
  if gld_dabbet_home
    gld_plip: Dabbet's home! He does not know Plip. Plip told him the joke about the heron and he laughed in the right place, though. The joke remembers him even if he does not remember the joke.
  elif nib_joined
    gld_plip: Plip jumped against Nib once. Plip won! Then Plip looked for the prize purse and it was gone and so was Nib. So who won, really? Plip has thought about this for six years.
  else
    gld_plip: Plip took the heron bounty. The heron took Plip. Up to the knee! Plip counts it a draw. Mudge counts it "medical".
    gld_plip: The wisps come closer to the hall at night now. They hover by the board. Plip thinks they are trying to read it. Plip thinks they used to know how.

[npc gld_sedge]
name = Auntie Sedge
sprite = char.murkin_a
face = face.folk.murkin_a.0
script:
  if knows_asterane
    gld_sedge: You have the look of one who has been told a thing too big to carry in the mouth. Sedge will not ask. Sit. Have a fly. No? More for Sedge.
  else
    gld_sedge: Sedge cooks for the hall. Sedge has cooked for this hall since it was three planks and an argument. Every wayfarer who ever hung a token here, Sedge can tell you what they would not eat.
    gld_sedge: There are forty-one bowls on Sedge's shelf and forty in the book. Sedge washes the odd one every night anyway. A bowl does not get washed for no one.

# ================================================================ Lastlight

[npc gld_annic]
name = Annic Varr
sprite = char.guard
face = face.folk.guard.4
script:
  if !gld_met_annic
    set gld_met_annic
    gld_annic: Shut the door. Heat's rationed. ... Annic Varr. This is the last hall. North of that wall there's no board, no hook, and no bounty, because there's nobody left to post one.
    gld_annic: I had nineteen on my wall when I took the stewardship. I have four. Don't tell me you're sorry. Tell me you can shoot.
  elif knows_origin
    gld_annic: You've been up to the monastery. You came down with a different walk. I don't ask what the monks tell people. I've seen what it does to the ones who ask.
  elif allies >= 3
    gld_annic: There are banners on the south road. Banners. Sylvar, Dvarrin, I don't know what else. I'd stopped believing in the south. I'd started thinking we'd made it up to keep warm.
  else
    gld_annic: Still here. Both of us. That's the news.
  run gld_desk

[script gld_work_lst]
script:
  if q.gld_l01 == 0
    gld_annic: Not Lodge? You came to the end of the world before you joined? ... One job. Same rule here as anywhere. I don't bend it; it's most of what's holding the roof up.
    run gld_join_begin
  elif q.gld_l01 == 10
    gld_annic: Board's there. One notice. I rewrite it when it's done. Saves pins.
  elif q.gld_l01 == 20
    gld_annic: Done. Good. Hand.
    run gld_join_finish
    gld_annic: Five on my wall. Don't make me turn it round.
  elif q.gld_l09 == 0
    gld_annic: There's one more. It isn't on the board because it's nine years old and I'm ashamed of it.
    gld_annic: In 1190 this hall had a daughter-house. A hut, a board, six hooks, at a village called Sorrel's End, a day north. The first notice ever pinned there said: "Something is eating the edge of the village. Come and look." Somebody from the south came and looked. Then there was no Sorrel's End.
    gld_annic: The hut's still there. I've seen it from the ridge: a dark square in the white. The board's inside. I want it. I want every notice on it. If they're blank I want them blank. They're ours.
    quest gld_l09 10
  elif q.gld_l09 == 10
    * A day north. The white is not snow; snow has a surface. In the middle of it, a hut that has been forgotten by everything except its own nails. Things without shapes are standing round it the way people stand round a well.
    battle white_thing pale_stalker blank_elemental noflee
    if won
      * Inside: six hooks, six tokens, every one rubbed smooth. And the board. A dozen notices, all blank, all pinned with care. You take them down one by one and they weigh nothing at all.
      * The oldest has a single mark the white could not lift: where a wayfarer's thumb, inky, pressed the corner flat before pinning it.
      quest gld_l09 20
  elif q.gld_l09 == 20
    * Annic lays the blank notices out on the table like a hand of cards. She looks at them for a long time.
    gld_annic: Twelve jobs. Nobody will ever know what. A lost goat. A wolf. A "come and look." And somebody took each one, and went.
    gld_annic: I'm pinning them up. All twelve. Under mine. If anyone asks, they're bounties that are still open.
    choice
      "They are still open."
        gld_annic: ... Yes. That's what I meant. Thank you for hearing it.
      "What's the pay on a blank notice?"
        gld_annic: Whatever's in the box. Same as mine. That was a joke, wasn't it? I'm out of practice. It was a good one. I'll laugh later, when it's warmer.
      "Then the Lodge still stands at Sorrel's End."
        gld_annic: On paper. Blank paper. I'll take it.
    gold 1500
    give heavy_9
    give seed_guard
    give seed_will
    xp 6000
    rep lodge 6
    add gld_jobs 1
    quest gld_l09 100
  else
    gld_annic: That's all there is. The board, the wall, the fire. When this is over I'm going south to see a tree. I've a list of which ones.

[quest gld_l09]
name = The Last Notice
kind = guild
region = The Pale
level = 40
stage 10 = The Lodge once had a hut at Sorrel's End, a village the Pale swallowed in 1190. Annic wants its board brought home, blank or not. Ask her for work again to walk north into the white.
stage 20 = You have the twelve blank notices of Sorrel's End. Bring them to Annic Varr.

[npc gld_garrick]
name = Garrick Thole
sprite = char.knight
face = face.folk.knight.1
script:
  if tom_c6
    gld_garrick: That pack on the peg. I've hung my cloak next to it nine winters. You know I've never once thought "whose is that"? I thought it. Just now. First time. It's like finding a room in your own house.
  elif allies >= 3
    gld_garrick: I counted the fires on the south road last night. Lost count. Haven't lost count of anything good in years.
  else
    gld_garrick: I'm one of the four. Don't learn the other names yet. I don't mean it unkindly. Annic learned nineteen.
    gld_garrick: You want to know what the white is like? It isn't like anything. That's the whole trouble. You come back and you've nothing to tell.

[npc gld_wynn]
name = Wynn
sprite = char.child_f
face = face.folk.child_f.3
move = wander
script:
  if mari_joined and !gld_wynn_mari
    set gld_wynn_mari
    gld_wynn: Your friend's see-through. I can see the fire through her. She said "good evening, small person" and curtsied. Nobody's ever curtsied at me. I did one back. I fell over.
  else
    gld_wynn: I'm not a wayfarer. I'm too little. I do the lamp. Annic says the lamp is the most important job in the hall and I say then why is it mine and she says because you're the one who'll still be here.
    gld_wynn: You do lamps too. Annic said. She said a lamplighter came all the way from the south. Is it true you have to trim the wick straight or the light tells lies?

# ================================================================ the tenth job: the Barrow King

[script gld_barrow_offer]
script:
  * Bram goes to the board. He does not look for the notice; he reaches through forty years of paper with the oak hand and brings out a sheet gone brown as a leaf. The hand that wrote it was young and in a hurry.
  gld_bram: "The monks of Saint Aumra's hear a voice under the Downs at night, reading aloud. It reads names. The names are of people still living. Ten gold. Come and look."
  gld_bram: Thirty-one years ago. I wrote that out fair for the abbot myself, and then I took it, with five others. Hask. Dunn. The Merrow twins. A boy called Wick who'd had his token nine days.
  gld_bram: There's a king under there, older than Caldermark, who would not be read. You know the monks' teaching: Morrow reads each life once, to the end, and shelves it. He shut his book. He has kept it shut all this time, and to stay a story he needs lines. So he takes them. Names off stones. Tokens off the dead.
  gld_bram: I came out. I left the hand holding the door, and the door shut on it, and I have never been able to decide if that was courage or the opposite.
  choice
    "Then we'll go and get your people's tokens."
      gld_bram: You'll go. I'd be a hindrance; I'd stop at every corner we lost someone at. But I'll tell you the corners.
    "Ten gold. You drive a hard bargain."
      gld_bram: Ha. ... Ha! Thirty-one years and nobody's made me laugh about it. I'll make it eleven.
    "You should have closed this notice long ago."
      gld_bram: I should. Every steward in the Lodge has told me. A notice stays up until it's done or until nobody's left who cares. I've been very careful, {wren}, to stay left.
  gld_bram: The King's Barrow is on the north edge of the Downs, a morning from the old kings' graves. Four levels down. He's at the bottom on a chair made of other people's things. Bring strong company. Bring a lamp you trust.
  quest gld_l10 10
  if gld_barrow_early
    * You say nothing. You open your pack on his desk instead.
    quest gld_l10 20
    run gld_barrow_talk

[script gld_barrow_talk]
script:
  if q.gld_l10 == 10
    gld_bram: First level: the letters come at you. Don't read them. Second: Dunn fell at the stair. Third: Hask held the knights there so we could run. She was laughing. Fourth... the door. You'll see where the door was.
  else
    * You lay them on the desk. Five tokens, green with barrow-damp, and a sixth thing, small and dark: the fingers of a right hand, mummified, still curled as if round the edge of a door.
    * Bram looks at the hand first. Then he puts it in his pocket, like a man putting away a glove he had thought lost, and does not mention it again.
    gld_bram: Hask. Eleven notches... she'd say twelve; the twelfth was disputed. Dunn. Merrow, and Merrow. And Wick. Nine days. He hadn't even a notch.
    * He turns five hooks face-out, one at a time. It takes him a while. Nobody in the hall is talking.
    gld_bram: There. They've come home. That's the promise. It took me thirty-one years and somebody else's legs, but nobody said the promise had to be prompt.
    gld_bram: Take this. I had it made up years ago, for whoever. Five tokens, struck fresh, and a sixth in oak, for the fool who lived. They'll walk with you. They were good company. Hask will have opinions.
    give gld_company_token
    give sword_6
    give seed_might
    give seed_life
    gold 1011
    xp 2400
    rep lodge 15
    add gld_jobs 1
    set gld_barrow_done
    quest gld_l10 100
    gld_bram: And the ten gold. Eleven. I said eleven. ... The rest is thirty-one years of my pay I never knew what to do with. Don't argue. Arithmetic.
    * He takes the brown notice, reads it once more, and puts it on the spike with the others. Done, witnessed, paid.

[quest gld_l10]
name = The Oldest Notice
kind = guild
region = Caldermark
level = 24
stage 10 = Thirty-one years ago Bram Oakhand's company went under the Downs after a king who would not be read to the end. Five tokens never came home. The King's Barrow lies on the north edge of the Barrowdowns; he sits on its fourth level.
stage 20 = The Barrow King is read to the end. Bring the five tokens home to Bram Oakhand at the Highcalder hall.

[script gld_barrow_rub]
script:
  * Under your charcoal the wall gives up a line of old-kingdom script, and under that, a later hand, scratched with a knife:
  * "EDRIC, KING, WHO WOULD NOT HEAR THE LAST PAGE." And below: "Dunn fell here. He was singing. Tell the Lodge he had the tune right. B.O."

[script gld_barrow_rub2]
script:
  * The rubbing brings up a tally: hundreds of names in a hundred hands, each one crossed through and written again larger, as if by someone practising a signature that was not theirs.
  * At the bottom, fresh enough to smudge: "ANSEL VOSS". Not yet crossed through.

[script gld_barrow_king]
script:
  if q.gld_l10 >= 20 or gld_barrow_done or gld_barrow_early
    end
  * The fourth level is one room. In it, a throne built of grave-goods: shields, cradles, wedding cups, a child's shoe. And tokens. Hundreds, hung in strings like onions. The thing on the throne is reading from them aloud, slowly, as you might read a list of your own virtues.
  "The Barrow King": ...Hask, who laughed. Dunn, who sang. Voss, who was careful, once too seldom...
  "The Barrow King": Ah. Feet. Living ones. Come closer; let me see what you are called. I collect.
  * The hollow eyes turn to you, and narrow, and for the first time in a thousand years the voice loses its place.
  "The Barrow King": There is nothing written on you. I look, and there is the place where a name goes, and it is BARE. How do you bear it? How are you not screaming?
  choice
    "It's quiet. You might like it."
      "The Barrow King": Quiet. I was offered quiet. The Reader came with her closed eye and her patient hands and said: one more page, Edric, and then rest. I have seen how stories end. I was IN one.
    "I light lamps. Names were never my department."
      "The Barrow King": A lamplighter. They sent a lamplighter to end a king. Well. It was a goose-girl who ended my father. The small trades are always the dangerous ones.
    "I'm here for five tokens. Then you may do as you like."
      "The Barrow King": Five. You would take five lines from me. Do you know how thin I am? I am read aloud from other men's names. Take five and there is a hole in me the wind would find.
  if q.gld_l10 == 0
    * You do not know yet whose tokens those are. But somebody will be counting hooks tonight.
  "The Barrow King": No. I think I shall read you instead. A blank page is worth a great deal to a man who has run out of margin.
  battle barrow_king palimpsest_knight palimpsest_knight noflee
  if won
    * The crown rolls. The strings of tokens fall and scatter like dropped coin. What is left on the throne is very small, and tired, and holding a book it will not open.
    "The Barrow King": ...It was only one page. I looked ahead, you see. I should not have looked. It said: "and he was mourned for a season, and then the barley came in."
    "The Barrow King": That was all. The barley came in. I could not bear to be followed by barley.
    choice
      "It's a good ending. Barley means somebody ate."
        "The Barrow King": ...Somebody ate. Yes. I had not read it that way. Nine hundred years and I never once... Read it to me. I cannot. My eyes are other men's.
        * You open the book at the last page and read him the one line. He listens the way the hall listens when Bram counts hooks. By the word "barley" there is nobody on the throne.
      "You stole a thousand endings to dodge your own. Read it."
        "The Barrow King": Hard. Hard and fair. Like the goose-girl. Very well. Hold the lamp.
        * He opens the book himself. It takes all the strength he has. He reads one line, moving his lips, and by the word "barley" there is nobody on the throne.
      "(Say nothing. Hold the lamp for him.)"
        * You hold the lamp. After a time he opens the book, because there is light to read by and it would be rude not to. One line. By the word "barley" there is nobody on the throne.
    fx light
    * Among the fallen tokens you find five that are warm: HASK. DUNN. MERROW. MERROW. WICK. And in the angle of the door-frame, where it has been for thirty-one years, a small dark thing still gripping the stone.
    give gld_barrow_crown
    if q.gld_l10 == 0
      * Somebody at the Lodge in Highcalder will know these names. Ask the Lodgemaster for work until he tells you about the oldest notice on the board.
      set gld_barrow_early
    else
      quest gld_l10 20
