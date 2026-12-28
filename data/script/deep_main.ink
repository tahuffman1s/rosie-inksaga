# Quire 3: Ink Runs, Stone Stays. The main quest of the Deepholds (mq03):
# Brakka at the gate, the Moot of Seven Hammers, the Underway, the Forge of the Wyrm.

[quest mq03]
name = Ink Runs, Stone Stays
past = Brakka led you into Gravenhold through the old mines. You faced the Wyrm in its forge and brought back the Plume of Stone.
kind = main
region = The Deepholds
level = 10
stage 10 = The Moot, the council of Gravenhold, has voted to shut the city's gate. Someone in Cinderfoot is throwing rocks at it. Take the Gate Road north out of town and find out who.
stage 20 = Brakka Ironvow knows a way into Gravenhold: the Old Seventh Gallery, at the bottom of the Cinderfoot Mines, east of town.
stage 30 = You are inside Gravenhold. Put the Royal Writ before High Graver Dorrin in the Moot Hall, at the head of the great avenue.
stage 40 = The Moot will vote on whether you may go down. You need four Hammers and you have one. Win over Hroda of Tallies, Thrain of Lore and Bryndis of Hearths in their halls on the upper street, or tell Dorrin you are going down anyway.
stage 50 = Three Hammers are on your side. Go back to the Moot Hall and have Dorrin call the vote.
stage 60 = The Underway is open to you, behind the sealed door in the north-east of Gravenhold. The Forge of the Wyrm is at the bottom of it.
stage 70 = Dame Isolde has come for the Plume too, alone. You have a truce until the floor of the Forge. The Plume of Stone lies under the sleeping Wyrm.

[item plume_stone_item]
name = The Plume of Stone
kind = key
price = 0
desc = A grey stone feather from the First Pen, very heavy. The gods gave it to the Dvarrin, who hid it under a dragon.

[item grv_pebble]
name = A Word-Pebble
kind = key
price = 0
desc = A smooth river pebble with one word carved on it: MORE. Every Dvarrin child gets a pebble with the first word they ever said, and keeps it for life.

# ---------------------------------------------------------------- arriving

[script cdf_arrive]
script:
  if cdf_strike
    run cdf_nine_stones
  if q.cdf_plot >= 100 and !cdf_plot_told and !cdf_pinks
    set cdf_pinks
    tile cdf_town 4,14 *
    tile cdf_town 6,14 *
  if has_writ and !cdf_q3_begun
    set cdf_q3_begun
    if chapter < 3
      set chapter 3
    title "Chapter Three" "Ink Runs, Stone Stays"
    * Cinderfoot lies where the High Road ends and the mountain begins. It has slate roofs and heaps of mine waste, and it smells of coal smoke.
    scene look 25,4
    * Above the town, the Gate Road goes up to the huge grey door of Gravenhold, in the mountain. The door is shut.
    scene fly slab 29,4 26,0
    * Something large and flat goes north through the air. A moment later there is a loud crash from the mountain.
    "A voice, uphill, delighted": SERVED!
    if party corwin
      corwin: Somebody's attacking the Dvarrin with one catapult. That's brave.
    if party saffi
      saffi: That was a paving slab, and it had writing on it. Who throws a letter that size?
    if party elowen
      elowen: I had forgotten how loud the stone folk are.
    quest mq03 10

[script grv_arrive]
script:
  if q.grv_anvil >= 100 and !grv_anvil_stands
    set grv_anvil_stands
    tile grv_city 42,25 n
  if !grv_arrived
    set grv_arrived
    * The gallery opens into an enormous cavern. This is Gravenhold, the city of the Dvarrin, built inside the mountain.
    * The streets are wide enough for six carts, with huge pillars on both sides. Furnaces glow in the east. Every wall is carved with words, as high as a hand can reach.
    if party brakka
      brakka: There. THAT is a ceiling. You surface folk have to put up with weather. We don't.
    if party saffi
      saffi: There's writing everywhere. The whole city is one big book. I take back everything I said about Dvarrin not reading. Don't tell them I said it.
    if party corwin
      corwin: I came here once with the old King's embassy. They gave us a hall, a cask of beer and a list of things we weren't to lean on. Good hosts.
    if party elowen
      elowen: No leaves, no wind, no moon. How do they know when to sleep?
    scene come grv_gatewarden hero
    * A guard in a grey coat trots down the street. He sees who is leading you, sighs, and slows to a walk.
    "Wicket-Warden": Runesmith Ironvow. You are outside. Our record says you are outside.
    if party brakka
      brakka: Then the record's wrong, Hafr. Correct it. And the Moot shut the GATE. Does the law say anything about the wicket, the small door next to it?
      "Wicket-Warden": ...No. It does not mention the wicket.
      brakka: Then the wicket can be opened, and my friends may come and go by it. They're an embassy. You don't want to make an embassy leave through the mines.
    else
      scene come cdf_brakka hero
      * Brakka has hurried up from the camp. She is out of breath.
      cdf_brakka: Then the record's wrong, Hafr. And the Moot only shut the GATE. The law doesn't mention the wicket, the small door next to it. My friends will come and go by the wicket.
    "Wicket-Warden": All right. I will have the wicket unbarred. And I will write down that you argued with me.
    scene leave grv_gatewarden
    scene hide cdf_brakka
    set grv_gate_open
    * The small door beside the Great Gate is now open. You can walk between Gravenhold and Cinderfoot by the Gate Road.
    quest mq03 30

# ---------------------------------------------------------------- Brakka at the gate

