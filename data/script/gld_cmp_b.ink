# Companion quests, second half: Brakka (Counter-argument), Nib (Forty Houses), Mari (The Sincere Dog).

# ================================================================ BRAKKA: Counter-argument

[quest cmp_suit]
name = Counter-argument
kind = companion
region = Deepholds
level = 16
stage 10 = Brakka has taken Mount Brannoch to court sixty times, and the mountain has never answered. She needs her sixty-first claim stamped. Speak to Brakka in the Gravenhold Lodge hall.
stage 20 = The claim must be read out at the place where the rocks fell, in front of a witness who is not a Dvarrin. Gallery Nine is in the Brannoch foothills, east of Cinderfoot. Go there with Brakka in the party.
stage 30 = The mountain has answered. To settle the case, speak to Brakka in the Gravenhold Lodge hall.

[npc cmp_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  if q.cmp_suit == 0
    * Brakka is sitting at a table, cutting tiny letters into a stone slab. Her maul, Counter-argument, leans against her chair.
    cmp_brakka: DON'T jog me! I'm on the first line. "Sixty-first filing. Ironvow against Mount Brannoch, a mountain." HA! I'm taking it to court. Sixty-one times now! They said I'd give up at ten.
    cmp_brakka: It's the first law on the Wall. "THE MOUNTAIN SHALL BEAR THE HOLD, AND THE HOLD SHALL KEEP THE MOUNTAIN." That's a promise from both sides! And sixty years ago, in Gallery Nine, the mountain fell on twelve miners and their leader.
    cmp_brakka: Their leader was Hilde Ironvow. My mam. I made my maul the winter after, and named it Counter-argument. It's for when the mountain finally tells me why it did it.
    cmp_brakka: But here's the problem. The mountain never answers. So I need a witness to swear I asked it properly. It can't be a Dvarrin, because we all LIVE in the mountain. It has to be someone who can't be bribed, or scared, or made to forget.
    choice
      "Nobody can make me forget. I'll be your witness."
        cmp_brakka: HA! That's what I said! "The lamplighter can't be made to forget," I said. Grettir says that's bending the law. I say it IS the law!
      "You're taking a mountain to court. With a rock."
        cmp_brakka: I've done it sixty times, and I did it PROPERLY. We write our court papers on rock. It's not my fault it's a mountain.
      "Thirteen people died. It should answer for that."
        cmp_brakka: ... Aye. It should. Thank you.
    cmp_brakka: Right. First we need the stamp. Hulda Keelstone at the Gravenhold hall has stamped every one of my claims, and she's never smiled once. Meet me there.
    quest cmp_suit 10
  elif q.cmp_suit == 10
    if gld_hall == 4
      run cmp_suit_stamp
    else
      cmp_brakka: Go to the Gravenhold hall, to Hulda's desk. You don't need to bring anything. I've got the slab ready.
  elif q.cmp_suit == 20
    cmp_brakka: Gallery Nine is in the foothills, east of Cinderfoot. The Moot sealed the tunnel, but I open it again every year. Take me with you, lamplighter. I have to read the claim myself.
  elif q.cmp_suit == 30
    if gld_hall == 4
      run cmp_suit_end
    else
      cmp_brakka: It's not settled till it's stamped! We need the Gravenhold hall. I've carved both halves. Now Hulda has to stamp them and you have to sign. Hurry up! I've never been this close to finishing!
  elif gld_hall == 4
    if moot_swayed
      cmp_brakka: Uncle opened the gates. He won't say I was right, but he said I "had a point". From him, that's a hug! I'm having it carved.
    else
      cmp_brakka: Home! Smell that? Coal and hot iron! And listen to them all arguing. I love it here.
  elif gld_hall == 1
    cmp_brakka: Everything in this hall is made of WOOD. The benches, the beams, even the wall with the hooks! One spark, lamplighter, and it all goes up. I haven't slept.
  elif gld_hall == 3
    cmp_brakka: This hall is in a TREE. When the wind blows, the FLOOR moves! I'm staying in this corner. Wake me when we're back on solid rock.
  elif gld_hall == 6
    cmp_brakka: I've been looking at the sea. It doesn't DO anything. And don't talk to me about fishing. That's not a sport, it's waiting.
  elif gld_hall == 7
    cmp_brakka: The steward says the floor's "mostly floor". I'm heavy. So I stand on this plank and nobody else does.
  elif gld_hall == 8
    cmp_brakka: Ice isn't stone. I carved my name in it, and it looked lovely. Then the sun came out and it MELTED!
  elif q.cmp_suit >= 100
    cmp_brakka: I've got to go back to Gallery Nine in spring and read those names out loud. I promised to do it every year. Don't let me forget. HA! You'd be the one to ask!
  else
    cmp_brakka: I'm resting the maul. It gets tired. I don't. HA! Go on with you.

[script cmp_suit_stamp]
script:
  cmp_brakka: KEELSTONE! Sixty-first claim! Ironvow against Brannoch! Get your hammer!
  gld_hulda: I HEARD you at the gate. I think the whole city did. Put it on the desk. Gently.
  * Hulda reads the whole slab, following the lines with her finger. Then she takes a steel stamp and a hammer and strikes it once: RECEIVED.
  gld_hulda: That makes sixty-one. I have stamped them all. You were very young when you brought me the first. You had your mother's lamp with you. You said, "It promised. It has to answer." I have never forgotten that.
  gld_hulda: And this is the witness. Not a Dvarrin, and not in any book, I'm told. Hm. So nobody can erase what this witness says. The court has never had one like that. They will argue about it for forty years.
  cmp_brakka: Forty years! You hear that, lamplighter? She thinks we'll all still BE here in forty years! There's hope in you after all, Keelstone!
  gld_hulda: Somebody has to keep the records, whatever happens. Go and talk to your mountain, girl. There is no fee. There never has been.
  give cmp_writ
  quest cmp_suit 20

[script cmp_gallery_scene]
script:
  if cmp_gallery_won or q.cmp_suit != 20
    end
  set cmp_with 0
  if party brakka
    set cmp_with 1
  if !cmp_with
    * This is the tunnel to Gallery Nine. Sixty stone slabs are stacked by the rock face, all of them Brakka's claims. You have the sixty-first in your pack, but she must read it herself. Come back with Brakka in the party.
    end
  * The tunnel ends in a pile of fallen rock, sixty years old and covered in pale moss. Brakka puts the new slab on the stack and reads it to the mountain at the top of her voice. The echoes come back a little late.
  brakka: "...and the mountain MUST answer, in front of this witness, who is not a Dvarrin and cannot be made to forget. Read out today by me. Brakka Ironvow."
  * Nothing happens. Brakka does not look surprised.
  * Then the stack of slabs shifts. The fallen rocks behind it begin to move, and they stand up on two stone legs. A rune glows on the thing's forehead.
  brakka: ... It's answering. It's ANSWERING! After sixty years! HA! Lamplighter, are you SEEING this? And it wants a FIGHT!
  battle living_cairn gravel_imp gravel_imp
  if won
    set cmp_gallery_won
    brakka: HA! Now THAT is what I call an argument!
    * The stone creature sits down heavily. The rune on its forehead glows on and off, slowly. Then a deep voice comes up through the floor. You can feel it in your boots.
    "The Mountain": SMALL ONE. LOUD ONE. SIXTY TIMES YOU CAME AND SHOUTED. I HEARD YOU IN MY SLEEP. THE GODS TURNED ME INTO A MOUNTAIN, AND NOW I ALWAYS SLEEP.
    "The Mountain": YOU SAY I PROMISED TO HOLD UP YOUR HOME. I DID NOT. I WAS A GIANT. I LAY DOWN TO SLEEP. WHEN I WOKE, THERE WERE HALLS INSIDE ME, AND A LAW THAT SAID I HAD AGREED.
    brakka: That's... no. No, it's on the WALL. "The mountain shall bear the hold." It's the first law. Both sides promised!
    "The Mountain": YOU WROTE IT. YOU SIGNED IT. NOBODY ASKED ME. YOU HAVE READ ME YOUR LAW SIXTY TIMES, SMALL ONE. IS THAT A PROMISE?
    * Brakka opens her mouth and shuts it again. You have never seen her with nothing to say.
    "The Mountain": THE NINTH TUNNEL. I TURNED OVER IN MY SLEEP. I FELT THIRTEEN SMALL WARM THINGS, AND THEN I DID NOT FEEL THEM. I HAVE LAIN STILL EVER SINCE. IT HURTS. I DID NOT KNOW HOW TO SAY I WAS SORRY.
    brakka: (very quietly) It's kept still. For sixty years. So it wouldn't hurt anyone again. Oh. It's SORRY.
    choice
      "You were both wronged. That's what I saw."
        brakka: Both of us. ... Aye. The rock killed my mam. And nobody ever asked the rock if we could live here. Sixty years I've been shouting at it, and it was sorry all along. Oh, Mam would laugh.
      "Well, it answered. Very loudly."
        brakka: It did. And it was right, and I was wrong! I can't remember the last time that happened. I don't know what to do with my hands.
      "It killed thirteen people. It never agreed to hold you up. Both are true."
        brakka: Both true. I hate that. ... Right. Then nobody wins. We make peace instead. I can write that. I can write that in my SLEEP!
    * She takes out her small chisel and goes to the clean rock beside the fall. She cuts thirteen names in a column. It takes a long time. Under them she writes: AND BRANNOCH, WHO WAS NOT ASKED.
    brakka: Here's what we'll do. The hold looks after the mountain. We never did our half. And before anyone digs a new tunnel, they have to ASK you. Out loud. And wait for an answer, even if it takes a YEAR! Uncle will just have to live with it.
    "The Mountain": CUT IT DEEP. I FORGET THINGS. THE GODS MADE ME FORGET.
    brakka: Stone stays.
    "The Mountain": AND WHO WILL READ IT?
    brakka: ... I will. I'll come every year and read it all out to you, names and everything. And when I'm dead, somebody else will. I'll put that in the agreement too.
    "The Mountain": THEN LET ME TURN OVER, SMALL ONE. I WILL BE GENTLE. I WOULD LIKE TO LIE ON MY OTHER SIDE.
    * Far below, something huge moves very slowly. A little dust falls from the roof. Not one stone comes down.
    "The Mountain": MY BROTHER DOES NOT SLEEP. HE IS UNDER THE HIGH CAIRN, IN THE NORTH. HE IS STILL ANGRY. DO NOT BRING HIM ANY PAPERS.
    take cmp_writ
    quest cmp_suit 30

[script cmp_gallery_rub]
script:
  * The miners used to cut their names on the back wall here when they started work. Now it is covered in moss, but you can see an odd patch underneath.
  * You rub the wall. There are twelve names in a column. Above them, larger: "H. IRONVOW, SHIFT-WARDEN. GALLERY NINE. NO COLLAPSES." At the bottom, in smaller letters, is a thirteenth line:
  * "B. IRONVOW, APPRENTICE. LATE AGAIN. SENT HOME."
  if party brakka
    brakka: ... I overslept. I was forty-four, and I'd been out half the night arguing. Mam sent me home in front of everyone. I was FURIOUS. I was still stamping up the tunnel when I heard it fall.
    brakka: If I'd been on time, I'd have been in there with them. ... The last thing she ever wrote was me getting told off. HA. Ha. Well. She was right, I was late. Don't you dare rub it out.

[script cmp_suit_end]
script:
  cmp_brakka: KEELSTONE. Get your hammer. And sit down first.
  gld_hulda: Sixty-two already? You have never made two claims in one... What is that? That is not a claim. That is one tag, cut in two.
  cmp_brakka: We've made peace. Ironvow and Brannoch. We were both wronged, and the lamplighter saw it all. It answered, Hulda. It ANSWERED! It's been lying still for sixty years so it wouldn't hurt anyone else. It only wanted to turn over.
  * Hulda Keelstone looks at the two brass halves. She looks at Brakka. Then she takes off her spectacles and wipes them on her beard.
  gld_hulda: I have sixty-one receipts for you, girl. I kept them all in a rack by my bed. I never thought I would need the word SETTLED. I do not have a stamp for it. I shall have to cut it by hand.
  * It takes her some time. Her eyes are wet. Then she strikes each half once with her hammer.
  gld_hulda: It is written down. "Both parties wronged." The other judges will HATE it. Witness, make your mark.
  * You have no stamp and no tag. You press your thumb, black with charcoal, into the soft wax beside the names. Hulda looks at the print closely.
  gld_hulda: No two are alike, I'm told. That will do very well.
  give cmp_settlement_tag
  cmp_brakka: One half's hammered into the rock at Gallery Nine. The other half's yours. No, TAKE it! The witness keeps the other half. That's the LAW!
  cmp_brakka: And there's this. "Bear the hold." I always shouted that AT things. Now I know how to do it FOR somebody. Stand close and I'll show you. It's all in the knees.
  learn brakka hold_the_line
  give seed_might
  give seed_guard
  xp 1100
  rep graven 4
  quest cmp_suit 100
  cmp_brakka: Sixty years I waited to win that argument. And then the mountain was right, and I PUT THE MAUL DOWN. Don't tell my grandmother. She'd say it took me long enough.

# ================================================================ NIB: Forty Houses

[quest cmp_houses]
name = Forty Houses
kind = companion
region = Gloamfen
level = 22
stage 10 = Nib has forgotten part of his song. He can't remember the thirty-first house of his erased village. Villages paid the Lodge in eels, and the Lodge kept a record of it. Speak to Nib in the Puddlewick Lodge hall.
stage 20 = The notched stick shows all forty houses. It also shows that the village bell was left at a pawnshop in Port Sable before the village was erased. Find Three-Ball Ines in the Net-loft (the Marginals' shabby door).
stage 30 = You have the bell of the Lower Lilies. Speak to Nib in the Puddlewick Lodge hall, where it can be rung over water.

[npc cmp_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  if q.cmp_houses == 0
    * Nib is standing on a table, singing his silly song about forty little houses that are all damp. The wayfarers are joining in and banging their cups. At the thirty-first house, Nib stops.
    * He starts the verse again and stops in the same place. Somebody laughs. They think it is part of the show. Nib climbs down slowly.
    cmp_nib: Nib knew it this morning. Nib knew it YESTERDAY. It is the house between the eel-smoker and the two sisters who did not speak. Nib can see the door. Nib cannot see who lives there.
    cmp_nib: You do not understand, lamp-carrier. Nobody else remembers the Lower Lilies. Nib's whole village was erased, and only the song is left. If Nib forgets a verse, that house is gone for good. And it will be Nib's fault.
    choice
      "Then let's find it written down somewhere."
        cmp_nib: Murkin do not write, we... no. Wait. We cut NOTCHES! Every village pays the Lodge in eels, and the Lodge keeps a stick with a mark for every house. Mudge never throws a stick away!
      "You've remembered forty houses for nine years. You can forget one."
        cmp_nib: No. You mean it kindly, but no. Nib must not forget even one. ... Wait. The eel-sticks! Every village pays the Lodge in eels, and the Lodge keeps a stick with a mark for every house!
      "Stop panicking. Did your village keep any records?"
        cmp_nib: Nib is not panicking. This is Nib's thinking face. Records... The eel-sticks! Every village pays the Lodge in eels, and the Lodge keeps a stick with a mark for every house!
    cmp_nib: The sticks are up in the roof of Mudge's hall, in Puddlewick. Come when you can. Nib will meet you there.
    quest cmp_houses 10
  elif q.cmp_houses == 10
    if gld_hall == 7
      run cmp_houses_tally
    else
      cmp_nib: Puddlewick. Mudge's hall. Nib is singing the other thirty-nine houses, so that he does not lose those too.
  elif q.cmp_houses == 20
    cmp_nib: We need the Net-loft in Port Sable. A pawn-woman with three brass balls has the bell. Take Nib along. Nib has looked in that shop window many times, and he never knew.
  elif q.cmp_houses == 30
    if gld_hall == 7
      run cmp_houses_end
    else
      cmp_nib: Not here. It must be rung over water. Mudge's hall in Puddlewick has more water than floor. Nib will not ring it till then. Nib has not even shaken it. Nib has shaken it a LITTLE.
  elif gld_hall == 7
    cmp_nib: Home! Nib could walk these lily-roads asleep. Nib HAS. It was a bet.
  elif gld_hall == 6
    if dele_dead
      cmp_nib: This is where Nib first put a hand in your pocket. Best mistake Nib ever made. And the laughing man is gone now, and Nib is still here. Nib thought he would feel happier. It is just quiet.
    else
      cmp_nib: This is where Nib first put a hand in your pocket. That knife of yours LOOKED at Nib. Nib still has bad dreams about it.
  elif gld_hall == 2
    cmp_nib: Nib has counted the tokens on that wall. Forty shiny brass sparkles! And Nib has not taken one. Nib wants everyone to know that.
  elif gld_hall == 4
    cmp_nib: Everything here is nailed down. Even the spoons. Nib does not like it here.
  elif gld_hall == 5
    cmp_nib: Too DRY. Nib's skin is cracking. The steward gave Nib a wet cloth, and then he wrote it down three times.
  elif gld_hall == 8
    cmp_nib: Nib's song has forty houses, and they are all of them damp. This place has four houses, and they are all of them FROZEN. Nib is trying to make a verse. Nothing rhymes with "chilblain".
  elif q.cmp_houses >= 100
    if mari_joined
      cmp_nib: Mari says Nib's forty houses are still there on the other side, with a bell. Nib asked if it goes TUNK. She said, "I am afraid so." Nib has been smiling ever since.
    else
      cmp_nib: Forty verses. Nib sings the last one quietly, and only when he wants to.
  else
    cmp_nib: Nib is not asleep. Nib is guarding the bench with his eyes shut.

[script cmp_houses_tally]
script:
  cmp_nib: MUDGE! Get up! We need the old eel-sticks from the roof. All of them.
  gld_mudge: The STICKS? Mudge has nine years of sticks up there. Every stick shows that somebody paid. Mind the... that one is a back-scratcher. Mudge thinks so. Mudge uses it as one.
  * It is a notched stick as long as your arm, black with smoke. It has forty notches down one edge, each cut like a different lily. The village's name should be burned into it, but there the wood is clean and pale.
  gld_mudge: Paid in full, by... Mudge does not know. The name is gone. Mudge has scratched his back with it for nine years and never looked. Mudge is sorry.
  * Nib takes the stick in both hands. He runs his thumb down the notches, singing under his breath.
  cmp_nib: The marsh-marigold is the eel-smoker. The twin lilies are the sisters who did not speak. And between them... the water-violet. THE WATER-VIOLET! That is old Grebble! He mended the bell! He mended it WRONG, and that is why it goes TUNK!
  cmp_nib: "And the thirty-first house had a hammer and a file, and the bell's been a-tunking for ever-a-while..." HA! There he is. Welcome back, old Grebble!
  * He goes on down the stick. Thirty-eight. Thirty-nine. At the last notch he stops singing. It is the plainest one, a single lily leaf with no flower.
  cmp_nib: ... Nib always says the song has forty houses. But Nib only sings thirty-nine. Then he starts again from the beginning. He has done that for nine years.
  cmp_nib: The plain leaf is the smallest house, at the end of the road. The door always stuck. It was Nib's house. Nib left it out. Nib thought, if he did not sing it, maybe it was not really gone.
  choice
    "You don't have to sing it today."
      cmp_nib: No. Not today. But soon. Nib has seen it on the stick now.
    "All that jumping, and you jumped over your own house."
      cmp_nib: ... Nib did. Yes. That is a good line. It is a sad line. Nib may put it in a song.
    "It's gone whether you sing it or not. So sing it."
      cmp_nib: ... Yes. Nib knows. Nib has always known. Nib needed someone to say it.
  give cmp_tally
  * There is something else on the stick. A red cord is tied through a hole at the end, in a special knot.
  gld_mudge: That is a pawnshop knot. They PAWNED something, to get money for a bounty. The cord is from Ines of the Three Balls, in Port Sable. And here is what they wanted, scratched on the back: "A tall thin laughing man stands by the crooked heron-post and watches our houses. Please come soon."
  gld_mudge: ... Nobody came. They asked the Lodge for help, and nobody came. And Mudge had the stick all the time. Mudge is going to sit in the water for a while.
  cmp_nib: They pawned the bell. They pawned the BELL to pay for help. So it was in Port Sable the day the village was erased. Lamp-carrier, the bell was not in the village! It is still here!
  quest cmp_houses 20

[script cmp_houses_bell]
script:
  cmp_pawnbroker: A Murkin bell, with a frog for a clapper? It's been on my top shelf for nine years. They owe four silver, and nine years' storage. That's four hundred gold, and I won't take less. It only goes TUNK, mind you.
  choice
    "Four hundred. Wrap it carefully." if gold >= 400
      gold -400
      cmp_pawnbroker: Paid. And here's your ticket. "One bell, the property of..." Huh. There's no name. That's strange. I always write the name.
      set cmp_bell_got
    "Nib? This one's yours." if party nib
      * Nib looks at the bell on its shelf. He looks at the window, the lock and the cat. He could steal it in no time.
      nib: No.
      nib: Nib steals sparkles that nobody is watching. But that bell is OURS. Nib will not take it out of the window. Nib will take it out of the front door.
      * He begins to empty his pockets onto the counter. There are rings, three watches, a captain's buckle and somebody's gold tooth. It goes on for some time. The heap is worth much more than four hundred gold.
      nib: Nib has stolen sparkles for nine years, and he never knew what for. Now he knows. It was for this. Count it, pawn-woman. Nib will wait. Nib wants a RECEIPT.
      cmp_pawnbroker: ... I've been in this trade for thirty years, and no thief has ever paid me too much before. What name shall I put on the ticket?
      nib: Write: "The Lower Lilies. Paid in full."
      set cmp_bell_got
    "We'll come back."
  if cmp_bell_got
    give cmp_lily_bell
    * The bell is small, bronze and quite heavy. There are forty lilies round the edge. You tilt it and the frog swings. TUNK.
    if party nib
      * Nib touches the bell. He pulls his hand away. Then he puts it back.
    quest cmp_houses 30

[script cmp_houses_end]
script:
  * Nib has hung the bell from the roof, over the part of the hall where there is no floor, only water. Mudge has put out every lamp but one. Even Auntie Sedge has stopped cooking to listen.
  cmp_nib: This is a song about a place. Nobody here has heard of it. That is all right. Just sing along.
  * He sings about forty little houses, and they're all of them damp. He sings about the eel-smoker, and the sisters who did not speak. At old Grebble's house Nib hits the bell. It goes TUNK, and the whole hall cheers.
  * Thirty-nine. This time he does not start again. He stands for a moment with his hand on the bell.
  cmp_nib: "And the fortieth house was the last on the road, and the smallest by half, and the door always stuck, and a mother stood in it and called every night for her small frog to come in out of the muck..."
  cmp_nib: "...and the name wasn't Nib. It was shorter and wetter, and she said it with a sigh. And the one who she called for was late, and was late, and was jumping for coppers, and never said why."
  * He rings the bell once more. TUNK. Outside, will-o'-the-wisps have gathered over the black water. There are more than twenty of them, just beyond the lamplight.
  * For a moment, the nearest one is not a light. It is a small grey frog-person with a hammer in his belt. He is looking at the bell, and he is smiling.
  gld_mudge: (very low) Sedge has forty-one bowls on her shelf. She washes the extra one every night and does not know why. Mudge thinks it was for visitors from the Lilies.
  choice
    "What was the name she called?"
      cmp_nib: Nib is not going to tell you. Nib does trust you. But it is the one thing they did not take, and Nib wants to keep it to himself for a while.
    "It's a good song. It's your best one."
      cmp_nib: Of COURSE it is good. ... Nib wrote that verse nine years ago, lamp-carrier. The night after. Nib had it all this time.
    "That's forty. They're all there."
      cmp_nib: They are all there. Thank you for counting with Nib.
  cmp_nib: The tune of the last verse is not Nib's. His mother sang it to make a small frog go to sleep. It works on most things. Nib will teach you. Do not tell anyone it is a lullaby.
  learn nib lullaby
  give seed_luck 2
  give seed_haste
  xp 1500
  quest cmp_houses 100
  * The bell stays in the hall. Mudge says it belongs here now. Anyone who wants to argue can do it from the water.

# ================================================================ MARI: The Sincere Dog

[quest cmp_dog]
name = The Sincere Dog
kind = companion
region = Caldermark
level = 32
stage 10 = Mari wants to be introduced to a dog, properly. There is an old one at the Brindleford Lodge hall who waits by the door. Speak to him there.
stage 20 = Mari has met Button the dog, and he has defended her. Speak to Mari in any Lodge hall.

[npc cmp_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if q.tom_name == 50
    run tom_finale
  elif q.cmp_dog == 0
    * Mari is sitting very straight on a bench with her hands folded, watching a wayfarer eat stew. You can see the firelight through her a little.
    cmp_mari: {wren}. I need your advice. Four different dogs have run up to me in your streets. I did not know what to do. Every one of them seemed to think we were friends already.
    cmp_mari: In Asterane we had a book about everything. I helped to check the page on dogs when I was eleven. "DOG: a tame wolf. Fairly loyal. Says little." I am beginning to think that was wrong.
    cmp_mari: I should like to meet a dog. Properly, with an introduction.
    choice
      "There's an old dog at the Brindleford hall. He'd like to meet you."
        cmp_mari: An old one. Good. One should meet the oldest first. How does one address him?
      "You just hold out your hand, and he smells it."
        cmp_mari: He... smells it. And then? ... And then he knows me? That is all? How wonderfully simple.
      "It's a dog, Mari. You say hello."
        cmp_mari: I have not said hello to anyone for two thousand years. I would like to do it well.
    cmp_mari: Brindleford, then. I shall prepare a few words.
    quest cmp_dog 10
  elif q.cmp_dog == 10
    if gld_hall == 1
      cmp_mari: Is that him, by the door? He has seen me, but he has not run at me. What good manners. Please speak to him first, {wren}. I believe that is correct.
    else
      cmp_mari: We must go to the Brindleford hall. I have my speech ready. It was four pages, and I have cut it to one. I am told that dogs like it short.
  elif q.cmp_dog == 20
    run cmp_dog_end
  elif gld_hall == 1
    cmp_mari: The bread here is warm in the middle. Did you know it did that? We had bread in Asterane. It was perfect, but it was never warm.
  elif gld_hall == 2
    cmp_mari: My father's hall stood in this same place, on the other side. It was larger, but nobody in it ever laughed. I like yours better.
  elif gld_hall == 3
    cmp_mari: The Sylvar write their lives on their arms. We wrote ours in books, and then we changed the books to make them nicer. I asked the steward if one could change an arm. He was quite shocked.
  elif gld_hall == 6
    cmp_mari: Is that the sea? All of it? It does not stop? ... I am going to sit down for a moment.
  elif gld_hall == 7
    cmp_mari: A small green gentleman offered me a fly. I said no, thank you. So he offered me a larger one.
  elif gld_hall == 8
    cmp_mari: A child here curtsied to me and fell over. It was very kind of her. ... The other side is close here. I can feel my old home through the floor. I thought it would pull me back, but it does not. I think I live here now.
  elif q.cmp_dog >= 100
    cmp_mari: I have added a line to our page on dogs. "See also: HOME." It is not very scholarly. I am leaving it in.
  else
    cmp_mari: I am watching the soup. It has begun to bubble.

[npc gld_button]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  if q.cmp_dog == 10
    run cmp_dog_meet
  elif tom_named
    * Button is not by the door any more. He is asleep at the foot of the second bed, lying across a pair of boots you cannot see. His paws twitch. He is running in his dream.
  elif q.cmp_dog >= 20
    * Button thumps his tail once. He looks past you to see if Mari has come too. Then he puts his chin on his paws and watches the door.
  elif tom_c2
    * Button is an old grey dog. His bowl is under the second bed. He lies where he can see both the bed and the door. He has been waiting for T.C. for nine years.
  else
    * An old grey dog lies by the door. He looks up every time someone comes in. It is never the person he wants. He puts his chin down again.
    * Hetty Marl calls from the desk: "That's Button. He was here before me. He'll take a crust from you, but he won't follow you. He's waiting for somebody. Don't ask me who. I can never think."

[script cmp_dog_meet]
script:
  * You crouch and hold out your hand. Button smells it and seems satisfied. Then he looks past you.
  * Mari comes forward. She takes hold of her skirts and gives Button a very deep curtsy.
  cmp_mari: Sir. I am Marginalia, last Princess-Scribe of Asterane. My people wrote about dogs, but we did not do it well. I have a longer speech, but I am told you like it short.
  * Button gets up slowly, walks over and puts his nose in her hand. It goes through her hand a little. He does not seem to mind.
  cmp_mari: Oh.
  cmp_mari: He is looking at me. Really at ME. Most people here look straight through me, {wren}. He does not. Are all dogs like this? And you just have them in the street?
  * She kneels down. Button leans on her. She is hardly solid enough to lean on, but somehow it works.
  cmp_mari: He is waiting for someone. I can read it in the air beside him. A man used to stand just there. He came every evening and said one word. I can almost hear it. ... Button. He was saying his name.
  if tom_named
    cmp_mari: It was Master Cartwright. Of course it was. Everyone else forgot him, {wren}, but nobody can make a dog forget. So he waited for nine years.
  else
    cmp_mari: The man has been erased. I can see the mark where he was. Everyone else has forgotten him, but nobody can make a dog forget. So he is still waiting.
  * Button lifts his head and growls. He is looking at the door.
  * White hounds come straight through the wall. They have no faces, only outlines. They take no notice of you. They have smelled Mari, who is half erased already, and they have come to finish it.
  * Button is nineteen years old and has four teeth. He walks out and stands in front of her.
  battle blank_hound blank_hound faded_hound
  if won
    * The hounds fade away. Button sits down and scratches his ear.
    cmp_mari: He stood in front of me. He is old, and he has only four teeth, and he defended me. He did not ask who I was. He had only smelled my hand.
    * She holds up her hand. The fight has made her weaker, and the lamplight shines right through it. Button licks it anyway. Mari giggles. You have never heard her do that before.
    cmp_mari: That is... there was a word for it. We thought it was too silly to keep. It TICKLES! Nobody has tickled me for two thousand years.
    cmp_mari: "Fairly loyal." I was eleven, and I let them write that. It was wrong. Come and find me in a Lodge hall, {wren}. I have a mistake to correct.
    quest cmp_dog 20

[script cmp_dog_end]
script:
  cmp_mari: I am going to write our page on dogs again, and I need your help with one word. You have known dogs longer than I have. It used to say: "DOG: a tame wolf. Fairly loyal. Says little." I shall cross all of that out. What should I write?
  choice
    "Sincere."
      cmp_mari: Sincere. He means everything he does. Yes. I thought so too, the first time I saw one.
      set cmp_dog_word 1
    "Loyal past all sense."
      cmp_mari: Yes. That is exactly right. In Asterane we were loyal only when it was sensible. This is better.
      set cmp_dog_word 2
    "Home."
      cmp_mari: That is not what a dog is. That is a place. ... No. I have seen where he lies. You are right.
      set cmp_dog_word 3
  * She takes a strip of new leather from her sleeve and writes on it with one fingertip. The letters burn into it with a soft light. They are in the old script of Asterane, and underneath in yours.
  if cmp_dog_word == 1
    * "DOG: sincere."
  elif cmp_dog_word == 2
    * "DOG: loyal past all sense. This is not a fault."
  else
    * "DOG: see HOME."
  cmp_mari: The steward at Brindleford has promised to put it on him. I asked if he could come with us, but I was told he would never leave his door. I understand that.
  if tom_named
    cmp_mari: But he has stopped waiting now. Master Cartwright came home. They tell me the dog went straight to the foot of the bed, and slept for a day and a night. Nobody wanted to wake him. He has earned it.
  else
    cmp_mari: So he waits. If you ever learn the name of his man, {wren}, tell me. I should like to bring him the news myself.
  give cmp_button_collar
  cmp_mari: This is his old collar. He dropped it on your boot, so I think he wants you to have it. And I should like to ask you for something. All the magic I know is about night and about endings. I should like to learn a different kind.
  cmp_mari: Show me the little light. The first one, that your Order teaches to children. I watched you do it in the dark. ... Like that? Oh. Oh, it is warm in the middle. Like the bread.
  learn mari dawn1
  give seed_will
  give seed_life
  xp 3500
  quest cmp_dog 100
  cmp_mari: We were very happy in Asterane, {wren}. But we did not have dogs. I think we missed something.
