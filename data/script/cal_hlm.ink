# Quire 0: The Blank Morning. Hollowmere, its people, and the beginning of the game.

[quest mq00]
name = The Blank Morning
kind = main
region = Tamsin Vale
level = 1
stage 10 = Find Osric. He is trimming the lamps on the green, east along the lane.
stage 20 = Osric is short of oil. Fetch a can from Marta's store, next door to home.
stage 30 = Light the three lamps on the green. Stand in front of each one.
stage 40 = All three lamps burn. Tell Osric.
stage 50 = A quillboar is in the miller's garden, beside the mill on the south lane. Chase it out.
stage 60 = Edda wants a bucket of water from the well on the green, for the trampled beans.
stage 70 = The well has turned white. Tobin Reed's cottage has vanished, and nobody remembers him. Tell Osric.
stage 80 = Osric has gone home. Follow him, and don't talk to anyone about Tobin.
stage 90 = Nobody in Hollowmere remembers Osric Vane. Take his letter and leave by the mill road, east, for Highcalder.

[quest hlm_sow]
name = The Old Sow
kind = side
region = Tamsin Vale
level = 4
stage 10 = The boar in Edda's garden has a mother, and she lives in the copse south of the mill road. Edda has wanted her gone for six years. She is a great deal more than a boar.
stage 20 = The Old Sow is dead and her farrow driven east over the stream. Tell Edda at the mill.
stage 30 = The Old Sow is dead. Her piglets are still in the copse, and you left them there. Tell Edda at the mill... something.

[quest hlm_button]
name = Sixty Years of Water
kind = side
region = Tamsin Vale
level = 1
stage 10 = A dog called Button sits at a white square of ground beside the well and will not come away. Nobody knows whose he is. Find someone in Hollowmere who will take him in: Marta keeps a cat, and Pip has always wanted a dog.

# ------------------------------------------------------------------ the beginning

[script start]
script:
  title "Inksaga" "The Palimpsest Crown"
  * Long ago, six gods found a pen and used it to write the world.
  * They did not like the first world, so they erased it. They were afraid of the second, and erased that too.
  * But erased things are not gone. They are still there, on the other side of the page.
  * This is the third world. For a long time nobody tried to erase it.
  * Now it is the spring of 1199. In the north, whole villages have vanished and left only white ground. Nobody can remember their names.
  * In the south, in a village called Hollowmere, a lamplighter's apprentice has overslept.
  name wren
  set chapter 0
  warp hlm_home A
  title "Quire Nought" "The Blank Morning"
  * It is late. The sun is already up.
  * Osric's bed is empty and the kettle is still warm. There is bread, cheese and a note on the table.
  "The note": {wren}, I've gone to see to the lamps on the green. I knocked twice. Eat something, then come and help. Osric.
  "The note": P.S. Don't eat ALL of it.
  * You are {wren}, nineteen years old. Osric Vane, the lamplighter of Hollowmere, found you as a baby and raised you. You are his apprentice.
  * (Tap where you want to walk. Tap a person to talk. The page keys work too: forward to continue, back for the menu.)
  quest mq00 10
  save

[script hlm_cupboard_look]
script:
  if osric_taken
    * The oil cupboard. The door hangs open. One can is gone, and the coil of wick you used to sleep on as a child is exactly where it always was.
  else
    * The oil cupboard. Nineteen years ago Osric opened it for a pint of lamp oil and found a baby asleep on a coil of wick. He says you didn't even wake. He says it was the last time you were no trouble.

[script hlm_chair]
script:
  if osric_taken
    * Osric's stool. There is a groove worn in the floor where he tipped it back. Jessamy Fenner says the house has always had one stool too many.
  elif q.mq00 == 80
    * Osric's stool. He is not sitting on it. He is standing, which is worse.
  else
    * Osric's stool. He tips it back on two legs to think, and has fallen off it twice in your memory. He says the floor moved.

# ------------------------------------------------------------------ Osric

[npc hlm_osric]
name = Osric
sprite = char.osric
face = face.osric
script:
  if q.mq00 == 80
    run hlm_evening
  elif q.mq00 <= 10
    hlm_osric: And lo, the dead arise. Good afternoon, {wren}.
    choice
      "It's barely nine."
        hlm_osric: It is barely ten, and I have trimmed two wicks, argued with one Reeve, and been bitten by a hen. A full morning.
      "You could have woken me."
        hlm_osric: I could have woken the mill. You I only knocked for. Twice. And a verse of "The Carter's Daughter".
      "Sorry, Osric."
        hlm_osric: Don't be sorry, be useful. Sorry lights no lamps.
    hlm_osric: Now. The three on the green want filling before dusk and I am a can short. Marta has it put by. Next door to home, you can't miss it, you've only lived beside it nineteen years.
    hlm_osric: Tell her it goes on the slate. Tell her the slate is a noble institution.
    quest mq00 20
  elif q.mq00 == 20
    if has hlm_lamp_oil
      run hlm_osric_oil
    else
      hlm_osric: Oil, {wren}. From Marta. It will not come to you; I have tried that method with a great many things.
  elif q.mq00 == 30
    hlm_osric: One stroke up, one stroke down. A caret: the mark a scribe makes when he's left something out and means to put it in. Which is all a lamp is. Go on. Stand square in front of each.
    if hlm_lamps >= 1
      hlm_osric: That one's burning true. I can tell from here; it's the only skill I have.
  elif q.mq00 == 40
    run hlm_osric_boar
  elif q.mq00 == 50
    hlm_osric: The mill, {wren}. South down the lane, the garden with the fence that Edda keeps meaning to mend. Follow the swearing.
  elif q.mq00 == 60
    hlm_osric: Water for Edda's beans? Then you want Tobin. He'll make you wait while he tells you the well's whole pedigree. Sixty years he's drawn it and he has an anecdote for each.
  elif q.mq00 == 70
    run hlm_osric_tobin
  else
    hlm_osric: Home, {wren}. Now.