[npc cdf_brakka]
name = Brakka Ironvow
sprite = char.brakka
face = face.brakka
script:
  if !cdf_brakka_met
    set cdf_brakka_met
    * A broad, strong Dvarrin woman stands with one boot on a catapult, looking uphill. Beside her is a neat stack of stone slabs, all covered in small carved letters.
    * She has a big hammer on her back. Metal tags in her braid jingle when she turns.
    scene fly slab 29,4 26,0
    cdf_brakka: Dead centre! Did you see it? Just left of the hinge, where the bailiff stands. That counts as delivered to the gate. I know the law, and I say it counts.
    choice
      "What are you doing?"
        cdf_brakka: I'm taking my uncle to court. That's Dorrin Flintlaw, the High Graver, who leads the Moot. The Moot too. All Seven Hammers. These slabs are my complaint. Nineteen points. I kept it short.
      "You're throwing rocks at a mountain."
        cdf_brakka: I'm not throwing rocks. I'm DELIVERING LETTERS. We Dvarrin write on stone, so our letters are heavy.
      "Is that legal?"
        cdf_brakka: HA! Now THAT is the right question. Sit down. No, stand. I've used the bench as a weight for the catapult.
    cdf_brakka: The Moot voted to shut the Great Gate, to keep the Fading out. It was my own uncle's idea. I went to complain, and the bailiff wouldn't take my slab. "Gate's shut, Brakka. I can't accept it."
    cdf_brakka: Well. The law says a complaint must be delivered to the gate. It doesn't say it has to be carried there. It doesn't say it has to be done gently.
    cdf_brakka: That was the twelfth slab. They say none of them count, because they're stuck in the gate.
    if party corwin
      corwin: Twelve. And the gate?
      cdf_brakka: There's a dent in it with my handwriting in it, backwards. I'm rather proud of that.
  elif !cdf_q3_begun
    cdf_brakka: Still here? Good, hold this lever. No, not that one! That one's holding everything up.
  if !cdf_q3_begun
    cdf_brakka: You look like you're here on business, though. Have you got a letter from somebody important? A seal, a stamp, anything with a crown on it?
    cdf_brakka: No? Then you can't help me yet. Come back when somebody important has given you papers. I'll be here. I've got forty slabs.
    end
  cdf_brakka: Now then. You're not from Cinderfoot, and you're not from the mining Company. What brings you here?
  choice
    "The Crown of Caldermark sent us. We need to reach the Plume of Stone."
      * You show her the Royal Writ. She takes it between two fingers, as if it were dirty.
    "We carry the Princess's writ. It opens every border."
      * You hold out the Writ. She takes it between two fingers, as if it were dirty.
    "We light lamps. Lately we do a lot of other things too."
      cdf_brakka: Ha! Show me your papers, then. I can see something official sticking out of that coat.
      * You show her the Royal Writ.
  cdf_brakka: Ink. On sheepskin. One rainy afternoon and nobody could read a word of it.
  cdf_brakka: ...But it's signed by a ruler, and that's a real seal. Hm. Hm! There's a law about embassies. If you carry a foreign ruler's letter, the whole Moot must listen to you.
  cdf_brakka: They can shut the gate on me. They can shut it on twelve slabs. But they're not allowed to shut it on an embassy. If they try, I'll take them to court for that too, and I'll enjoy it.
  if party saffi
    saffi: You want to use us to get yourself inside.
    cdf_brakka: Yes, scholar, I do. You're quick. Do you carve?
    saffi: I write.
    cdf_brakka: We'll fix that.
  cdf_brakka: You want the Plume of Stone. It's under the Wyrm, in the Forge, at the bottom of the Underway. My uncle means to wall up the Underway for good, as soon as the Moot meets again. So you'd better hurry. Lucky you met me.
  choice
    "Is there another way in?"
      cdf_brakka: There's always another way in. The mountain is full of holes. We dug them.
    "The gate's shut. You said so yourself."
      cdf_brakka: The GATE is shut. I've read exactly what they voted for, and it says nothing about mines.
    "Then get us inside."
      cdf_brakka: Straight to the point. I like that.
  cdf_brakka: Go to the Cinderfoot Mines, east of town. They belong to the Company, and they're four levels deep. At the bottom is the Old Seventh Gallery. At the end of that, a wall stands between the Company's tunnels and ours.
  cdf_brakka: I built that wall, eleven years ago. I built it badly, on PURPOSE, in case I ever fell out with my family. We can knock it down.
  if party elowen
    elowen: You built a weak wall to guard your own people, and told no one for eleven years.
    cdf_brakka: I wrote it down, forest-lady. The note's in my own strongbox. Nobody ever asked to see it.
  cdf_brakka: One condition. I come with you. You don't know the tunnels and you don't know the Moot. And there are things down there with claws. I've got a big hammer. Its name is Counter-argument.
  choice
    "We'd be glad of you."
      cdf_brakka: Course you would. I'm good company. Ask anyone I haven't taken to court.
    "What do you get out of it?"
      cdf_brakka: I get inside. Then I get to speak in the Moot, with somebody they have to listen to. That's all I want.
    "Fine. Keep up."
      cdf_brakka: HA! Keep up, says the one with the long legs. I've walked under this mountain since before your grandmother was born. You keep up.
  * She pulls a pin out of the catapult so that nobody else can fire it, and pats the frame.
  cdf_brakka: Jory! Look after the catapult. If anyone from the Company asks, it's evidence. And nobody moves the slabs. They're in order.
  join brakka
  set brakka_joined
  * Brakka Ironvow joins the party.
  if party corwin
    corwin: Ser Corwin Hale. I hold the shield.
    cdf_brakka: Brakka Ironvow. I hold grudges. We'll get on.
  quest mq03 20
  * The Cinderfoot Mines are now open to you, east of town.

[npc cdf_loader]
name = Jory Pask
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if !brakka_joined
    cdf_loader: I load the catapult. I get tuppence a slab, and my ears are ringing. She carves them at night. I don't think she ever sleeps.
    cdf_loader: Stand back from the arm, would you? It goes off by itself sometimes.
  elif !plume_stone
    cdf_loader: I'm to look after the catapult. She says it's evidence. I asked her what of, and she wouldn't say.
    cdf_loader: Quietest week we've had since she came. The dogs have stopped hiding.
  else
    cdf_loader: They say she got in, and shouted at the Moot till they listened. Course she did. I've still got twenty-eight of her slabs here. I'm not touching one till she tells me to.

# ---------------------------------------------------------------- the Seventh Gallery

[script dph_wall_falls]
script:
  scene shake
  set dph_wall_down
  tile dph_mines_4 5,4 z
  tile dph_mines_4 7,4 z

[script dph_seventh_gallery]
script:
  if dph_wall_down
    end
  * The Old Seventh Gallery ends at a wall of smooth, square stones. There is no door and no handle. A line of runes is cut across it, low down, at the height of a Dvarrin's eyes.
  if party brakka
    brakka: "Here ends the holding of the Cinderfoot Company. Beyond lies Gravenhold. Turn back." I carved that. Lovely letters, aren't they?
    brakka: Now. Third row from the floor, fourth block from the left. I left the mortar out. I told the foreman it was a special kind you couldn't see.
    * She sets the head of her hammer against the block and leans on it.
    run dph_wall_falls
    * The block slides out and drops, and most of the wall falls down after it.
    brakka: HA! Eleven years, and it never moved till I wanted it to. THAT is good work.
  else
    scene stand cdf_brakka near
    * Brakka has come running from the camp, with her hammer in her hands.
    cdf_brakka: You'd have stood there for ever. Third row, fourth block. Mind your toes.
    run dph_wall_falls
    * She pushes one block with the head of her hammer. It slides out, and most of the wall falls down after it.
  if party saffi
    saffi: You spoiled a border wall on purpose, in case you got into a quarrel.
    cdf_brakka: I left myself a way back in. That's different. I can name you nine court cases that say so.
  if party corwin
    corwin: I've seen castles taken with more trouble than that.
  * When the dust clears you feel warm air and see lamplight. Far away, thousands of hammers are ringing.

# ---------------------------------------------------------------- the Moot of Seven Hammers

[npc grv_dorrin]
name = High Graver Dorrin Flintlaw
sprite = char.dorrin
face = face.dorrin
script:
  if q.mq03 < 30
    grv_dorrin: The Moot is not meeting now. When it meets you may stand where petitioners stand, and we will hear you, and we will say no.
  elif q.mq03 == 30
    run grv_moot_scene
  elif q.mq03 == 40
    if grv_swayed >= 3
      quest mq03 50
      run grv_vote_scene
      end
    grv_dorrin: The vote will be held when you ask for it, lamplighter, and not before. That is your right. I respect people's rights, even when I don't like the people.
    if grv_swayed == 0
      grv_dorrin: So far you have Farwalker and nobody else. One Hammer. If you ask for the vote today you will lose, and you can be home before the rain.
    elif grv_swayed == 1
      grv_dorrin: I hear one of the three has changed sides. With Farwalker that makes two. You need four.
    else
      grv_dorrin: Two of the three. Hm. You are more trouble than you looked. My niece is just as much trouble as she always was.
    choice
      "Who can still be swayed?"
        grv_dorrin: It is not my job to help you. ...Tallies, Lore and Hearths. Everyone in the hold knows that. Their halls are on the upper street, west of this door. Barrowlock and Deepdelve are with me, and they will stay with me.
      "Why seal the mountain?"
        grv_dorrin: Forty of my hall-guard swore an oath, and it was carved on the fourth row of the Wall. Last month that row went white between one bell and the next. The Fading took it. The forty woke with blank tags and no memory of their oath.
        grv_dorrin: I cannot fight that, or arrest it. But I can put a mountain between it and my people, and I will.
      "We're going down. Vote or no vote."
        run grv_defy_scene
      "Not yet."
        grv_dorrin: Then get off the petitioners' stone. You are wearing it out.
  elif q.mq03 == 50
    run grv_vote_scene
  elif !plume_stone
    if moot_swayed
      grv_dorrin: You have leave to go. It is carved. I watched it done. The seal is off the Underway door, north-east of here, past the spring.
      grv_dorrin: The Wyrm sleeps on the Plume. Do not wake it. If you wake it, do not lose.
    else
      grv_dorrin: You broke a seal of the Seven Hammers. My niece struck the blow and you stood by. It has been written down.
      grv_dorrin: ...The guard at the Underway has orders not to see you. That is all I will do. It is more than the law allows, so do not thank me for it here.
  else
    run grv_dorrin_after

