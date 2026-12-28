# Companion quests, second half: Brakka (Counter-argument), Nib (Forty Houses), Mari (The Sincere Dog).

# ================================================================ BRAKKA: Counter-argument

[quest cmp_suit]
name = Counter-argument
kind = companion
region = Deepholds
level = 16
stage 10 = Ironvow v. Mount Brannoch: sixty filings, and the mountain has never answered. Brakka needs the sixty-first stamped by the Registrar of Small Claims. Speak to Brakka in the Gravenhold Lodge hall.
stage 20 = The writ must be served at the place of the breach, before a witness who is not of the Graven. Gallery Nine lies in the Brannoch foothills, east of Cinderfoot. Go there with Brakka in the company.
stage 30 = The respondent has answered. File the settlement: speak to Brakka in the Gravenhold Lodge hall.

[npc cmp_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  if q.cmp_suit == 0
    * Brakka has commandeered a table, and on the table is a slab, and on the slab she is cutting small exact letters with a chisel the size of a toothpick. Counter-argument leans against her chair like a patient dog.
    cmp_brakka: DON'T jog me, I'm on the preamble. "Sixty-first filing. Ironvow against Mount Brannoch, a mountain, of the Deepholds, for breach of the Founding Clause." HA! Sixty-one. They said I'd give up at ten.
    cmp_brakka: You don't know the Founding Clause? It's the first thing on the Wall. "THE MOUNTAIN SHALL BEAR THE HOLD, AND THE HOLD SHALL KEEP THE MOUNTAIN." A contract! Two parties! And sixty years ago, in Gallery Nine, the party of the first part came down on twelve hewers and their shift-warden without so much as notice.
    cmp_brakka: The shift-warden was Hilde Ironvow. My mam. I made the maul the winter after. Named it for what I'd say when the mountain finally answered the charge. It's had sixty years to think of a defence. So have I.
    cmp_brakka: Here's the difficulty. The court can't proceed till the respondent answers, or till a witness swears it was properly served and stayed silent. And every Dvarrin witness is thrown out for interest, on account of we ALL live in the respondent. I need a witness who isn't Graven. Who can't be bought, leaned on, or made to forget what they saw.
    choice
      "You need a witness nobody can strike from the record. I know one."
        cmp_brakka: HA! That's what I said! "Lamplighter's un-strikeable," I said. Grettir said it was a technicality. The LAW is technicalities, I said. That's what holds the roof up.
      "You're suing a mountain. With a rock."
        cmp_brakka: I am serving DOCUMENTS on a mountain. Sixty times. Properly. It's not my fault the documents are also rocks; that's just good drafting.
      "Twelve dead and sixty years. It's time it answered."
        cmp_brakka: ... Aye. That. Just that. You've a way of filing the short version.
    cmp_brakka: Right. First the stamp. Hulda Keelstone at the Gravenhold hall has stamped every one of my filings and never smiled once. Meet me there and we'll make it sixty-one.
    quest cmp_suit 10
  elif q.cmp_suit == 10
    if gld_hall == 4
      run cmp_suit_stamp
    else
      cmp_brakka: Gravenhold hall. Hulda's desk. Bring nothing; I've the slab. I've had it ready since before you were born. Since before your MOUNTAIN was born. No. That's wrong. That's rather the whole case.
  elif q.cmp_suit == 20
    cmp_brakka: Gallery Nine. East of Cinderfoot, in the foothills; the Moot sealed the adit and I unsealed it, annually. Put me in the company, lamplighter. I serve my own papers.
  elif q.cmp_suit == 30
    if gld_hall == 4
      run cmp_suit_end
    else
      cmp_brakka: A settlement's not a settlement till it's stamped. Gravenhold hall. I've carved both halves; I only need Hulda's hammer on them and your mark as witness. Don't dawdle. I've never been this close to finishing anything.
  elif gld_hall == 4
    if moot_swayed
      cmp_brakka: Uncle opened the gates. He won't say I was right. He said "the argument had merit". From a Flintlaw that's a love-letter. I'm having it carved.
    else
      cmp_brakka: Home. Smell that? Coal, hot iron, and seven hundred people disagreeing. I could find this hall blind by the sound of somebody being overruled.
  elif gld_hall == 1
    cmp_brakka: Everything in this hall is WOOD. The benches. The beams. The hooks are on a WOODEN wall. One spark, lamplighter. One. I've been sitting on my hands.
  elif gld_hall == 3
    cmp_brakka: A hall in a TREE. It moves. When the wind blows, the FLOOR has an opinion. I've wedged myself in the corner with the maul. Wake me when we're on something that's dead and proud of it.
  elif gld_hall == 6
    cmp_brakka: I've been looking at the sea. It's not a sport, it's waiting. And don't ask me about the fishing; that's the same but with string.
  elif gld_hall == 7
    cmp_brakka: The steward says the floor's "mostly floor". I weigh what I weigh. We've agreed I stand on this plank and nobody else does.
  elif gld_hall == 8
    cmp_brakka: Ice isn't stone. I tried carving it. It took the letters lovely and then the sun came out and it LIED. Never trust a material with moods.
  elif q.cmp_suit >= 100
    cmp_brakka: I've the slab-rent due at Gallery Nine come spring. One reading, aloud, every year. It's in the settlement. Don't let me forget. HA! Listen to me. "Don't let me forget." That's the whole clause, that is.
  else
    cmp_brakka: I'm resting the maul. It gets tired. I don't. HA! Go on with you.

[script cmp_suit_stamp]
script:
  cmp_brakka: KEELSTONE! Sixty-first filing! Ironvow against Brannoch! Get your hammer!
  gld_hulda: I HEARD you at the gate. I heard you at the PREVIOUS gate. Put it on the desk. Gently. The desk is a party to three other actions.
  * Hulda reads the slab from first line to last, with her finger, as she has read sixty before it. Then she takes a steel stamp and a hammer and strikes once: RECEIVED.
  gld_hulda: Sixty-one. I have stamped every one. I stamped the first when you had no beard to hang a tag in. You stood there with your mother's lamp and you said: "It has to answer. That's what a contract MEANS." I have never forgotten it. I have tried.
  gld_hulda: And this is the witness. Not Graven. No tags. No name in any book, I'm told. Hm. Then nothing it attests can be struck. That is either the best witness this court has ever seen or no witness at all, and I look forward to forty years of argument as to which.
  cmp_brakka: Forty years! You hear that, lamplighter? She thinks there'll BE forty years. Keelstone's an Open Hand after all!
  gld_hulda: I am a registrar. I am in favour of there being a later in which to file things. Go and serve your mountain, girl. Fee waived. It has been waived sixty times. I do not know why I keep carving the receipt.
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
    * The adit of Gallery Nine. Sixty slabs stand stacked by the rock face, each one a writ, each one unanswered. The sixty-first is in your pack, and it is not yours to serve. Come back with Brakka in the company.
    end
  * The gallery ends in a fall of rock sixty years old, grown over with pale cave-moss. Brakka sets the sixty-first slab on the stack, steps back, plants her boots, and reads it to the mountain at the top of her voice. Every clause. The echoes come back a little late, like someone repeating a thing to be sure they have heard it.
  brakka: "...and the respondent is REQUIRED to answer, in person or by advocate, before this witness, who is not of the Graven and cannot be struck. Served this day by my own hand. Brakka Ironvow."
  * Silence. The same silence, by her face, as sixty times before.
  * Then the stack of slabs shifts. One slides. The rockfall behind it settles, and goes on settling, and stands up: a heap of stones on two legs of stones, with a single rune on its brow that opens like an eye.
  brakka: ... It's answering. It's ANSWERING! Sixty years! HA! Lamplighter, WITNESS THIS! The respondent has appeared by advocate! And the advocate would appear to be HOSTILE!
  battle living_cairn gravel_imp gravel_imp
  if won
    set cmp_gallery_won
    brakka: HA! Now THAT is what I call a rebuttal!
    * The cairn sits down, heavily. It does not come apart. The rune on its brow dims and brightens, slowly, like breathing, and a voice comes up through the floor, through your boots, through the roots of your teeth.
    "The Mountain": SMALL. LOUD. SIXTY TIMES YOU HAVE STRUCK MY DOOR WITH WORDS. I HEARD THEM AS A SLEEPER HEARS RAIN. I AM MOSTLY ASLEEP. THEY SCRAPED ME. WHAT THEY LEFT, SLEEPS.
    "The Mountain": YOU SAY: YOU SWORE TO BEAR THE HOLD. I DID NOT SWEAR. I WAS A GIANT. I LAY DOWN. WHEN I WOKE THERE WERE HALLS IN ME, AND A LAW CUT ON MY RIB SAYING I HAD AGREED.
    brakka: That's... no. No, it's on the WALL. "The mountain shall bear." It's the first clause. It's two parties!
    "The Mountain": ONE PARTY WROTE IT. ONE PARTY SIGNED. I KNOW YOUR LAW, SMALL ONE. YOU HAVE READ IT TO ME SIXTY TIMES. WHAT DO YOU CALL A CONTRACT ONE SIDE NEVER SAW?
    * Brakka opens her mouth. She shuts it. You have never seen her do the second part before.
    "The Mountain": THE NINTH HOLE. I TURNED IN MY SLEEP. I FELT THIRTEEN SMALL WARM THINGS, AND THEN I DID NOT FEEL THEM. I HAVE NOT TURNED SINCE. SIXTY YEARS I HAVE LAIN ON THE ONE SIDE. IT ACHES. I DID NOT KNOW HOW ELSE TO SAY I WAS SORRY. I HAVE NO HANDS NOW TO CARVE IT.
    brakka: (very quietly) It's held still. Sixty years. So it wouldn't do it again. That's not a defence. That's a... that's a PLEA.
    choice
      "Both wronged. That's what I witnessed."
        brakka: Both wronged. ... Aye. Mam under the rock, and the rock never asked if it wanted us. I came here for a judgment. I've been swinging at the wrong party for sixty years. HA. Oh, Mam'd laugh. She'd laugh herself sick.
      "As witness: the respondent has answered. At volume."
        brakka: It has. And it had a better case than me. Do you know how long it's been since anybody had a better case than me? I don't know what to do with my hands.
      "It killed thirteen. It never agreed to hold you. Both are true."
        brakka: Both true. I hate that. I hate it worst when it's the law. ... Right. Then it's not a verdict. It's a settlement. I can draft a settlement. I can draft a settlement in my SLEEP.
    * She takes the toothpick chisel from her braid and goes to the clean rock beside the fall. She cuts for a long time. Thirteen names, in a column. Then, beneath them, in the same deep square hand: AND BRANNOCH, WHO WAS NOT ASKED.
    brakka: Terms. The hold shall keep the mountain. That's the half we never did. And henceforth, before any new gallery's cut, the hold shall ASK. Out loud. At the face. And wait for an answer. Even if it takes a week. Even if it takes a YEAR, Uncle can lump it.
    "The Mountain": CUT IT DEEP. I FORGET. THEY MADE ME TO FORGET.
    brakka: Stone stays.
    "The Mountain": AND WHO READS IT?
    brakka: ... I do. Every year. I'll come and read you the whole thing, aloud, names and all. Call it slab-rent. And when I'm slag, there'll be somebody. I'll put it in the settlement. I'll put it in so many places they'll trip on it.
    "The Mountain": THEN TURN ME OVER, SMALL ONE. GENTLY. I WOULD LIKE TO LIE ON THE OTHER SIDE.
    * Somewhere far below, with great care, something vast shifts its weight. Dust sifts from the roof. Not one stone falls.
    "The Mountain": MY BROTHER DID NOT SLEEP. HE IS UNDER THE HIGH CAIRN, NORTH. HE IS ANGRY YET. DO NOT SERVE HIM PAPERS.
    take cmp_writ
    quest cmp_suit 30

[script cmp_gallery_rub]
script:
  * The back wall of the gallery was the shift-board: every crew cut its names here at the start of a turn. Moss has had it for sixty years, and it seems to be holding its breath.
  * Your rubbing brings up twelve names in a column, and above them, larger: "H. IRONVOW, SHIFT-WARDEN. GALLERY NINE. NO COLLAPSES." And a thirteenth line, lower, cut smaller and crosser:
  * "B. IRONVOW, APPRENTICE. LATE AGAIN. SENT HOME."
  if party brakka
    brakka: ... I'd slept in. I was forty-four, I'd been out arguing till the lamps went, and I slept in. She took one look at me and sent me home with a flea in my ear. In front of the whole crew. I was FURIOUS. I stamped all the way down the adit. I was still stamping when I felt it go.
    brakka: Thirteen warm things, it said. It counted me. I was on the board. ... The last thing she ever cut was me being told off. HA. Ha. Well. That's a record that's accurate, at least. Don't you dare rub it out.

[script cmp_suit_end]
script:
  cmp_brakka: KEELSTONE. Get your hammer. And sit down first.
  gld_hulda: Sixty-two already? You have never filed twice in one... What is that. That is not a writ. That is two halves of one tag.
  cmp_brakka: Settlement. Ironvow and Brannoch. Both parties wronged; terms as carved at the place of breach; witnessed by one not of the Graven. The respondent answered, Hulda. It ANSWERED. It's been lying on one side for sixty years so as not to hurt anyone else. It asked me to turn it over.
  * Hulda Keelstone looks at the two brass halves. She looks at Brakka. She takes off her spectacles, which you had not realised came off, and polishes them on her beard.
  gld_hulda: Sixty-one receipts I have carved for that girl, and kept every one, in a rack by my bed, because somebody ought to. I never thought to carve the word SETTLED. I have not got a stamp for it. I shall have to cut it by hand.
  * She does. It takes her some time. She is not a quick carver, and her eyes are giving her trouble. Then she strikes each half once, and the hall rings.
  gld_hulda: Entered. "Both parties wronged." It will be cited. They will HATE it. Witness: make your mark.
  * You have no stamp and no tag. You press your thumb, black with charcoal, to the wet wax beside the names. Hulda regards the print with deep professional interest.
  gld_hulda: No two alike, I'm told. Good enough. Better than a name; nobody can strike a thumb.
  give cmp_settlement_tag
  cmp_brakka: One half's hammered into the rock at Gallery Nine. That's yours. No, TAKE it, you're the witness, the witness holds the counterpart, that's the LAW.
  cmp_brakka: And this. The mountain's half of the Clause, the way it ought to have been cut. "Bear the hold." I always shouted it AT things. Turns out you can do it FOR them. Stand close and I'll show you; it's all in the knees.
  learn brakka hold_the_line
  give seed_might
  give seed_guard
  xp 1100
  rep graven 4
  quest cmp_suit 100
  cmp_brakka: I named the maul for what I'd say when the mountain spoke. Sixty years of polishing a counter-argument. And when it came to it, the mountain had one, and it was better, and I PUT THE MAUL DOWN. Don't tell my grandmother. She'd say it took me long enough.

# ================================================================ NIB: Forty Houses

[quest cmp_houses]
name = Forty Houses
kind = companion
region = Gloamfen
level = 22
stage 10 = Nib has lost a verse: the thirty-first house of his erased village will not come. Villages paid the Lodge in eel, by tally. Speak to Nib in the Puddlewick Lodge hall.
stage 20 = The tally-stick names all forty houses, and carries a pawn-knot: the village bell was pledged in Port Sable before the end. Find Three-Ball Ines in the Net-loft (the Marginals' shabby door).
stage 30 = You have the bell of the Lower Lilies. Speak to Nib in the Puddlewick Lodge hall, where it can be rung over water.

[npc cmp_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  if q.cmp_houses == 0
    * Nib is on a table, singing for the hall. It is the silly song: forty little houses and they're all of them damp. The wayfarers have the chorus by now and are banging cups. At the thirty-first house, Nib stops.
    * He starts the verse again. He stops in the same place. Somebody laughs, thinking it is part of the act. Nib gets down off the table quite slowly.
    cmp_nib: Nib had it this morning. Nib had it YESTERDAY. It is the house between the eel-smoker and the two sisters who did not speak. There is a door. Nib can see the door. Nib cannot see who comes out of it.
    cmp_nib: You do not understand, lamp-carrier. There is no other copy. Nobody remembers the Lower Lilies; not the fen, not the monks, not the moon. There is the song, and the song is in Nib, and if Nib drops a verse then one house is gone TWICE. And the second time it will be Nib who did it.
    choice
      "Then we find it written down somewhere outside your head."
        cmp_nib: Written! Murkin do not write, we... no. Wait. We do not write. We NOTCH. Every village pays the Lodge in eel, and the Lodge keeps the tally. A stick. A mark for every house. If Mudge is the frog Nib thinks he is, he has never thrown away a stick in his life.
      "You carried forty houses nine years. You're allowed to put one down."
        cmp_nib: No. Kindly meant, and no. Nib is not allowed. That is the one thing Nib is not allowed. ... But Nib thanks you for saying it in that voice.
      "Stop panicking. Where would a village leave a record?"
        cmp_nib: Nib is not panicking. This is Nib's thinking face, it is the same face. A record. Eel-tallies! Every village pays the Lodge in eel, and the Lodge keeps the stick!
    cmp_nib: Puddlewick hall. Mudge's rafters. Come when you can, and Nib will be there already, underfoot.
    quest cmp_houses 10
  elif q.cmp_houses == 10
    if gld_hall == 7
      run cmp_houses_tally
    else
      cmp_nib: Puddlewick. Mudge's hall. Nib is practising the other thirty-nine so that none of THEM get ideas.
  elif q.cmp_houses == 20
    cmp_nib: Port Sable, the Net-loft, a pawn-woman with three brass balls. Take Nib along. Nib has a professional interest. Nib has had a professional interest in that shop for years and never knew what it was FOR.
  elif q.cmp_houses == 30
    if gld_hall == 7
      run cmp_houses_end
    else
      cmp_nib: Not here. It wants ringing over water, where it was cast. Mudge's hall has more water than floor. Nib will not ring it till then. Nib has not even shaken it. Nib has shaken it a LITTLE.
  elif gld_hall == 7
    cmp_nib: Home water. Nib could walk these lily-roads asleep. Nib HAS. There was a wager.
  elif gld_hall == 6
    if dele_dead
      cmp_nib: This is where Nib first put a hand in your pocket. And the thing in it LOOKED at Nib. Best mistake Nib ever made. The motley one is gone and Nib is still here. Nib did not expect it to feel so quiet.
    else
      cmp_nib: This is where Nib first put a hand in your pocket. Nib still thinks about it. Not the knife. The LOOK. Nib has been looked at by constables, creditors and a heron, and none of them meant it like that.
  elif gld_hall == 2
    cmp_nib: Nib has counted the tokens on that wall. Forty brass sparkles, unattended. Nib has not touched one. Write that down. Nib wants it on record that there are things Nib does not redistribute.
  elif gld_hall == 4
    cmp_nib: Everything here is nailed down, and the nails are nailed down. Big folk walk like they are angry at the ground; stone folk walk like the ground owes them money.
  elif gld_hall == 5
    cmp_nib: Too DRY. Nib's skin is going like a biscuit. The steward gave Nib a wet cloth and wrote it down three times. Nib has never been so documented.
  elif gld_hall == 8
    cmp_nib: Nib's song has forty houses and they are all of them damp. This place has four houses and they are all of them FROZEN. Nib is working on a verse. Nothing rhymes with "chilblain".
  elif q.cmp_houses >= 100
    if mari_joined
      cmp_nib: The pale princess says there are forty lily-houses under the page, upside down, and a bell. Nib asked if it goes TUNK. She said: "Regrettably." Nib has not stopped grinning since.
    else
      cmp_nib: Forty verses. Nib sings the fortieth last, and quietly, and Nib does not take requests for it.
  else
    cmp_nib: Nib is not asleep. Nib is guarding the bench with his eyes shut. It is a technique.

[script cmp_houses_tally]
script:
  cmp_nib: MUDGE. Up. Rafters. The old eel-tallies. All of them.
  gld_mudge: The STICKS? Mudge has nine years of sticks up there. Mudge keeps them because a stick is a debt paid, and you never know when someone will say it was not. Mind the... that one is a back-scratcher. Mudge thinks. Mudge has been using it as one.
  * It is a tally-stick as long as your forearm, black with smoke. Down one edge: forty notches, each cut in the shape of a different lily. Where the village mark should be burned, the wood is clean and pale.
  gld_mudge: Paid in eel, in full, by... Mudge does not know. Mudge has scratched his back with that for nine years and never asked what it was for. Mudge feels he should apologise to it.
  * Nib takes the stick in both hands. He runs a thumb down the notches, and his lips move.
  cmp_nib: The marsh-marigold: that is the eel-smoker. The twin lilies, back to back: the sisters who did not speak. And between them... the water-violet. THE WATER-VIOLET. Old Grebble! Who mended the bell! Who mended it WRONG, which is why it goes TUNK!
  cmp_nib: "And the thirty-first house had a hammer and a file, and the bell's been a-tunking for ever-a-while..." HA! There he is. There you are, you clumsy old newt. Welcome back.
  * He goes on down the stick, singing under his breath. Thirty-eight. Thirty-nine. His thumb reaches the last notch, and stops. It is the plainest of them all: a single lily-leaf, no flower.
  cmp_nib: ... The song has forty houses. Nib has always said forty. Nib has sung thirty-nine and gone round again from the top, for nine years, and never once counted.
  cmp_nib: That is the plain leaf. The smallest house, at the end of the lily-road, with the door that stuck. Nib never put it in. If it is in the song, then it is one of the houses that is gone. Nib thought if Nib did not sing it... Nib is not clever. Nib is only quick. They are not the same.
  choice
    "You don't have to sing it today."
      cmp_nib: No. Not today. But Nib has seen it on the stick now, and the stick does not go round again from the top.
    "The Greatest Jumper of the Lower Lilies, and you've been jumping over one house."
      cmp_nib: ... Oh, that is GOOD. That is cruel and it scans. Nib may use it. Nib will credit you. Nib will not credit you.
    "It's gone whether you sing it or not. Sing it."
      cmp_nib: Big folk. Angry at the ground. ... Yes. Nib knows. Nib has always known. Nib needed someone large to say it.
  give cmp_tally
  * There is something else on the stick: a knot of red cord tied through a hole at the end, in the pattern Murkin use for a pledge.
  gld_mudge: A pawn-knot. They PAWNED something, to make up the eel. Port Sable cord, that is; Ines of the Three Balls ties them so. And look, the bounty they were paying for is scratched on the back. "For the tall thin laughing thing that stands at the crooked heron-post and watches our houses. Please come soon."
  gld_mudge: ... Nobody came soon. Mudge has the stick. Mudge had it all along. Mudge is going to go and sit in the water for a while.
  cmp_nib: They pawned the bell. They pawned the BELL to pay for help. So the bell was in Port Sable the day he came. It was not in the village. Lamp-carrier. It was not in the village.
  quest cmp_houses 20

[script cmp_houses_bell]
script:
  cmp_pawnbroker: A Murkin bell? With a frog for a clapper? Nine years on my top shelf. Nobody's come. Pledge was four silver; with nine years' keep, that's four hundred gold, and I'll not be argued down. It goes TUNK, mind. I'd not pay it myself.
  choice
    "Four hundred. Wrap it carefully." if gold >= 400
      gold -400
      cmp_pawnbroker: Paid. And here's the ticket, for your records. "One bell, the property of..." Huh. I never did write the name in. Funny. I always write the name in.
      set cmp_bell_got
    "Nib? This one's yours." if party nib
      * Nib looks at the bell on its shelf. He looks at the window, the lock, the cat. You can see him do the whole job in his head: it would take him about as long as a sneeze.
      nib: No.
      nib: Nib is a redistributor of unattended sparkles. That is not unattended. That is OURS. You do not steal what is yours; that is only carrying. And you do not carry it out of a window. You carry it out of the door.
      * He begins to empty his pockets onto the counter. Rings. Three watches. A captain's buckle. Somebody's gold tooth. A spoon with a crest. It goes on for some time, and the heap is considerably more than four hundred.
      nib: Nine years Nib has taken sparkles and never known what for. Nib thought it was for the fun. It was for this. It was all for this. Count it, pawn-woman. Nib will wait. Nib wants a RECEIPT.
      cmp_pawnbroker: ... I've been thirty years in this trade and I have never once been overpaid by a thief. I don't know what to write on the ticket.
      nib: Write: "The Lower Lilies. Redeemed in full."
      set cmp_bell_got
    "We'll come back."
  if cmp_bell_got
    give cmp_lily_bell
    * It is small, and bronze, and heavier than it looks. Round the lip, in notches, forty lilies. You tilt it and the frog swings. TUNK.
    if party nib
      * Nib takes his hand off it as if it were hot. Then he puts it back.
    quest cmp_houses 30

[script cmp_houses_end]
script:
  * Nib has hung the bell from the hall's ridge-beam, over the place where the floor gives up and is honestly water. Mudge has put out every lamp but one. Auntie Sedge has stopped cooking, which the regulars say has never happened.
  cmp_nib: This is a song about a place. Nobody has heard of it. That is all right. You only have to sing it.
  * He sings. Forty little houses, and they're all of them damp. The eel-smoker. The sisters who did not speak. Old Grebble with his hammer and his file; and here Nib reaches up and strikes the bell, and it goes TUNK, exactly as flat as the song has always said, and the whole hall roars.
  * Thirty-nine. And he does not go round again. He stands a moment with his hand on the bell to still it.
  cmp_nib: "And the fortieth house was the last on the road, and the smallest by half, and the door always stuck, and a somebody stood in it every night, shouting a name to come in out of the muck..."
  cmp_nib: "...and the name wasn't Nib. That's a name for a pen. It was shorter and wetter and said with a sigh. And the one who it called for was late, and was late, and was jumping for coppers, and never said why."
  * He rings the bell once more. TUNK. Out on the black water, beyond the stilts, the will-o'-wisps have gathered: a dozen, twenty, more, bobbing at the edge of the lamplight. They do not come closer. They do not go.
  * And for the length of one flat bronze note, the nearest of them is not a light. It is a small grey frog-person with a hammer in his belt, looking at the bell with his mouth open, like someone hearing his own mistake and finding, after all these years, that he is fond of it.
  gld_mudge: (very low) Forty-one bowls on Sedge's shelf. She washes the odd one every night. Mudge thinks, now, it was never one odd bowl. Mudge thinks it was for whoever came over from the Lilies.
  choice
    "What was the name she called?"
      cmp_nib: Nib is not going to tell you. It is not that Nib does not trust you. It is that it is the one thing they did not get, and Nib would like to hold it a while with nobody looking.
    "It scans. Every line of it scans."
      cmp_nib: Of COURSE it scans. Nib is a professional. ... Nib wrote that verse nine years ago, lamp-carrier. The night after. Nib has had it finished all this time.
    "Forty. All present."
      cmp_nib: All present. Thank you for calling the roll. It wanted a big voice at the end.
  cmp_nib: The tune of the last verse is not Nib's. It is what she sang to get a small frog to sleep who did not want to. It works on most things. Nib will show you. Do not tell anyone it is a lullaby; Nib has a reputation.
  learn nib lullaby
  give seed_luck 2
  give seed_haste
  xp 1500
  quest cmp_houses 100
  * The bell stays on the beam. Mudge says it is the hall's now, and the hall is the Lilies', and anyone who wants to argue can do so from the water.

# ================================================================ MARI: The Sincere Dog

[quest cmp_dog]
name = The Sincere Dog
kind = companion
region = Caldermark
level = 32
stage 10 = Mari wishes to be formally introduced to a dog. There is an old one at the Brindleford Lodge hall who waits by the door. Speak to him there.
stage 20 = Button the dog has been introduced, and has defended a princess. Speak to Mari in any Lodge hall.

[npc cmp_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  if q.tom_name == 50
    run tom_finale
  elif q.cmp_dog == 0
    * Mari is sitting very upright on a Lodge bench with her hands folded, watching a wayfarer eat stew as if it were a recital. The firelight comes through her a little, at the edges.
    cmp_mari: {wren}. I must raise a matter of protocol. I have now been run at, in your streets, by four separate dogs. On each occasion I was unprepared, and on each occasion the dog appeared to believe we had already met.
    cmp_mari: In Asterane we wrote about dogs. I helped to proof the entry; I was eleven. "DOG: a domestic wolf of moderate loyalty and limited discourse." I let that stand. I am beginning to suspect it of being wrong, and I do not let things stand that are wrong.
    cmp_mari: I should like to be presented to one. Formally. One should not go on being surprised by a people without exchanging credentials.
    choice
      "There's an old dog at the Brindleford hall. He'd be honoured."
        cmp_mari: An elder. Good. One begins with the senior members. What is the form of address?
      "The credentials are: you hold out your hand, and he smells it."
        cmp_mari: He... inspects one. By scent. And then? ... And then one is simply KNOWN? With no letters of introduction at all? How extraordinarily efficient.
      "It's a dog, Mari. You say hello."
        cmp_mari: You say that as if "hello" were a small word. I have waited two thousand years to say it to someone who was not transparent.
    cmp_mari: Brindleford, then. I shall prepare a few remarks.
    quest cmp_dog 10
  elif q.cmp_dog == 10
    if gld_hall == 1
      cmp_mari: That is he? By the door? He has seen me. He has not run at me. He is waiting to be approached. I knew an archivist with exactly that manner. Present me, {wren}. Speak to him first; I believe that is correct.
    else
      cmp_mari: The Brindleford hall. I have my remarks ready. I have cut them from four pages to one. I am told dogs prefer brevity.
  elif q.cmp_dog == 20
    run cmp_dog_end
  elif gld_hall == 1
    cmp_mari: The bread here is still warm in the middle. Did you know it did that? We had bread. It was perfect. It was never warm in the middle; that would have been an inconsistency.
  elif gld_hall == 2
    cmp_mari: My father's hall stood where this one stands, on the other side of the page. It was larger. Nobody in it ever laughed with their mouth full. I prefer yours. Do not tell my father; he is two thousand years dead and still sensitive.
  elif gld_hall == 3
    cmp_mari: The Sylvar write their lives upon their arms. We wrote ours in books, and then edited the books. I asked the steward whether one could edit an arm. He looked at me as one looks at a person who has asked whether one can edit a river.
  elif gld_hall == 6
    cmp_mari: Is that the sea? All of it? Unbound, with no margin at all? ... I am going to sit down. Do not pity me. I am merely revising several assumptions at once.
  elif gld_hall == 7
    cmp_mari: A small green gentleman has offered me a fly. I declined. He seemed to take it as evidence of rank, and offered me a larger one.
  elif gld_hall == 8
    cmp_mari: A child here curtsied to me and fell over. I have not been so well received since my investiture. It is very thin, this far north, the page. I can feel home through the floor. It does not pull as I expected. I think I have begun to live here.
  elif q.cmp_dog >= 100
    cmp_mari: I have added a line to the entry. "DOG: sincere. See also: HOME." It is poor lexicography. It is cross-referenced to an abstraction. I am leaving it in.
  else
    cmp_mari: I am observing soup. Pray do not let me detain you; it is at an interesting stage.

[npc gld_button]
name = Button
sprite = char.dog
face = face.folk.dog.3
script:
  if q.cmp_dog == 10
    run cmp_dog_meet
  elif tom_named
    * Button is not by the door any more. He is asleep at the foot of the second bed, across a pair of boots you cannot see. His paws twitch. Wherever he is running, he is being kept up with.
  elif q.cmp_dog >= 20
    * Button thumps his tail, once, on the boards. He looks past you for a moment, to see whether a faint girl who curtsies has come too. Then he puts his chin back on his paws and resumes the door.
  elif tom_c2
    * An old dog, grey to the eyebrows. His bowl is under the second bed. He lies where he can see the door and the bed both, and you understand now that he is not resting. He is on watch. He has been on watch for nine years.
  else
    * An old dog by the door, grey to the eyebrows. He looks up when the latch goes: every time, at every hand. It is never the right one. He puts his chin down again without complaint.
    * Hetty Marl, from the desk: "That's Button. Came with the building. Nobody's dog. He'll take a crust from you, but he won't follow you. He's waiting on somebody. Don't ask me who; I've never been able to think."

[script cmp_dog_meet]
script:
  * You crouch, and hold out your hand, and Button smells it gravely and finds it in order. Then he looks past you.
  * Mari has come forward. She stops at the proper distance, takes her skirts in both hands, and sinks into a curtsy two thousand years deep.
  cmp_mari: Sir. I am Marginalia, last Princess-Scribe of Asterane-that-was. I bring you the regard of a people who described you inadequately. I have a longer address, but I am told you prefer brevity.
  * Button considers her. He gets up, which takes him a moment, and walks over, and puts his nose in her hand. Through her hand, a little. He does not seem to find anything amiss.
  cmp_mari: Oh.
  cmp_mari: He is looking at me. Not at where I am. AT me. {wren}, nearly everything on your side of the page looks at where I am. The innkeepers. The rain. He is the first who... Is this what they are all like? All of them? And you simply have them in the street?
  * She kneels, without any ceremony at all. Button leans on her. She is not solid enough to be leaned on, and somehow it works.
  cmp_mari: He is waiting for someone. I can read it; it is written all down the air beside him. There is a man-shaped place just there, at his shoulder, that he looks up at. Somebody stood in it every evening and said one word. I can almost... It is a fastening. Button. The word was his name.
  if tom_named
    cmp_mari: It is Master Cartwright's place. Of course it is. He has kept it open for nine years, {wren}. Nobody told him the man was erased. Dogs were not told. So he simply did not stop.
  else
    cmp_mari: The man has been rubbed out. I can see the erasure; it has that scraped look. And the dog does not know. Nobody told him. Dogs were not told. So he has simply not stopped.
  * Button's head comes up. His lip lifts. He is looking at the door, and for the first time in nine years it is not with hope.
  * They come through the wall, not the door: white hounds with no faces, only outlines, like dogs somebody began to draw and thought better of. They have no interest in you. They have scented a girl who is half rubbed out already, and they have come to finish the line.
  * Button is nineteen years old and has four teeth. He walks out and stands in front of her.
  battle blank_hound blank_hound faded_hound
  if won
    * The outlines go out like breath on a window. Button sits down, rather suddenly, and scratches, as if nothing of consequence had occurred.
    cmp_mari: He stood in front of me. I am a princess of a people who abolished death, and I was defended by an old gentleman with four teeth. He did not ask what I was. He did not ask whether I was worth it. He had SMELLED my hand.
    * She holds the hand up. The fight has cost her: the lamp shows clean through it. Button licks it anyway. She makes a sound you have not heard from her before.
    cmp_mari: That is... there was a word. We struck it from the lexicon as undignified. It TICKLES. I have not been tickled in two thousand years. I had forgotten it was a thing that could be done to a person.
    cmp_mari: "Moderate loyalty." I proofed that. I was eleven and I let it stand. Come and find me in a hall, {wren}, when I have composed myself. I have an erratum to issue.
    quest cmp_dog 20

[script cmp_dog_end]
script:
  cmp_mari: I have drafted the correction. I should like your judgement on one word; you have known dogs longer than I. The entry at present reads: "DOG: a domestic wolf of moderate loyalty and limited discourse." I shall strike all of it. What stands in its place?
  choice
    "Sincere."
      cmp_mari: Sincere. Yes. That was my first thought, in the street, before I knew anything. One should trust the first reading more often.
      set cmp_dog_word 1
    "Loyal past all sense."
      cmp_mari: Past sense. That is exact. We had loyalty in Asterane; it was always sensible. I see now that the sensible kind is a different substance altogether.
      set cmp_dog_word 2
    "Home."
      cmp_mari: That is not a definition. That is a place. ... No. I withdraw the objection. I have seen where he lies. It is a place.
      set cmp_dog_word 3
  * She takes a strip of new leather from her sleeve, and with one fingertip writes on it: a small glyph of light, steady as a lamp behind glass. Letters burn in, in a script nobody has cut for two thousand years, and under them, for the benefit of the hall, in yours.
  if cmp_dog_word == 1
    * "DOG: sincere."
  elif cmp_dog_word == 2
    * "DOG: loyal past all sense. This is not a fault."
  else
    * "DOG: see HOME."
  cmp_mari: The steward at Brindleford has undertaken to buckle it on him. I asked whether he should come with us. The steward said he would not leave his door. I said: of course. One does not relieve a sentry who has not been told the war is over.
  if tom_named
    cmp_mari: But he HAS been told, now. Master Cartwright went home. I am informed the dog has moved from the door to the foot of the bed, and has not got up for a day and a night, and that nobody has the heart to make him. He is off duty. He held the post nine years. I have known empires with less to their credit.
  else
    cmp_mari: So he waits. I do not pity him. He is very foolish and very faithful, and few can say both. If ever you learn the name of his man, {wren}, tell me. I should like to be the one to carry word. I think a dog would take it best from someone who is also not entirely here.
  give cmp_button_collar
  cmp_mari: His old collar. He wished you to have it; I read it in the way he dropped it on your boot. And I have a thing to ask of you in return for nothing at all. I know Dusk and I know the Blank. I am made of endings. I should like to learn one thing that is not one.
  cmp_mari: Show me the little light. The first one, that your Order teaches children. I watched you do it in the dark. ... Like that? Oh. Oh, it is warm in the middle. Like the bread.
  learn mari dawn1
  give seed_will
  give seed_life
  xp 3500
  quest cmp_dog 100
  cmp_mari: Do not pity us, {wren}. We were very foolish and very happy. But we did not have dogs, and I am no longer certain we had the second thing either.