[script hlm_osric_oil]
script:
  hlm_osric: There's my can. Did she mention the slate?
  choice
    "She said the slate is longer than the lane."
      hlm_osric: It's a short lane. She exaggerates.
    "She wants paying by midsummer."
      hlm_osric: Which midsummer? No, don't ask her. She'll say.
    "She was kind about it."
      hlm_osric: She always is. That's how she gets you.
  hlm_osric: Right. You know the work. Fill the font, pinch the wick, and wake it with Kindle.
  hlm_osric: We test every one by daylight. A lamp that won't light at noon won't light at dusk, and dusk is when somebody's grandmother is walking home.
  * (Your first spell is Kindle. In a fight, draw its glyph over an enemy with your finger: one stroke up, one stroke down, like a roof. For the lamps, just stand in front of them.)
  take hlm_lamp_oil
  quest mq00 30

[script hlm_lamp1]
script:
  if q.mq00 == 30 and !hlm_lamp1
    * The north-west lamp. You fill the font to the line, pinch the wick between finger and thumb, and draw the caret in the air: up, and down.
    fx flash
    * It takes at once. A small flame, the colour of butter. Kindle is the only glyph you know, and you know it the way you know your own boots.
    set hlm_lamp1
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The lamp is burning. Nobody is looking at it.
  elif osric_taken
    * The north-west lamp. Trimmed, filled, and burning true. Somebody did that. You know exactly who.
  elif hlm_lamp1
    * Burning true.
  else
    * The north-west lamp of the green. Iron post, horn panes, a brass font that wants filling.

[script hlm_lamp2]
script:
  if q.mq00 == 30 and !hlm_lamp2
    * The north-east lamp, the one that leans. Osric says it leans toward the well to hear the gossip. You fill it, pinch the wick, and draw the caret: up, and down.
    fx flash
    * The flame stands up straight even if the post does not.
    set hlm_lamp2
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The leaning lamp is burning. Its light stops short of the place where the oak was, as if it would rather not.
  elif osric_taken
    * The leaning lamp. It leans toward the well. There is nothing at the well to hear.
  elif hlm_lamp2
    * Burning true, and leaning.
  else
    * The north-east lamp. It has leaned toward the well for as long as you can remember.

[script hlm_lamp3]
script:
  if q.mq00 == 30 and !hlm_lamp3
    * The south lamp, by the lane. Somebody has scratched a heart on the post and somebody else has scratched it out. You fill it, pinch the wick, and draw the caret: up, and down.
    fx flash
    * Lit. You notice your hand is steadier doing this than doing anything else.
    set hlm_lamp3
    add hlm_lamps 1
    run hlm_lamp_count
  elif hlm_night
    * The lamp by the lane is burning.
  elif osric_taken
    * The south lamp. The heart on the post is scratched out. You wonder, now, who else has been scratched out of things, and when, and whether anyone noticed.
  elif hlm_lamp3
    * Burning true.
  else
    * The south lamp of the green, by the lane.

[script hlm_lamp_count]
script:
  if hlm_lamps >= 3
    * That is all three. From across the green Osric raises a hand without turning round. He always knows.
    quest mq00 40
  elif hlm_lamps == 2
    * Two burning. One to go.
  else
    * One burning. Two to go.

[script hlm_osric_boar]
script:
  hlm_osric: Three for three. I have known magisters of the Lamplit Order who could set fire to a river and couldn't do that without singeing a sleeve.
  choice
    "You've known magisters?"
      hlm_osric: I've known all sorts. I once knew a man who could whistle through his ear. Don't change the subject, I was praising you.
    "It's only Kindle."
      hlm_osric: "Only." It is the first thing anyone ever wrote, {wren}. Somebody stood in the dark and thought: there is something missing here. And put it in.
    "Can I learn another?"
      hlm_osric: When you're thirty and dull. Glyphs are like geese. One is useful and a flock is a problem.
  * From the south, beyond the lane: a crash, a squeal, and a woman's voice saying a word you are not supposed to know.
  hlm_osric: Ah. That will be Edda's garden, and that will be the quillboar again. It likes her beans. She does not like it.
  hlm_osric: Go and see it off before she takes the peel to it and gets a faceful of quills. You've your knife. And you've Kindle, if it won't listen to reason.
  hlm_osric: In a fight you draw the caret on the thing itself. Small and neat. It costs you a little Ink each time, so don't write it an essay.
  quest mq00 50