[script grv_moot_scene]
script:
  * The Seven Hammers sit in a half circle, each with an anvil. The Dvarrin vote by striking the anvils with a hammer.
  * In the highest seat is an old Dvarrin with a long white beard full of metal tags. He is reading a slab on his knee and does not look up.
  grv_dorrin: Usher. There is a draught in here. I believe it is my niece.
  scene stand cdf_brakka 8,5
  if party brakka
    * It is.
  else
    * It is. Brakka has come up from the camp in a great hurry. Two guards are still shouting after her.
  cdf_brakka: Brakka Ironvow, runesmith! I speak for the embassy of Caldermark, which is standing behind me. The law says this whole Moot has to listen to it. Good afternoon, Uncle.
  grv_dorrin: Twelve slabs, Brakka.
  cdf_brakka: Thirteen. One fell short and killed a goat. I've paid the owner.
  grv_dorrin: Let the embassy show its letter.
  scene walk grv_moot_clerk grv_dorrin
  * The clerk carries the Royal Writ to the high seat on a slate, so that nobody has to touch it. Dorrin reads it at arm's length.
  grv_dorrin: Rosalind of Caldermark. The Candle King's girl. Nice handwriting, for ink. What does Caldermark want from Gravenhold?
  choice
    "The Plume of Stone. Before the Redactors reach it."
      grv_dorrin: The Plume is not mine to give. It was only left with us to guard.
    "We ask leave to go down the Underway to the Forge."
      grv_dorrin: That is the one road I mean to close for ever.
    "We need your help. The Fading will reach everyone in the end."
      grv_dorrin: You say it more plainly than my Moot has in a month. It does not change my mind. But I have heard you.
  grv_dorrin: You have walked in on a debate, so hear what it is about. I, Dorrin Flintlaw, propose this. We fill the Great Gate with stone. We seal the Underway at the first stair. Then Gravenhold waits inside the mountain until the Fading is over.
  "A Hammer, broad and scarred (Skaldi Barrowlock, of Gates)": I agree. A gate is only a hole in the wall. Fill it.
  "A Hammer, grey with rock-dust (Ulf Deepdelve, of Seams)": I agree too. I have men who cannot read the tags in their own beards any more. Shut the Fading out.
  "A lean Hammer in a travelling cloak (Kettil Farwalker, of Roads)": And I say no, as I have said no every day for a month. You can't shut it out. It is already inside, on the fourth row of our own Wall.
  cdf_brakka: Uncle, you can't keep out FORGETTING with a wall! What'll you do, carve "we are still here" on the inside of the door?
  grv_dorrin: If I have to. Stone stays.
  cdf_brakka: Stone stays. And who'll be left to read it?
  * The clerk's chisel stops.
  grv_dorrin: ...The embassy may ask its question. Farwalker will put it to the Moot for you.
  "Kettil Farwalker": I propose that the embassy of Caldermark may go down the Underway to the Forge, and that nobody seals the gate or the stair while they are below.
  grv_dorrin: You need four Hammers, and you have one. Barrowlock, Deepdelve and I are three against. That leaves Tallies, Lore and Hearths, who have not voted on anything for a month.
  "A Hammer with a stone abacus (Hroda Geldspar, of Tallies)": Tallies does not vote while there is a debt unpaid. There is a debt unpaid.
  "A very old Hammer, eyes shut (Thrain Echohall, of Lore)": Lore is bored. When somebody entertains me, I will vote.
  "A Hammer with their head down (Bryndis Coalbraid, of Hearths)": Hearths is not listening. I have troubles of my own.
  grv_dorrin: Then you may go and talk to each of them in their own hall. That is the custom. The Moot will rest until you ask for the vote, or until you leave. I would leave. Usher, the hammers.
  scene shake
  * Seven hammers ring once on seven anvils, and the meeting is over.
  scene leave grv_hroda_seat grv_thrain_seat grv_bryndis_seat
  if party corwin
    corwin: Three votes. I've known castles that were easier to win.
  if party saffi
    saffi: An unpaid debt, a bored old man and a grieving woman. We can do this. But somebody else should talk to the grieving woman. I always say the wrong thing.
  if party elowen
    elowen: My people shut their wood as well. It came in anyway.
  "Kettil Farwalker": Lamplighter. Come and talk to me when the hall clears. I am the only vote you have, and I would like some more.
  set grv_moot_met
  scene hide cdf_brakka
  quest mq03 40

[script grv_sway_count]
script:
  add grv_swayed 1
  rep graven 3
  if q.mq03 != 40
    end
  if grv_swayed >= 3
    * You have Tallies, Lore and Hearths. With Farwalker of Roads, that is four Hammers out of seven.
    quest mq03 50
  elif grv_swayed == 2
    * You have won over two of the three. You need one more.
  else
    * You have won over one Hammer. You need two more.

[script grv_vote_scene]
script:
  scene stand grv_openhand 3,10
  scene stand grv_carver 5,10
  scene stand grv_advocate 11,10
  scene stand grv_deepener 13,10
  * The usher bangs on the floor. The seven Hammers sit at their seven anvils. Every bench is taken, and people are standing out in the street to hear the vote.
  grv_dorrin: The embassy of Caldermark asks leave to go down the Underway, with the gate and the stair kept open while they are below. Strike once for no, twice for yes. Clerk, call the Hammers.
  "Clerk of the Moot": Barrowlock, of Gates.
  "Skaldi Barrowlock": Against. (He strikes once.)
  "Clerk of the Moot": Deepdelve, of Seams.
  "Ulf Deepdelve": Against. And I hope I am wrong. (He strikes once.)
  "Clerk of the Moot": Farwalker, of Roads.
  "Kettil Farwalker": For, as on every day this month. (He strikes twice.)
  "Clerk of the Moot": Geldspar, of Tallies.
  "Hroda Geldspar": The debt is settled. I have no more reason to wait. For. (She strikes twice.)
  "Clerk of the Moot": Echohall, of Lore.
  "Thrain Echohall": Someone gave me an answer in my own hall, and I can't stop thinking about it. Let them go and find out more. For. (He strikes twice, and then once more because he is enjoying it.)
  "Clerk of the Moot": Coalbraid, of Hearths.
  * Bryndis Coalbraid looks at a small smooth pebble in her hand. She puts it away in her breast pocket and picks up her hammer.
  "Bryndis Coalbraid": More. (She strikes twice.)
  "Clerk of the Moot": ...Does the Hammer of Hearths mean "for"?
  "Bryndis Coalbraid": I mean what I said. Carve it the way I said it.
  "Clerk of the Moot": Four for. High Graver, your vote.
  * Dorrin Flintlaw looks at his niece. He turns his hammer round in his hand.
  scene shake
  * He strikes once, very hard.
  grv_dorrin: Against. That is four to three. The embassy has won.
  grv_dorrin: My own plan must wait until the embassy comes back, or does not. The seal comes off the Underway within the hour. Carve it.
  scene stand cdf_brakka 8,5
  if party brakka
    brakka: HA! THAT is how you win an argument!
    grv_dorrin: You won by one vote, niece. Don't count on it next time.
  else
    cdf_brakka: HA! THAT is how you win an argument!
    grv_dorrin: You won by one vote, niece. Don't count on it next time.
  scene leave grv_openhand grv_carver grv_advocate grv_deepener
  scene walk grv_dorrin hero
  scene face grv_dorrin hero
  * Dorrin has come down from the high seat. He is shorter than he looked up there.
  grv_dorrin: Lamplighter. I voted against you, and I would do it again. There are nine thousand people under this roof. If I make a mistake, they pay for it.
  choice
    "You're not wrong to be afraid."
      grv_dorrin: Afraid? I have nine thousand people to feed. ...Yes. Well. The clerk can leave that out.
    "You only lost by one. They nearly agreed with you."
      grv_dorrin: Nearly is no use to me. Go on, before I ask for a second count.
    "Let us go down and find out if you're wrong."
      grv_dorrin: Hm. You sound like my niece. You have spent too long with her.
  grv_dorrin: The Wyrm sleeps on the Plume. Do not wake it. If you do wake it, do not lose.
  grv_dorrin: And bring my sister's daughter back up alive. I have not finished arguing with her.
  scene hide cdf_brakka
  set moot_swayed
  rep graven 10
  xp 900
  quest mq03 60
  * The Moot has given you leave. The Underway door, in the north-east of Gravenhold, is unsealed.