[script hlm_garden]
script:
  if q.mq00 == 50
    * The bean-rows are flat. In the middle of them, rooting happily, is a quillboar: a pig the size of a hearth-rug, bristling with goose-quills, each one tipped black.
    hlm_miller: Don't just look at it! It's had the early peas and it's starting on the late ones!
    * (Your first fight. Draw a line across a foe to cut with the knife. Draw a caret, a little roof, to cast Kindle. Or use the menu: it does the same. The page keys: forward repeats your last order.)
    battle quillboar nolose
    if won
      * The quillboar decides that beans are not worth this, and goes through the fence where there was not previously a gap.
      xp 12
    else
      * The quillboar knocks you flat, stands on you for a thoughtful moment, and then is hit very hard with a baker's peel. It leaves through the fence.
      hlm_miller: There. Between us we managed. Mostly me.
      heal
    hlm_miller: Six years I've grown beans in this garden and six years that family of bristles has eaten them. That was the young one. The mother's in the copse, south of the road, and she's the size of my oven.
    hlm_miller: Never mind her now. Look at this. All trampled. They'll want water or they'll want burying.
    hlm_miller: Run up to the well for me, {wren}, there's a love. A bucket'll do it.
    quest mq00 60
    quest hlm_sow 10
  elif q.mq00 < 50
    * Edda Millward's garden. Peas, beans, and a fence with a hole in it at about the height of a pig.
  else
    * The garden. The beans are coming back. Beans do.

# ------------------------------------------------------------------ the well

[script hlm_tobin_door]
script:
  if q.mq00 < 60
    * Tobin Reed's cottage. The door is on the latch. He will be at the well; he is always at the well. There is a second bucket by the step in case the first one has a bad day.
  else
    * Tobin Reed's door.

[script hlm_well]
script:
  if q.mq00 == 60
    * The well on the green. You let the bucket down, and it comes up heavier than it should.
    * The water is white.
    * Not cloudy. Not chalky. White, the way a page is white. It does not show your face. You tip it out and the grass where it lands goes pale and stays pale.
    * Tobin Reed is not at the well. Tobin Reed is always at the well. You look across to his cottage to call him.
    fx blank
    tile hlm_village 28,11 %
    tile hlm_village 29,11 %
    tile hlm_village 30,11 %
    tile hlm_village 28,12 %
    tile hlm_village 29,12 %
    tile hlm_village 30,12 %
    * There is no cottage. There is a square of white ground, about the size a cottage would be, with a dog sitting at the edge of it.
    * You walked past that door this morning. You are certain you did.
    hlm_ames: Mind where you're tipping that, dear. Has the chalk got into it again? It does that.
    choice
      "Goody Ames. Where's Tobin?"
        hlm_ames: Who, dear?
      "Where is Tobin Reed's house?"
        hlm_ames: Whose, dear?
      "What happened to the cottage?"
        hlm_ames: What cottage is that, dear?
    choice
      "Tobin Reed. The well-keeper."
        hlm_ames: The well-keeper? We've never had one, dear. It's a well. It keeps itself.
      "The old man who's drawn this well for sixty years!"
        hlm_ames: Sixty years! I'd remember a thing like that. I'm only sixty-two myself.
    hlm_ames: You've gone a funny colour. Sit down a minute. That patch has always been bare, nothing takes on it. My mother used to say so.
    * She is not lying. That is the worst of it. She is looking at you kindly, and trying to remember, and there is nothing there to find.
    * The dog whines, once, at the white ground.
    quest mq00 70
  elif q.mq00 > 60 and !osric_taken
    * The well. The water is white. The bucket Tobin kept for best is hanging on its nail, and nobody will be able to tell you whose it is.
  elif osric_taken
    * The well on the green. White water. The Reeve has had a board put over it and is calling it "the chalk".
  else
    * The well on the green. Sweet water, forty feet down, and Tobin Reed to tell you about every foot.

[script hlm_osric_tobin]
script:
  hlm_osric: That was a long bucket. Did Tobin get as far as the drought of '71?
  choice
    "Osric. The well's gone white."
      hlm_osric: White how?
    "Tobin's gone. His house is gone."
      hlm_osric: Gone where? He's not left the green since...
    "Nobody knows who Tobin is."
      hlm_osric: Don't be daft, everybody knows who...
  * You tell him. The water. The white square. Goody Ames, kindly, with nothing behind her eyes.
  * Osric goes very still. You have seen him still before: on a ladder, in a wind, with a lit taper. Not like this.
  hlm_osric: You remember him.
  choice
    "Of course I remember him."
      hlm_osric: No. Not "of course". Nothing about this is of course.
    "Don't you?"
      hlm_osric: I do. I have reasons. You shouldn't have any.
    "Everybody should!"
      hlm_osric: Everybody should. Nobody will. By supper I'd not have, without a trick or two I learned somewhere I don't talk about.
  hlm_osric: {wren}, listen to me carefully. You remember him.
  hlm_osric: I had hoped to be dead of something ordinary before this conversation.
  * He looks at the Moot Oak, at the three lamps, at the white patch by the well. He looks at them the way he looks at a lamp he is about to leave for the night.
  hlm_osric: Go home. Don't run; walk, as if you'd been sent for the ladder. Speak to nobody about Tobin, not a word, not a face. I'll finish here and follow.
  hlm_osric: And {wren}. Whatever I've told you over the years about being found in a cupboard...
  hlm_osric: It was all true. That's the trouble. Go on.
  quest mq00 80

# ------------------------------------------------------------------ the evening

[script hlm_evening]
script:
  * Osric comes in at dusk, bars the door, unbars it, and bars it again.
  * He does not sit. He goes to the oil cupboard and takes out, from behind the last can, a square of oilcloth folded small.
  hlm_osric: That knife on your belt. I gave it you when you were twelve and told you it was a quill-knife for trimming wicks.
  hlm_osric: It is a quill-knife. I didn't say whose quill.
  hlm_osric: It was in the cupboard with you. Wrapped in this. I took the wrapping off because of what's written on it, and I gave you the knife because it was already yours and I am a poor liar over the long haul.
  * He unfolds the oilcloth on the table. Inside, in ink gone brown, there is a seal: an open book with a lamp above it. And one line in a hand that presses too hard.
  "The oilcloth": Keep it warm.
  choice
    "Keep what warm? The knife?"
      hlm_osric: That's what I asked myself for nineteen years. I've decided it didn't mean the knife.
    "That's the Athenaeum's seal."
      hlm_osric: Now how would a lamplighter's apprentice know... no. No, I taught you that. I've been a worse keeper of secrets than I thought.
    "Who left me there?"
      hlm_osric: I don't know. That is the truth, {wren}, and it's the only part I'm glad of.
  hlm_osric: I was a magister of the Lamplit Order once. Don't look like that. I was not a good one; I asked what things were for.
  hlm_osric: There's a sickness on the world. Things go. A well, a man, a village. And when they go, they go out of everyone's head as well, so that nobody even grieves. The Order calls it the Fading. I called it something else, and they asked me to leave.
  hlm_osric: It isn't a sickness. A sickness doesn't choose. Somebody is doing it, with a knife, the way you'd scrape a word off vellum. And I have known for a long time that there are people who'd very much like to meet anyone the knife doesn't work on.
  choice
    "People like who?"
      hlm_osric: They call themselves the Order of the Clean Page. Everyone else who's met them calls them Redactors, in the short while before they stop calling them anything.
    "The knife doesn't work on me?"
      hlm_osric: You remembered Tobin. There's a name for what you are, and I'll not say it in this house at night. Hesper will tell you. She'll do it better; she always did.
    "You should have told me."
      hlm_osric: I should. I kept meaning to do it on a day when you weren't happy. You were inconsiderate enough not to give me one.
  * He takes down pen and paper and writes for some minutes, standing, in the careful hand he uses for the Reeve's notices. He seals it with a drop of lamp-wax and his thumb.
  hlm_osric: This goes to Archmagister Hesper Lune, at the Athenaeum, in Highcalder. Into her hand, not a porter's. If I...
  * Outside, on the mill road, a dog begins to bark. It is Button. It stops, in the middle of a bark, like a candle pinched.
  * Then the lamps on the green, which you lit yourself this morning, go out one after another: north-west, north-east, south. Not blown. Unlit. As if they had not been lit.
  hlm_osric: ...Ah. So not tomorrow, then.
  hlm_osric: Stay behind me. If I say run, you take the mill road and you do not stop for me, or the Reeve, or the house afire. Do you understand?
  choice
    "I'm not leaving you."
      hlm_osric: You are, if I say. It's the last order of your apprenticeship and I'll have it obeyed.
    "I light lamps. This is a little outside my duties."
      hlm_osric: Mine too. We'll complain to the Reeve in the morning.
    "Who's out there?"
      hlm_osric: The people I mentioned. They're punctual, I'll give them that.
  * He takes his lantern from its hook and lights it with a caret so quick you barely see his hand move.
  set hlm_night
  fx dark
  warp hlm_village N
  * The green, at night. No lamps but Osric's.
  * They are standing under the Moot Oak as if they had always been there: grey robes, and where faces should be, smooth white masks with nothing on them. No eyes. No mouth. A blank.
  * In front of them a thin man in motley, half black, half white, is walking up and down the row of cottages with a quill as long as a scythe, tapping each door as he passes.
  hlm_dele: Stet... stet... stet. Oh, stet, I suppose. Dull little place. Hardly a comma out of true.
  hlm_dele: And HERE they are. The lamplighter, and the lamplighter's little omission. Good evening! We knocked at the old gentleman by the well, but he was out. He's very out.
  hlm_osric_night: You'll leave this village be. There's nothing here for you.
  hlm_dele: There's a knife here for me. A funny little knife that isn't in the inventory. And there is whoever remembered. Somebody remembered, lamplighter. We felt it. Like a snag in silk.
  hlm_dele: It can't have been you. You've got a trick; I can smell the trick. Was it the sprat?
  choice
    "It was me. Leave him alone."
      hlm_dele: Honest! How fresh. We shall have that out of you directly.
    "I've never seen you before in my life."
      hlm_dele: No, and isn't that a treat for you. Savour it.
    "What did you do to Tobin Reed?"
      hlm_dele: SAID the name! Oh, it said the name. Did you hear, brothers? Clear as print.
  hlm_dele: Now, to show willing. So that we understand each other. Something this place would miss...
  * He turns on his heel, considering the green like a man choosing a cake.
  hlm_dele: Stet, stet, stet... no.
  hlm_dele: Dele.
  * He draws one line in the air with the great quill.
  fx blank
  tile hlm_village 24,5 %
  tile hlm_village 25,5 %
  tile hlm_village 24,6 %
  tile hlm_village 25,6 %
  * The Moot Oak is not there.
  * No crash. No splinter. Four hundred years of oak, the bench round it, the notch where the Reeves cut their tally: a white place on the green, and already it is hard to say what stood in it.
  hlm_dele: There. Tidy. Take the sprat, take the knife. The old one may watch.
  * A mask steps out of the row. It has a pumice-stone knife in its hand, and it does not hurry.
  * (This fight is beyond you. Do what you can.)
  battle redactor_acolyte noflee nolose
  if won
    * It goes down. You do not know how. The knife in your hand is warm, and for a moment there was a line on the air where you cut that was not Kindle and was not anything Osric ever taught you.
    hlm_dele: Oh! Oh, it BITES. Brothers, did you see? It struck one of ours and he stayed struck. That is not in the rules. I adore it. All of you, now.
    xp 60
  else
    * You are on your back on the grass. The pumice knife comes down across you, a line from shoulder to hip...
    fx blank
    * ...and nothing happens. The mask tilts. It tries again, patiently, like a clerk with a bad pen.
    hlm_dele: Well, strike it OUT. ...What do you mean, it won't strike? Everything strikes. Let me see. Out of the way.
    heal
  * Osric steps between. He puts his lantern down on the lane, very gently, the way he taught you to put a lantern down.
  hlm_osric_night: Jester. You know what I was. You can smell it, you said.
  hlm_dele: A magister, once. A middling one. Third chair, was it? Fourth?
  hlm_osric_night: Sixth. And I only ever learned one glyph properly.
  * He writes it. It is not a caret. It begins like one, and then it goes on, stroke after stroke, a whole line of them joined up, a hedge of small roofs from one side of the lane to the other. Every stroke takes light.
  * The lane is full of fire, and it is not burning anything. It is simply there, and the masks cannot find the way through it, because it is a sentence, and it says: no.
  hlm_osric_night: {wren}. The letter's in your coat; I put it there while you were arguing. The mill road. Go.
  choice
    "Osric..."
      hlm_osric_night: I know. Me too. Go.
    "Come with me!"
      hlm_osric_night: Somebody has to hold the end of the line, and it's my line. Go on. You're letting the heat out.
    "I'll come back for you."
      hlm_osric_night: See that you eat on the way. I mean it. You go strange when you don't eat.
  hlm_dele: Oh, this is touching. This is the good part. Lamplighter! You've a trick against forgetting. I can see it on you, inside the cuff. You've written yourself a little note.
  hlm_dele: That's for remembering. It does nothing at all for being remembered.
  hlm_osric_night: I know that too. I've had twenty years to think about it. {wren}: the lamps on the green want doing at dusk, whoever's here to...
  hlm_dele: Dele.
  fx blank
  * The sentence of fire goes out all at once, like a line struck through.
  * Osric's lantern is standing in the lane where he put it down. Then it falls over, because there is no hand near it, and there never was.
  fx dark
  * You run. You don't remember choosing to. Behind you a thin voice is saying, quite cheerfully: "Find it. It can't be struck, but it can certainly be found."
  * They do not find you. They walk straight past the oil cupboard, twice. You are very small in there, on a coil of wick, with a dented lantern in your arms. You have done this before.
  set hlm_night 0
  set osric_taken
  give hlm_lantern
  give cal_osric_letter
  time 600
  warp hlm_home A
  fx light
  * Morning. The house is as it was. One bed slept in. One stool. One cup on the shelf.
  * You go out, and Jessamy Fenner wishes you good morning and asks who you'll get to hold the ladder, now you've the round to yourself, as you always have.
  * Nobody in Hollowmere has ever heard of Osric Vane. The Reeve is standing on the green looking at a white patch, trying to recall what he was going to say about it.
  * You have a quill-knife, a lantern with a dent in it, and a letter in his hand. Highcalder is east, by the mill road.
  quest mq00 90
  save