[script grv_defy_scene]
script:
  grv_dorrin: Say that again, slowly, so that the clerk can carve it.
  choice
    "We are going down the Underway without the Moot's leave."
      * The clerk's chisel taps four times and stops.
    "...No. Not yet. We'll try to win the vote."
      grv_dorrin: Then I did not hear it, and neither did the clerk. Did you, clerk?
      "Clerk of the Moot": I was sharpening my chisel, High Graver.
      end
  scene stand cdf_brakka hero
  if party brakka
    * Brakka steps up beside you.
  else
    * Brakka has come in from the street. She has heard every word.
  cdf_brakka: And I'm going with them. Carve that too.
  grv_dorrin: Niece. There is a seal of the Seven Hammers on that door. If you break it, you break the law of the whole Moot. I must cut the oath-tags from your beard. All of them.
  cdf_brakka: Those are my oaths, Uncle. Do you know what my grandmother would do to me?
  grv_dorrin: She was my mother. I know exactly what she would do.
  cdf_brakka: Then cut them off neatly. I'll want them back one day.
  scene leave cdf_brakka
  * Nobody stops her. Dorrin Flintlaw keeps looking at the place where she stood.
  grv_dorrin: ...Lamplighter. The guard on the Underway door goes off watch at the next bell. The guard who takes over will be late. I will see to that. I am not helping you. Go away.
  fx dark
  warp grv_city 42,6
  scene hide grv_seal_guard
  scene stand cdf_brakka 42,3
  scene face cdf_brakka 42,2
  * A little later, at the Underway door. The guard has gone. Brakka lifts her hammer over the seal of the Seven Hammers.
  scene shake
  set grv_seal_broken
  * It breaks. The noise rings through the whole hold.
  if party corwin
    corwin: Somebody find her a drink.
  if party elowen
    elowen: Where will she sleep now?
  scene walk cdf_brakka hero
  scene hide cdf_brakka
  set grv_moot_defied
  rep graven -10
  quest mq03 60
  * The seal is broken. The Underway is open, in the north-east of Gravenhold. The Moot of Seven Hammers will remember that you broke its law.

[script grv_dorrin_after]
script:
  if !grv_dorrin_thanked
    set grv_dorrin_thanked
    * Dorrin Flintlaw looks at the grey feather for some time. He does not ask to hold it.
    grv_dorrin: So that is what the dragon was sleeping on. I thought it would be bigger.
    if moot_swayed
      grv_dorrin: I have taken back my plan. Nobody will wall up the gate. It stays a gate.
      grv_dorrin: When you send word, lamplighter, Gravenhold will march to help you. We will be slow and we will complain, but we will come. You have my promise.
      give gold_ingot
      rep graven 10
    else
      grv_dorrin: You broke the law of this Moot, and you came back with the Plume in your hand. No law says what I should do about that. I was up all night looking.
      grv_dorrin: I have cut off my niece's oath-tags, neatly, as she asked. Gravenhold will not march to help you. The Moot would never vote for it. But the wicket stays open to you. That much I can give.
      give silver_ingot
    if party brakka
      brakka: Uncle. I asked you who'd be left to read it. I've been thinking. We will. That's our job.
      grv_dorrin: ...You were a loud child. You argued with your porridge.
    xp 400
  else
    if moot_swayed
      grv_dorrin: The masons have started a new row on the Wall, over the white part. At the top it says: THESE THINGS WERE SO. Under it go the names of everyone who can no longer read their tags. It is not a law. The clerk has complained about that twice.
    else
      grv_dorrin: The Moot meets tomorrow, and the day after, and we will still be arguing. Go and do your work, lamplighter.

# ---- the four Hammers who sit in the hall

[npc grv_kettil]
name = Kettil Farwalker, Hammer of Roads
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if q.mq03 < 40
    grv_kettil: I'm Farwalker, Hammer of Roads. I think we should keep our roads open. Not many here agree with me at the moment.
  elif q.mq03 == 40
    grv_kettil: Listen. I have walked to Zahirat and to Port Sable, and I saw white patches in both. A door does not keep the Fading out. Dorrin knows that. But he has nine thousand lives to look after, and a shut door makes him feel safer.
    grv_kettil: Three Hammers have not made up their minds. Each of them has a small trouble of their own. Help with that, and they will vote for you.
    choice
      "Tell me about Hroda of Tallies."
        grv_kettil: Geldspar keeps the hold's accounts, and she is very strict. Cinderfoot owes us three hundred marks for pumping out a mine, or perhaps they paid it. The stone that says so has gone white. Settle that debt and she has no more reason not to vote.
      "Tell me about Thrain of Lore."
        grv_kettil: Echohall is over three hundred years old and everything bores him, except riddles. He will ask you three. Get two right and he is yours. If you lose, insult him a little and he will let you try again.
      "Tell me about Bryndis of Hearths."
        grv_kettil: Coalbraid's son worked in the Company's mines. Six years ago a roof fell on him in the Seventh Gallery. They never found his word-pebble. Every Dvarrin has one, with their first word on it. That is why she votes to shut out the surface.
        grv_kettil: The kobolds in those mines carry off anything that shines. They live on the second level, the miners say. I would look there.
      "And if I can't sway them?"
        grv_kettil: Then you can tell Dorrin to his face that you are going down anyway. Brakka will break the seal, and I will lose the only friend I have in this hall. It would work. But please don't.
  elif q.mq03 == 50
    grv_kettil: Four. I counted three times on my fingers. Tell Dorrin to call the vote before somebody changes their mind. Thrain often does.
  elif moot_swayed
    grv_kettil: For a month I was the only one who voted my way. Now we have won! I will have the Gate Road swept. Somebody has left a great many slabs on it.
  else
    grv_kettil: You broke the seal. I understand why, but I am still angry. Come back alive with the feather, and I will speak up for you in the Moot.