[npc hlm_osric_night]
name = Osric
sprite = char.osric
face = face.osric
script:
  hlm_osric_night: Behind me, {wren}.

[npc hlm_dele]
name = Mister Dele
sprite = char.dele
face = face.dele
script:
  hlm_dele: Stet.

[npc hlm_acolyte]
name = Redactor
sprite = char.redactor
face = face.folk.redactor.0
script:
  * A white mask with nothing on it. It does not look at you. It does not need to.

# ------------------------------------------------------------------ leaving

[script hlm_leave]
script:
  if !osric_taken
    if q.mq00 >= 80
      * Not that way. He said home, and he said walk.
    else
      * The mill road, east to Brindleford and the world. Osric would skin you. There is a day's work on the green.
    warp hlm_village K
  elif q.mq00 < 100
    * The mill road. You have never been further down it than the third milestone.
    * You look back once. Smoke from the Fenners' chimney. The mill-wheel turning. Three lamps on the green, unlit, with nobody to see to them.
    choice
      "Go back and light them, first. For him."
        * You go back. Fill, pinch, caret: up, and down. Three small flames in broad daylight, for nobody. It takes a quarter of an hour, and it is the only funeral he gets.
        set hlm_lit_for_osric
        xp 30
      "Go. He said not to stop."
        * You don't stop. He said not to. It was the last order of your apprenticeship.
    * Past the third milestone the road is exactly the same as before it. That seems wrong.
    quest mq00 100
    xp 40
    set chapter 1
    title "Quire One" "The King's Peace"
    * The Tamsin Vale opens eastward into Caldermark: green downs, hedgerows, old roads. A day's walk on, where the Brindle crosses the High Road, is the market town of Brindleford.
    * (On the open road, creatures keep to the grass. The road itself is safe. Your map marks the places you know.)
    quest mq01 10
    save

# ------------------------------------------------------------------ the village

[npc hlm_marta]
name = Marta Lowe
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.mq00 == 20 and hlm_got_oil
    hlm_marta: Go on, he'll be standing on that green tapping his foot. And tell him: THIS midsummer.
  elif q.mq00 == 20
    hlm_marta: {wren}! I had a wager with the cat about what hour you'd surface. The cat's won again.
    hlm_marta: Osric's oil. There. Tell him the slate is now longer than the lane, and I want it settled by midsummer, and I mean this midsummer.
    give hlm_lamp_oil
    set hlm_got_oil
    hlm_marta: And take a heel of bread, you look like a wet week. No, that's not on the slate. That's on me.
    give travel_bread
  elif hlm_button_ask == 1 and !hlm_button_home
    run hlm_button_marta
  elif osric_taken
    hlm_marta: Morning, {wren}. Lamp oil? I've a slate here with nineteen years of oil on it and for the life of me I can't read whose name is at the top. The chalk's gone funny.
    hlm_marta: Well, you're the lamplighter, so it'll be yours. Don't look so stricken, I'll not press. What can I get you?
    shop hlm_store
  else
    hlm_marta: What'll it be? I've bread, I've tinctures for cuts, and I've an antidote that works on everything except my husband's cooking.
    shop hlm_store