[npc grv_skaldi]
name = Skaldi Barrowlock, Hammer of Gates
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
script:
  if plume_stone and moot_swayed
    grv_skaldi: You came back alive. I had already cut the stone for your grave. I can use it as a doorstop.
  elif plume_stone
    grv_skaldi: You broke a seal that I set with my own hands. I am angry about it. But you were right to go.
  elif q.mq03 >= 60 and moot_swayed
    grv_skaldi: I voted against you and I lost. So the door is open, and I will make sure it stays open.
  else
    grv_skaldi: Barrowlock, Hammer of Gates. Don't try to change my mind. I have guarded this gate for sixty years. Bad things come in through gates, so I want it shut.
    grv_skaldi: She has thrown twelve slabs at my gate. I had each one brought in and stacked. It is good stone, and her lettering is very fine.

[npc grv_ulf]
name = Ulf Deepdelve, Hammer of Seams
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.5
script:
  if plume_stone
    grv_ulf: My forty with the blank tags want to swear their oath again, on new stone. They want you as their witness, lamplighter, because the Fading can't erase you. Will you do it? ...Not today. When there is time.
  elif q.mq03 >= 60
    grv_ulf: You'll pass my old diggings on the second stair of the Underway. We left our tools there. We left in a hurry, and I can't remember why. It keeps me awake at night.
  else
    grv_ulf: Deepdelve, Hammer of Seams. I am against you, and I will tell you why. I have a miner, Garm, who has worked for me forty years. Last week he asked me his wife's name. She was standing next to him, holding his hand.
    grv_ulf: If a wall will keep that out, I will build the wall myself. If it won't, please don't tell me today.

[npc grv_moot_clerk]
name = Clerk of the Moot
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if has dph_petition
    * You put Grindle's heavy slab on the clerk's desk. The desk creaks. The clerk reads the bitten letters twice.
    grv_moot_clerk: "I GRINDLE KEEP THE ROAD. I ASK TO BE WRIT DOWN AS KEEPING IT." A proper request, on stone, from someone who has lived here eighty years. Our law does not say a road-keeper must be a Dvarrin. It does not say anything about trolls. So he may be one.
    grv_moot_clerk: There. I have carved it. Grindle, Keeper of the Second Stair. His pay is one cheese a month, lowered on a rope. The Hammer of Roads will be happy to sign. Tell Grindle he is in the record.
    take dph_petition
    quest dph_toll 20
    end
  if q.mq03 < 40
    grv_moot_clerk: If you want to ask for something, stand on the stone marked PETITIONS. If you want to complain, stand on the one marked GRIEVANCES. Brakka Ironvow has a stone of her own.
  elif q.mq03 < 60
    grv_moot_clerk: I carve down every word that is said here. When Brakka speaks I use the big chisel, because she shouts.
  elif grv_moot_defied
    grv_moot_clerk: "And I'm going with them. Carve that too." I did. My hand was shaking, and I cut it deeper than any other line on the slab.
  else
    grv_moot_clerk: Four to three. I have carved closer votes than that. My wrist still hurts.

[npc grv_moot_usher]
name = Usher of the Hammers
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.2
script:
  if q.mq03 < 40
    grv_moot_usher: You may wear weapons in the Moot, but you may not draw them. It is carved over the door. Nobody reads it till afterwards.
  elif plume_stone
    grv_moot_usher: I have let a hundred embassies into this hall. You are the first who did what they said they would do. Well done.
  else
    grv_moot_usher: When she came in, the High Graver called her a draught. It's the first joke he has made in here in forty years, and I wasn't allowed to laugh.

# ---- the three who can be swayed (in their halls until the vote; then in their seats)

[npc grv_hroda]
name = Hroda Geldspar, Hammer of Tallies
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.mq03 < 40
    grv_hroda: The Tally-Hall is open for payments from the first bell to the ninth. It is not open for chatting. The Moot meets soon. Whatever you want, ask there.
  elif grv_sway_debt
    grv_hroda: The debt is settled and the new stone is being cut. You have my vote. Go and tell Dorrin to call it.
  else
    if !grv_debt_known
      set grv_debt_known
      grv_hroda: You are the embassy. You have come to tell me the world is ending, and that I should vote for you because of it. Everyone tells me that. I only care about accounts.
      grv_hroda: Forty-one years ago this hold pumped the water out of the Cinderfoot Company's Fourth Level. The price was three hundred marks of silver. The Company says it paid, and shows me a piece of PAPER. Anyone can write "paid" on paper.
      grv_hroda: There was a receipt-stone, set in the Wall of Law where everyone could see it. Go and look at it now. I will wait.
      grv_hroda: Without a receipt it is still a debt. I will not vote to open this hold to people who owe us money. It has nothing to do with the Fading.
    else
      grv_hroda: Three hundred marks, forty-one years, and one stone that has gone white. Well?
    choice
      "The embassy will pay it. Three hundred." if gold >= 300
        gold -300
        grv_hroda: You are paying somebody else's debt. I think it may have been paid already, but I cannot prove it, so I cannot write it down.
        grv_hroda: Received from the embassy of Caldermark: three hundred, in full. It will be on the Wall by the ninth bell. You did not even haggle. That was generous. You have my vote.
        set grv_sway_debt
        set grv_debt_paid
        run grv_sway_count
      "I can read the white patch. The receipt is still there." if grv_debt_seen
        grv_hroda: Can you? Half the hold says they remember what was on it. They all remember it differently.
        grv_hroda: Every receipt-stone has the mason's mark at the bottom. Hardly anyone outside this hall knows those marks. Tell me the mark at the foot of that stone.
        choice
          "A hammer inside a ring."
            grv_hroda: That is the mark on our small coins. You looked in your purse and guessed. Out. Come back when you have looked at the wall.
          "Three chevrons and a dot."
            * Hroda Geldspar has been counting on her stone beads all this time. Now she stops.
            grv_hroda: That is old Vigdis Marrowcut's mark. She has been dead for thirty years. It is on six stones in the hold and not in any book. ...What did it say above the mark?
            * You tell her: PAID IN FULL, THE CINDERFOOT COMPANY, THREE HUNDRED MARKS, FOR THE PUMPING OF THE FOURTH LEVEL. WITNESS THIS STONE.
            grv_hroda: Then they did pay, and I knew it. Then the stone went white and I forgot. For a month I have been asking honest people for money they did not owe.
            grv_hroda: It made a liar of me. Me! And you can still read what it took. I was going to leave you standing outside the gate.
            grv_hroda: Clerk! Cut a new stone. "Paid in full. Witnessed by the lamplighter." You have my vote. Don't thank me. The sums are right now, that is all.
            set grv_sway_debt
            rep graven 5
            xp 300
            run grv_sway_count
          "A key over a wave."
            grv_hroda: That is the stamp of a shop in Port Sable. I have it on forty crates of lamp oil. Out, and look at the wall before you come back.
      "I'll go and look at the stone."
        grv_hroda: Do. It is the third panel of the Wall of Law, west of the great avenue. It is the white one. I am sorry to say there are several white ones.
      "Has Cinderfoot offered to pay again?"
        grv_hroda: Their agent offered me half, "to close the matter". Half is no good. Either it is all paid or it is not.

[npc grv_hroda_seat]
name = Hroda Geldspar, Hammer of Tallies
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.mq03 < 40
    grv_hroda_seat: The Moot is sitting. Speak to the High Graver first. He is the one with the beard.
  elif q.mq03 == 50
    grv_hroda_seat: I am in my seat with my hammer in my hand. We are only waiting for the High Graver to call the vote. He is sitting just there.
  elif plume_stone
    grv_hroda_seat: I have started a new ledger. On the left I write what the hold still has. On the right I should write what we have lost. I have asked on every street, and nobody can tell me.
  else
    grv_hroda_seat: Your vote cost the hold nothing. That is a very good bargain.

[npc grv_thrain]
name = Thrain Echohall, Hammer of Lore
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.mq03 < 40
    grv_thrain: Hush. I am listening to the echoes in this hall. I like them. ...The Moot? Is it today? It always seems to be today.
  elif grv_sway_riddle
    grv_thrain: A name that has been erased. Hm. I keep thinking about it. I set out two cups again this morning, and I still don't know who the second one is for. But at least I know now that there was somebody.
  else
    if !grv_riddle_met
      set grv_riddle_met
      grv_thrain: Ah, the petitioner. You will tell me the world is being rubbed out. They all tell me that. I am three hundred and twelve years old, and people have always said the world was ending.
      grv_thrain: Don't lecture me. ENTERTAIN me! We will do it the old way, with three riddles. Answer two and you have my vote. If you fail, you may insult me and try again. That is the old way too.
      if party saffi
        saffi: Riddles! At last. Let me...
        grv_thrain: Not you, clever one. You would win too easily. I want your friend, the lamplighter. This hall echoes for everyone, but not for them.
    else
      grv_thrain: You're back. Three riddles, and you need two. We start again from the first one. I can't remember where we stopped.
    choice
      "Ask."
        run grv_riddle_duel
      "Not yet."
        grv_thrain: Then go away and be dull somewhere else.

[script grv_riddle_duel]
script:
  set grv_riddle_score 0
  grv_thrain: Here is the first. It's an easy one.
  grv_thrain: "I have a face that no one kisses and hands that hold nothing. I am struck every hour and never strike back. I tell the whole hold when to stop work and eat."
  choice
    "An anvil."
      grv_thrain: An anvil has no hands. And a good smith strikes it more than once an hour. No.
    "A clock."
      grv_thrain: The shift-clock in the great avenue. Quite right. That is one.
      add grv_riddle_score 1
    "A debtor."
      grv_thrain: Ha! Geldspar would like that. No.
  grv_thrain: Here is the second. It's a miner's riddle. I had it from my grandfather.
  grv_thrain: "Take from me and I grow greater. Add to me and I am less. Every miner leaves one behind him, and no miner ever carried one home."
  choice
    "A debt."
      grv_thrain: If you take from a debt, it gets smaller. No.
    "A beard."
      grv_thrain: Every miner carries his beard home. No.
    "A hole."
      grv_thrain: A hole. The more you take out of it, the bigger it gets. My people know all about holes. That is one for you.
      add grv_riddle_score 1
  grv_thrain: Here is the third. This one is new. It came to me one night last month, and I don't know who made it. I always know who made a riddle.
  grv_thrain: "No hand carved me, yet I was carved. No hall keeps me, yet I was kept. Strike me out and nobody mourns, for nobody knows. And yet one stands in this hall today who would."
  choice
    "A lie."
      grv_thrain: The liar at least would miss a lie. No. ...I had hoped it was that.
    "An echo."
      grv_thrain: I have lived with echoes all my life. I would know a riddle about one. No.
    "A name that has been erased."
      * The old Dvarrin opens his eyes. They are very pale. Your answer echoes round the hall three times.
      grv_thrain: ...Yes. And the one who would mourn is the one who can't be made to forget. That is you.
      grv_thrain: I set two cups on that table every morning. I have lived alone for three hundred years, or I think I have. But there is a second stool, and its seat is worn. I told myself it was just a habit.
      add grv_riddle_score 1
      set grv_riddle_third
  if grv_riddle_score >= 2
    if grv_riddle_third
      grv_thrain: So somebody sat on that stool. Somebody drank out of that cup, and I can't even tell you if they took honey.
      grv_thrain: You have my vote. Go down and find out who is doing this. And if you learn whose cup that is... tell me.
    else
      grv_thrain: Two out of three. That will do. You missed the last one. Never mind. You have my vote.
    set grv_sway_riddle
    xp 300
    run grv_sway_count
  else
    grv_thrain: You didn't get two. A pity. Now you may insult me. Make it a good one. I collect them.
    choice
      "Your riddles are older than your beard, and in worse shape."
        grv_thrain: HA! Not bad. Come back and I will ask you again.
      "A clock would tell better riddles than you."
        grv_thrain: Oh, that is nasty. I like it. Come back and I will ask you again.
      "I'd rather not insult you."
        grv_thrain: Kindness! In a duel! You will never get on in this hold. Come back anyway.

[npc grv_thrain_seat]
name = Thrain Echohall, Hammer of Lore
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.mq03 < 40
    grv_thrain_seat: Hm? Not me. Him, up there.
  elif q.mq03 == 50
    grv_thrain_seat: I am awake. Clerk, write that down. I am not always awake for a vote.
  elif plume_stone
    grv_thrain_seat: I moved the second stool next to the fire, and I talk to it. Don't look at me like that.
  else
    grv_thrain_seat: Go down, go down. And listen on the fourth stair. The Underway has an echo that answers in a voice that isn't yours. I always thought it was a trick of the stone. Now I am not so sure.

[npc grv_bryndis]
name = Bryndis Coalbraid, Hammer of Hearths
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.mq03 < 40
    grv_bryndis: If it's Moot business, the Moot meets soon. If it's about the boy, he's had his supper, whatever he tells you.
  elif grv_sway_heir
    grv_bryndis: It's on the mantel, between his father's pebble and mine. Torvi asked what it says. I told him it says his da was a greedy little boy at table.
  elif has grv_pebble
    * You hold out the pebble from the kobolds' hoard. The Hammer of Hearths stares at it.
    grv_bryndis: Where... No. Don't tell me where. I know. I've known for six years that it was down there somewhere.
    * She turns it to the lamp. There is one word on it. It was cut on the day a child first said it.
    grv_bryndis: "MORE." Hah. He was ten months old and he wanted more porridge. His father laughed so much that he dropped the chisel. He cut it deep, so it would last.
    grv_bryndis: Aske went to work in the Company's mines because he wanted to see more than one mountain. He wanted to know humans, and weather. Then a roof fell on him. I've voted to shut things ever since.
    if party brakka
      brakka: Bryndis. He was the best miner on the Seventh. He might have been High Graver one day. I never told you that. I should've.
      grv_bryndis: You did, Brakka. You carved "COALBRAID HELD THIS ROOF" on the prop where they found him. I've seen it. I should have thanked you.
    choice
      "He sounds like someone I'd have liked."
        grv_bryndis: He'd have liked you too. He liked anybody who was going somewhere.
      "It's still a good word."
        grv_bryndis: It's about porridge. But yes.
      "Will you vote, Hammer?"
        grv_bryndis: You don't waste time. He was like that too. Yes, I'll vote.
    grv_bryndis: You have my vote. Tell Dorrin. And leave me with this for a minute, would you?
    take grv_pebble
    set grv_sway_heir
    xp 300
    run grv_sway_count
  elif cdf_pebble_sold
    grv_bryndis: They tell me a curiosity shop in Cinderfoot is selling a pebble with a Dvarrin word on it. I won't ask how it got there. But I would know it if I saw it, and I would pay any price.
  else
    if !grv_heir_known
      set grv_heir_known
      grv_bryndis: You're the embassy. Sit down. I know what you've come to ask. I'm not against you. There's barley left, if you want it.
      grv_bryndis: My son Aske died in the Company's Seventh Gallery. That's his boy by the hearth, on his stool. We brought his body home. But we never found his word-pebble, and a Dvarrin can't be properly buried without it. It has the first word he ever said.
      grv_bryndis: So there's a stone down there with no word on it. And I vote for shut doors. I know it makes no sense.
    else
      grv_bryndis: It's a pebble the size of a thumb, somewhere in four levels of rock, with kobolds all round it. I know that's a lot to ask. That's why I've never asked.
    choice
      "What does it look like?"
        grv_bryndis: It's a grey river pebble, worn on one side by his thumb. There's one word on it. I won't tell you the word. When you find it you'll know.
      "I'll look for it."
        grv_bryndis: Don't promise. People promised six years ago. Just look. And if there's nothing there, come and tell me so. That would help too.
      "The kobolds carry off what shines. Second level, they say."
        grv_bryndis: Then a kobold has it. Oh, Thale. He'd have laughed at that.