[npc hlm_cat]
name = Marta's Cat
sprite = char.cat
face = face.folk.cat.3
script:
  * The cat regards you as it regards all customers: as a draught.

[npc hlm_miller]
name = Edda Millward
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if q.hlm_sow == 20
    hlm_miller: Dead? The Old Sow? And the litter gone east over the water?
    hlm_miller: Six years. Six YEARS of beans. Here. No, take it. That's bean money; I've been saving it against the day.
    gold 80
    hlm_miller: And you look half killed. Sit. There's a loaf just out.
    heal
    quest hlm_sow 100
    xp 80
  elif q.hlm_sow == 30
    hlm_miller: Dead? The Old Sow? Then that's an end of... why are you looking at your boots, {wren}?
    choice
      "She had piglets. I left them."
        hlm_miller: You left them. In the copse. To grow up into four more of her.
        hlm_miller: ...Pip's been feeding one through the fence since Candlemas, hasn't he. Don't answer. I know my own son.
        hlm_miller: Half the bean money, then. For half a job. And you can tell the lad he's mending that fence himself.
        gold 40
        set hlm_piglets_spared
      "It's done. That's all."
        hlm_miller: Hm. That's a boot-looker's answer. But she's dead, and I'll not argue with dead.
        gold 60
    quest hlm_sow 100
    xp 80
  elif q.mq00 == 50
    hlm_miller: In the GARDEN, {wren}, not out here! Go and frighten it! Wave something!
  elif q.mq00 == 60
    hlm_miller: The well, love. One bucket. Tobin'll draw it for you if you let him talk.
  elif q.mq00 == 70 or q.mq00 == 80
    hlm_miller: Where's my bucket got to? ...What's the matter with you? Tobin who? Is that one of the Netherby lot?
  elif osric_taken
    hlm_miller: {wren}. You're off somewhere; you've a road look. Highcalder? Well. Somebody ought to go and tell them their chalk's getting into our well.
    hlm_miller: You'll want to eat on the way. You go strange when you don't eat. ...Now who used to say that?
  else
    hlm_miller: Morning, {wren}. If you see a pig with feathers, tell it I've a peel with its name on.

[npc hlm_miller_man]
name = Wat Millward
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if osric_taken
    hlm_miller_man: There's a white place on the green this morning. Reeve says it's lime. I've handled lime all my life. Lime doesn't sit like that.
  else
    hlm_miller_man: She grinds, I carry, the lad eats. It's a sound arrangement. Mind the trap by the stair; the cellar's got rats in it the size of loaves.
    hlm_miller_man: If you fancy sixpence, there's worse ways to earn it than going down there with a stick.

[npc hlm_garrick]
name = Old Garrick
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if osric_taken
    hlm_garrick: I was telling the lad about the big oak on the green. Planted before the Reeves kept count.
    hlm_garrick: Lad says, what oak, Grandda. And I went to point at it. ...I must have been thinking of Netherby's.
  else
    hlm_garrick: I've heard that wheel turn every day for eighty years. When it stops, I shall know I'm dead, and I'll thank you not to tell me sooner.

[npc hlm_pip]
name = Pip
sprite = char.child_m
face = face.folk.child_m.1
move = wander
script:
  if hlm_button_ask == 1 and !hlm_button_home
    run hlm_button_pip
  elif hlm_button_home == 2
    hlm_pip: He sleeps on my feet! Mam says he's to sleep in the mill and I say yes, Mam, and then he sleeps on my feet.
  elif hlm_piglets_spared
    hlm_pip: You never told Mam which one's mine. It's the one with the white quill. He's called Bishop.
  elif osric_taken
    hlm_pip: {wren}, there's a dog by the well that won't play. I threw a stick and he just looked at the white bit.
  elif q.mq00 >= 70
    hlm_pip: Goody Ames says you were shouting. Were you shouting? I wasn't allowed to come and see.
  elif q.mq00 == 30
    hlm_pip: Do the fire thing! Do it on the lamp! Osric says I can learn it when I'm tall, and I'm nearly tall.
  else
    hlm_pip: Mam says there's a pig with quills and if I go near it I'll be a pincushion. What's a pincushion?

[npc hlm_ames]
name = Goody Ames
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if osric_taken
    hlm_ames: You look peaky, dear. You've the round to do all by yourself, that's what it is. You want an apprentice. Every lamplighter's had one. ...Haven't they?
  elif q.mq00 >= 70
    hlm_ames: I've been thinking about your well-keeper, dear, to oblige you. I can't make him come. It's like feeling for a step that isn't there.
  else
    hlm_ames: Tobin's gone in for his pipe, dear, he'll not be a moment. He was telling me about the drought of '71 and I let him, at my age you take your excitements where you find them.

[npc hlm_reeve]
name = Reeve Aldous Thackeray
sprite = char.elder_m
face = face.folk.elder_m.1
script:
  if osric_taken
    hlm_reeve: {wren}. Good. You're a sensible young person. Look at this patch and tell me what I'm looking at.
    choice
      "The Moot Oak stood there."
        hlm_reeve: A moot oak. Yes, a village ought to have one. We hold the Moot... we hold it in the Moot House. Because we've no oak. I am almost sure that is the reason.
      "A white patch, Reeve."
        hlm_reeve: A white patch. Thank you. That's what I had. I shall minute it as "a white patch".
      "Something that was taken."
        hlm_reeve: Taken? Nothing's missing. I counted. That's the queer part. I counted everything twice and it all came right, and I still feel as if I've been robbed.
    hlm_reeve: I've a tally-knife in my pocket and no notion what I was going to cut.
  elif q.mq00 >= 70
    hlm_reeve: I hear you've been upsetting Goody Ames with a tale about a well-keeper. The parish has never paid a well-keeper. I'd have the receipts.
  else
    hlm_reeve: Four hundred years this oak's stood, and every Reeve has cut his tally in it. That notch is mine. That one's my father's. Osric says the lamps lean to hear me lecture. Osric may mind his wicks.

[npc hlm_fenner_field]
name = Tam Fenner
sprite = char.farmer
face = face.folk.farmer.1
script:
  if osric_taken
    hlm_fenner_field: Three lamps on the green and none lit last night. First time I can call to mind. Not blaming you, {wren}. One pair of hands.
    hlm_fenner_field: Funny. I'd have sworn it took two to carry that ladder.
  elif q.mq00 >= 70
    hlm_fenner_field: Don't know any Reed. There was Reeds at Netherby. Come to that, I don't know that there's a Netherby. Where'd I get Netherby from?
  else
    hlm_fenner_field: Barley's up a hand. If the quillboar keeps to Edda's side of the lane I'll call it a good year. Don't tell Edda I said so.

[npc hlm_jess]
name = Jessamy Fenner
sprite = char.villager_f
face = face.folk.villager_f.2
script:
  if osric_taken
    hlm_jess: You'll be going away, then. I can see it. Who'll do the lamps? No, never mind, we'll manage, we managed before... before...
    hlm_jess: Here. For the road. Don't argue with me, {wren}, I've a baby and no patience.
    if !hlm_jess_gift
      give tincture 2
      set hlm_jess_gift
  else
    hlm_jess: Shh! She's just gone down. If you wake her I'll have you minding her till harvest.

[npc hlm_wynn]
name = Wynn
sprite = char.child_f
face = face.folk.child_f.3
script:
  if osric_taken
    hlm_wynn: I drew the green for Mam. She says I've put a tree in that isn't there. I said it IS there, it's in the drawing.
  else
    hlm_wynn: I'm not to talk because of the baby. I'm whispering. This is whispering.

[npc hlm_pell]
name = Widow Pell
sprite = char.elder_f
face = face.folk.elder_f.3
script:
  if osric_taken
    hlm_pell: I set two cups out this morning. I've been a widow eleven years and I set two cups. One for me, and one for whoever it is brings my lamp-oil up of a Thursday and stops for a gossip.
    hlm_pell: It's not you. You're a dear, but you don't gossip. Now who is it?
  elif q.mq00 >= 70
    hlm_pell: They say the well's gone to milk. In my mother's day that meant a death. But then in my mother's day everything meant a death; it saved time.
  else
    hlm_pell: Tell Osric the slate's not the only thing he owes on. He promised me a game of nine-men's-morris in March, and it is now very much not March.

[npc hlm_cat_pell]
name = Mouser
sprite = char.cat
face = face.folk.cat.0
script:
  * A tabby asleep in the one patch of sun. It opens an eye, files you under "not food", and closes it.

[npc hlm_clerk]
name = Dunstan Wick
sprite = char.scholar
face = face.folk.scholar.3
script:
  if osric_taken
    hlm_clerk: The parish roll is short this morning. Not torn. Short. Two lines where the vellum's gone white, clean as the day it was scraped.
    hlm_clerk: I've a lamplighter entered, name of {wren}, apprenticed to... and then white. You can't be apprenticed to nobody. It's irregular.
    hlm_clerk: I shall write "self-taught" and hope the Bishop's man never audits.
  else
    hlm_clerk: Births, deaths, strays, and who owes the parish for the ford. Eighty-one souls on the roll. I check it every quarter-day. A clerk who doesn't count is only a man with a pen.

[npc hlm_gaffer]
name = Gaffer Tull
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if osric_taken
    hlm_gaffer: Dreamed of fire in the lane last night. A whole hedge of it, and a man saying no. Woke up crying, and I couldn't have told you who for.
  else
    hlm_gaffer: I come in for the warm. The Reeve says the Moot House isn't for sitting in. I say what's a house for.

[npc hlm_hen]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
move = wander
script:
  * The hen that bit Osric. It shows no remorse.

# ------------------------------------------------------------------ Button

[npc hlm_button]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  if !osric_taken
    if q.mq00 >= 70
      * Tobin's dog. He is sitting exactly where the doorstep was. He looks at you, and then at the white ground, and then at you, as if you might explain.
    else
      * Button, Tobin Reed's dog, guarding the step. He thumps his tail twice: once for you, and once on account.
  elif q.hlm_button == 0
    * The dog is still there. He has not moved since yesterday. There is a brass tag on his collar: BUTTON, and on the back a place worn smooth where another name was.
    * Nobody feeds a dog that belongs to no one. He will sit here until he is a white patch too.
    choice
      "Come on, Button. He's not coming back."
        * He hears his name and his tail moves, once. He does not get up.
      "I remember him too."
        * You sit down beside him for a while. It is the only conversation about Tobin Reed that anyone in Hollowmere will have today.
    quest hlm_button 10
    set hlm_button_ask
  else
    * Button will not leave the white square on his own account. Somebody will have to want him.