[npc grv_bryndis_seat]
name = Bryndis Coalbraid, Hammer of Hearths
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if has grv_pebble and !grv_sway_heir and q.mq03 >= 40
    * You hold out the pebble from the kobolds' hoard. The Hammer of Hearths stares at it.
    grv_bryndis_seat: "MORE." He was ten months old and he wanted more porridge. I've waited six years for this. And you bring it now, after breaking our law, when I can't even vote for you.
    grv_bryndis_seat: Thank you. Thank you. I can't say any more in here.
    take grv_pebble
    set grv_sway_heir
    rep graven 3
    xp 300
    end
  if q.mq03 < 40
    grv_bryndis_seat: Not now. The High Graver speaks first. That's how it goes in here.
    end
  if q.mq03 == 50
    grv_bryndis_seat: I've got my hammer and I know what I'll say. Tell Dorrin to stop scowling and call the vote.
  elif plume_stone
    grv_bryndis_seat: Torvi wants to go up to Cinderfoot and see some weather. I said yes, quickly, before I could change my mind.
  else
    grv_bryndis_seat: Go carefully on the stairs. And come back, please.

[npc grv_seal_guard]
name = Warden of the Seal
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.1
script:
  if q.mq03 < 40
    grv_seal_guard: This is the Underway. The Seven Hammers sealed it, with lead and a very big stone. Nobody goes down, and nothing comes up. So far that has worked.
  else
    grv_seal_guard: They say the Moot is thinking about your request. Until they say yes, I can't let you past.
    grv_seal_guard: Don't take it badly. I'd rather have the door open myself. When it's sealed, I keep listening for things behind it.

# ---------------------------------------------------------------- the Underway and the Forge

[script dph_isolde_meets]
script:
  if dph_isolde_met
    end
  * The last stair of the Underway ends at a huge door of black iron. It is warm.
  scene stand dph_isolde_forge near
  * Someone is waiting in front of it, with a long sword in her hands.
  * She wears dark armour, and the crest on it has been scratched out. She is alone.
  if party corwin
    dph_isolde_forge: Corwin. You're late. I've been listening to you come down for an hour. Your left knee still hurts.
    corwin: Isolde. You still sit with your back to the wall.
    dph_isolde_forge: We were taught to.
    corwin: Where are your blank-faced friends?
    dph_isolde_forge: Vael won't risk them on a dragon. He sent me alone. I don't mind. It's quiet.
  else
    dph_isolde_forge: The lamplighter. You travel with Hale. Where is he?
    * You tell her that he is at the camp, up above.
    dph_isolde_forge: Then he will come. He is slow on stairs.
  dph_isolde_forge: You want the Plume. I have orders to bring it back. The Wyrm is asleep on top of it, behind that door. It is left over from the first world, older than the gods' own work. I can't take the Plume from it alone. Neither can you.
  dph_isolde_forge: So let us have a truce. Until we have dealt with the beast, I don't fight you and you don't fight me. After that, we settle who gets the feather.
  choice
    "You could just leave him. Leave Vael."
      dph_isolde_forge: And go where? I erased my own name. There isn't a door I could knock on.
    "A truce with one of the Redactors. Osric would have something to say."
      dph_isolde_forge: The lamplighter of Hollowmere. He held off Dele in the lane, with a symbol I had not seen in twenty years. I didn't hear what he said. I only saw his lamp fall.
    "Truce. Try anything and it ends."
      dph_isolde_forge: Good. I would say the same.
  if party corwin
    corwin: The old rules for shield-brothers, then. Until the Forge floor.
    dph_isolde_forge: I erased those with the rest. ...Yes. The old rules.
  if party brakka
    brakka: Wait. WAIT. She's with the people who have been erasing my Wall! And we're to walk down there with her?
    dph_isolde_forge: I never touched your Wall, smith. I cut people's names, one at a time, to their faces. Others did that to your Wall. I don't like them either.
    brakka: That's the worst defence I've ever heard, and I've heard my own.
  if party saffi
    saffi: I think this is a terrible idea. I could tell you why. Nobody is asking me to.
  if party elowen
    elowen: I watched her eyes. She is not lying. That does not mean she is safe.
  set dph_isolde_met
  * Isolde pushes the iron door open with her shoulder. Hot air comes out.
  dph_isolde_forge: I will go first. If you want to stab me in the back, do it properly.
  scene leave dph_isolde_forge
  quest mq03 70

[npc dph_isolde_rest]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  * Isolde has stopped where the gallery widens, above a slow river of melted rock. She has a whetstone in her hand, but she is not using it.
  if !dph_isolde_talked
    set dph_isolde_talked
    dph_isolde_rest: Rest if you want to. I will be here. The hounds don't come near me. They eat names, and I haven't got one.
  if party corwin
    choice
      "(Let Corwin speak to her.)"
        corwin: We held a funeral for you. I told you that. Forty knights and the old King were there. I got up and said you were the best of us. I didn't know you were listening.
        dph_isolde_rest: You said I once carried you two miles with an arrow in me. It was a mile and a half.
        corwin: It was my speech.
        dph_isolde_rest: ...It was a good speech.
        corwin: Why, Isolde? I can see why you followed him. He talks well. But why erase your name?
        dph_isolde_rest: I had a mother in the Low Wards, and my brother's children, and you. Anyone who wanted to hurt me could hurt them. So I took my name away. Now nobody knows they were mine.
        corwin: But they don't know you either.
        dph_isolde_rest: No. That is how I know it worked.
        set dph_isolde_heard
      "Why did Vael send you alone?"
        dph_isolde_rest: He says he has read how this story goes. He told me: "You will meet the Rusted Knight at the bottom, and it will be good for you." He talks like a doctor.
      "(Leave her be.)"
        * She does not look up. She turns the stone over in her fingers.
  else
    choice
      "Why did Vael send you alone?"
        dph_isolde_rest: He says he has read how this story goes. He told me I would meet the Rusted Knight at the bottom. I haven't, so far. I am glad when he is wrong.
      "What does your sword do?"
        dph_isolde_rest: It cuts names. If I take yours, the people who love you will forget you. ...I have been trying to find yours, lamplighter, since the top of the stair. There is nothing there to cut. I don't know what you are. Don't sit so close.
      "(Leave her be.)"
        * She does not look up.