[script hlm_button_marta]
script:
  hlm_marta: The dog by the well? Whose is he?
  choice
    "Nobody's. That's the trouble."
      hlm_marta: Nobody's dog doesn't wear a collar. Somebody's been careless.
    "He belonged to the well-keeper."
      hlm_marta: We've never... no. I'm not going to say it. You've a look on you this morning that says don't.
  hlm_marta: I don't keep dogs. The cat doesn't hold with them.
  hlm_marta: ...He'd keep the rats off the flour. And he'd be sat by the door, where there's company. Is he a sitter?
  choice
    "He's the best sitter in the Vale."
      hlm_marta: Then fetch him in. If the cat objects, the cat may take it up with me.
      * It takes a heel of bread, and patience. But Button comes away from the white square, looking back twice, and lies down inside Marta's door with his nose on the step.
      set hlm_button_home 1
      run hlm_button_done
    "Let me ask Pip first."
      hlm_marta: The miller's boy? He'd love the beast to death. Well. I'm here if Edda says no, and Edda will say no.

[script hlm_button_pip]
script:
  hlm_pip: The sad dog? Can I have him? CAN I? I'd call him... what's he called?
  choice
    "Button."
      hlm_pip: Button! That's a good name. That's what I was going to say.
    "He'll tell you, if you're patient."
      hlm_pip: I'm very patient. I've been patient since breakfast.
  hlm_pip: Mam says no dogs. But Mam says no to everything first and then it's different after.
  choice
    "Then he's yours. Go slow with him. He's lost someone."
      hlm_pip: I'll go slow. I can go slow. Who's he lost?
      * You tell Pip a little about an old man at a well. Pip listens with his whole face. He will not remember Tobin Reed; but he will remember that the dog had somebody, and that is more than the rest of Hollowmere has.
      set hlm_button_home 2
      run hlm_button_done
    "Let me think about it."
      hlm_pip: That's what Mam says when it's no.

[script hlm_button_done]
script:
  * Before he goes, you unbuckle the old collar. Button lets you. On the back of the tag, where the name was, the brass is worn perfectly smooth, as if a thumb had rubbed it every day for years.
  give hlm_button_collar
  quest hlm_button 100
  xp 40
  rep monks 1

[npc hlm_button_store]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  * Button lies inside Marta's door with his nose on the step, watching the lane. The cat watches Button. It is a kind of peace.

[npc hlm_button_pip]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  * Button is being taught to shake hands by someone who keeps forgetting which hand. He bears it. Now and then he looks toward the well.

# ------------------------------------------------------------------ the copse

[script hlm_copse]
script:
  if q.hlm_sow == 10
    * The copse south of the mill road. The undergrowth is trodden into a tunnel at the height of a very large pig. The trunks on either side are scored, and the scores are black with ink.
    choice
      "Go in."
        * She is waiting in the clearing: the Old Sow, scarred like a butcher's block, her quills long as spears. She has been eating Edda's beans for six years and has thrived on it.
        * (She is far stronger than the young boar. There is no shame in running; and none in coming back with a friend.)
        battle quillboar_sow
        if won
          * The Old Sow goes down like a shed falling. The copse is very quiet.
          give hlm_sow_tusk
          * Then, from under the brambles: four piglets, striped, with quills still soft as down. One has a single white quill. They look at you without any idea what you are.
          choice
            "Drive them off east, over the stream."
              * You clap and shout and they scatter eastward, squealing, across the ford and into somebody else's beans. It is the sensible thing. It does not feel like much.
              quest hlm_sow 20
            "Leave them. They've done nothing yet."
              * You leave them under the brambles. The one with the white quill follows you a few steps, as if it had been fed by hand, and then thinks better of it.
              quest hlm_sow 30
        else
          * You get out of the copse faster than you went in. Behind you something large settles back down, satisfied.
      "Not today."
        * Not today.
  elif q.hlm_sow >= 20
    * The copse is quiet. The scored trunks are already healing over.
  else
    * A copse of hazel and thorn. Something has trodden a tunnel into it. Something wide.

# ------------------------------------------------------------------ rubbings

[script hlm_rub_grave]
script:
  * Under the lichen, cut small on the back of a headstone where the mason thought nobody would look:
  "The stone": HERE LIES WHAT WE COULD REMEMBER OF HER.
  * The date is two hundred years gone. The Fading is not as new as the Order says.
  if !hlm_rub_grave_done
    xp 15
    set hlm_rub_grave_done

[script hlm_rub_roll]
script:
  * You rub a thumb of charcoal over the bare place on the wall where a notice-board once hung. Pale letters come up through the limewash, a list in an old hand:
  "The wall": KEPERS OF THE WELLE. Jno Reed. Wm Reed. Tobias Reed the elder. Tob...
  * The last line stops, not worn away but cut off square, as if with a rule.
  if !hlm_rub_roll_done
    xp 15
    set hlm_rub_roll_done

[script hlm_rub_cellar]
script:
  * Scratched into the cellar wall behind the flour bins, by a child, long ago, with a nail:
  "The wall": OSRIC IS A BIG LIAR HE SAID RATS CANT COUNT
  * Under it, in a different and much neater hand: "They can't. But they can read. Go to bed, {wren}."
  if osric_taken
    * It is still here. He is still written here. You stand and look at it for some time.
  if !hlm_rub_cellar_done
    xp 20
    set hlm_rub_cellar_done