[npc dph_isolde_forge]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  if plume_stone
    end
  * This is the Forge of the Wyrm. No Dvarrin built it. The anvils are as big as houses, and the hammers beside them were made for giants. Everything is cold except the floor.
  * The Wyrm of Brannoch is asleep. Its back is rock and its belly glows like coal. It breathes very slowly.
  * One grey feather stands upright in the rock, right under its jaw.
  dph_isolde_forge: There it is. I can't reach it without touching the beast. And my sword is no use. I tried to find its name to cut, but it is older than names.
  if party brakka
    brakka: "DO NOT WAKE THE WYRM." It's been on our Wall for eight hundred years, in the top row, in big letters. And now you're going to do it. I should stop you, but I want to see.
  if party saffi
    saffi: It's asleep. That's good. It's as big as the Athenaeum. That's bad.
  if party elowen
    elowen: It is dreaming. I can almost hear it. It dreams of the first world, before there were any people.
  dph_isolde_forge: Someone quick must take it. I would say you, lamplighter. I don't think it can see you at all.
  choice
    "I'll take it. Everyone be ready."
      * The others stay where they are.
    "I've put my hand in dark wells before. This is the same, only hotter."
      dph_isolde_forge: Then go.
    "Stand back."
      * They stand back.
    "Not yet. We need a moment."
      dph_isolde_forge: Take your time. It has slept for two thousand years. It will sleep a little longer.
      end
  scene hero 24,23
  * Up close the Wyrm smells of struck flint. You could climb into one of its nostrils. You reach in under the jaw, past a tooth as long as your arm, and take hold of the Plume of Stone.
  set dph_plume_out
  * It is very heavy for a feather. It comes out of the rock with a loud scrape.
  scene shake
  scene hide dph_wyrm
  scene stand dph_wyrm_awake 23,21
  scene face dph_wyrm_awake 23,30
  * An eye opens. It is the size of a shield, and it glows orange. It looks straight through you, as if you were not there. Then it sees the others.
  if party corwin
    corwin: Shields. SHIELDS! Lamplighter, get behind me. Now!
  scene walk dph_isolde_forge 27,21
  * Isolde is already round by the tail.
  battle forgewyrm noflee
  * The Wyrm of Brannoch lays its great head down again on the bare stone. It sighs, and the ash blows off the floor. It is not dead. It has had enough of you, and it goes back to sleep.
  scene hide dph_wyrm_awake
  scene stand dph_wyrm 23,21
  * The eye closes. The slow breathing starts again.
  if party brakka
    brakka: We didn't kill it. We just tired it out. That still counts!
  xp 1500
  heal
  scene face dph_isolde_forge hero
  * The Forge is quiet. Dame Isolde's sword is still in her hand.
  dph_isolde_forge: The truce was until the Forge floor. This is the floor. Give it to me, lamplighter.
  if party corwin
    corwin: No.
    scene stand dph_corwin hero
    scene walk dph_corwin dph_isolde_forge
    * Ser Corwin Hale has gone over to her. He is limping. He does not hurry.
  else
    scene come dph_corwin dph_isolde_forge
    * It is Ser Corwin Hale, with his shield on his arm. He has come down from the camp alone, through the whole Underway.
    dph_corwin: Somebody said she'd be here. I'd have come sooner, but for the knee.
    dph_corwin: No, Isolde.
  dph_corwin: You'll not take it from a lamplighter. You'll have to take it from me. That's how we were taught, and I still remember it.
  dph_isolde_forge: You will lose. You are fifty-six, and you are tired.
  dph_corwin: I've had worse. I've had worse this week.
  dph_isolde_forge: ...Alone, then. The rest of you, stay back. If he falls I will not cut his name. I give you my word.
  if party elowen
    elowen: Ser Corwin. I will not sing over you until it is done. But I will stand very near.
  scene face dph_corwin dph_isolde_forge
  scene face dph_isolde_forge dph_corwin
  * They salute each other. It is the same salute.
  battle isolde_1 noflee nolose alone corwin
  set isolde_duel_1
  if won
    set dph_corwin_won
    scene kneel dph_isolde_forge
    * Her sword flies out of her hand and rings on the floor. Isolde is down on one knee, with the rim of Corwin's old, dented shield at her throat.
    dph_isolde_forge: ...You always did hit harder after you had said sorry.
    dph_corwin: I haven't said sorry.
    dph_isolde_forge: You have been saying sorry for nine years. All of Brindleford could hear it.
    * He takes the shield away and holds out a hand. She looks at it.
    scene rise dph_isolde_forge
    * Then she gets up by herself.
    dph_isolde_forge: Keep the feather. Vael will get it from you in the end. He says he has read how this goes. But he won't get it from me, and not today.
  else
    scene fall dph_corwin
    * Corwin's shield is knocked away and he is on his back. The point of the name-cutting sword rests on the crest over his heart.
    dph_corwin: Go on, then. You'd be doing me a favour. Nobody would have to remember Greywatch.
    dph_isolde_forge: No. One of us should keep a name.
    scene rise dph_corwin
    scene face dph_isolde_forge hero
    * She lifts the sword away, turns to you, and holds out her hand for the Plume. Then she stops. The point of her sword moves from side to side, as if it cannot find you.
    dph_isolde_forge: ...I can't find you. I am looking straight at you, and there is no name there to cut.
    dph_isolde_forge: I was ordered to bring him the Plume. He never told me how to take it from someone like you. Keep it. He says he has read how this goes, and that he will get it in the end. Let him come himself.
  * She puts the sword away.
  dph_isolde_forge: Corwin. That speech. It was a mile and a half.
  scene leave dph_isolde_forge
  if party corwin
    corwin: ...It was two miles. I should know. I was the one being carried.
  give plume_stone_item
  set plume_stone
  * You have the Plume of Stone. It feels like a mason's chisel in your hand. Where its tip touches the rock, old carvings show again.
  scene hide dph_corwin
  if party brakka
    brakka: Hold still, all of you. I'm not leaving this floor unsigned.
    * She takes a chisel from her belt and cuts a line of runes into the floor, quick and deep. It is the names of the party, every one, and the date.
    brakka: Ink runs. Stone stays. If you want to be remembered, get carved.
    * Your name is there with the rest. Nobody has ever written it down before.
  if party saffi
    saffi: I said this was a terrible idea, and I was right. It also worked. I'd like somebody to remember both.
  quest mq03 100
  xp 1200
  fx dark
  * The climb back is long, and nobody talks much. The echo of the Underway follows you up. On the fourth stair it says something, in a voice that is not any of yours.
  warp grv_city U
  * You are back in Gravenhold, with its lamps and hammers and loud arguments. High Graver Dorrin will want to see what was under his dragon.
  run plume_check

[npc dph_corwin]
name = Corwin
sprite = char.corwin
face = face.corwin
script:
  dph_corwin: Go on. I'm right behind you.

[npc dph_wyrm_awake]
name = The Wyrm of Brannoch
sprite = mon.forgewyrm
face = face.beast.wyrm
script:
  * It looks straight through you.

[npc dph_wyrm]
name = The Wyrm of Brannoch
sprite = mon.forgewyrm.asleep
face = face.beast.wyrm
script:
  if plume_stone
    * The Wyrm of Brannoch is asleep again. It breathes very slowly. You go round it.
  else
    * The Wyrm of Brannoch is asleep. The heat of it is hard to stand in.

# ---- things found below

[script dph_rub_seventh]
script:
  * Under the dirt on a stone prop, a Dvarrin has cut these words: COALBRAID HELD THIS ROOF WHILE NINE GOT OUT. B.I. CARVED IT.
  if party brakka
    brakka: That's mine. It was all I could do for him. Don't read it aloud, please.

[script dph_rub_forge_door]
script:
  * Letters show up grey under your hand, in very old Dvarrin script: BELOW IS NOT OURS. WE FOUND IT ALREADY MADE. WE MADE THE STAIR TO IT, AND THEN WE MADE THE LAW AGAINST THE STAIR.
  if party saffi
    saffi: "We found it already made." So it's from the first world, before the gods made ours. They built a road down to it, and then they forbade themselves to use it. I would have wanted to look too.

[script dph_rub_first_writing]
script:
  * These are not letters. They are rows of deep cuts in the rock, each as long as a man. When you touch them you almost understand them. One of them means "mountain".
  * The gods wrote this when they made the first world. They thought it was too rough, so they erased it and began again. They missed this line.
  if !dph_first_writing_seen
    set dph_first_writing_seen
    xp 250
