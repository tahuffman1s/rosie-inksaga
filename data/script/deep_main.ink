# Quire 3: Ink Runs, Stone Stays. The main quest of the Deepholds (mq03):
# Brakka at the gate, the Moot of Seven Hammers, the Underway, the Forge of the Wyrm.

[quest mq03]
name = Ink Runs, Stone Stays
kind = main
region = The Deepholds
level = 10
stage 10 = Gravenhold's gate is shut by vote of the Moot. In Cinderfoot, somebody is throwing rocks at it. Take the Gate Road north out of town and find out who.
stage 20 = Brakka Ironvow knows a way into Gravenhold: the Old Seventh Gallery, at the bottom of the Cinderfoot Mines, east of town.
stage 30 = You are inside Gravenhold. Put the Royal Writ before High Graver Dorrin in the Moot Hall, at the head of the great avenue.
stage 40 = The Moot will vote on your leave to descend. Four Hammers carry it and you have one. Sway Hroda of Tallies, Thrain of Lore and Bryndis of Hearths in their halls on the upper street, or tell Dorrin you are going down regardless.
stage 50 = Three Hammers are swayed. Return to the Moot Hall and have Dorrin call the vote.
stage 60 = The Underway is open to you, behind the sealed door in the north-east of Gravenhold. The Forge of the Wyrm lies at the bottom of it.
stage 70 = Dame Isolde has come for the Plume too, alone. A truce, as far as the Forge floor. The Plume of Stone lies under the sleeping Wyrm.

[item plume_stone_item]
name = The Plume of Stone
kind = key
price = 0
desc = A grey feather of the First Pen, heavy as a chisel. It was given to the Dvarrin, who put it under a dragon and considered the matter filed.

[item grv_pebble]
name = A Word-Pebble
kind = key
price = 0
desc = A river pebble worn smooth by one thumb, carved with a single word in a careful adult hand: MORE. Every Dvarrin child has one. They are kept for life.

# ---------------------------------------------------------------- arriving

[script cdf_arrive]
script:
  if has_writ and !cdf_q3_begun
    set cdf_q3_begun
    if chapter < 3
      set chapter 3
    title "Chapter Three" "Ink Runs, Stone Stays"
    * Cinderfoot sits where the High Road gives up and the mountain begins: slate roofs, spoil heaps, a smell of coal smoke and wet iron.
    * Above the town the Gate Road climbs in switchbacks to a grey door the height of a cathedral. It is shut. It has the look of a door that has been shut on purpose.
    * Something large and flat sails over the rooftops, going north. A long moment later, from the direction of the door, comes a sound like a dropped mountain.
    "A voice, uphill, delighted": SERVED!
    if party corwin
      corwin: Somebody's besieging the Dvarrin. With one catapult. I admire the optimism.
    if party saffi
      saffi: That was a paving slab. It had writing on it. Who throws a document?
    if party elowen
      elowen: The stone folk are loud even when they are not at home. I had forgotten.
    quest mq03 10

[script grv_arrive]
script:
  if !grv_arrived
    set grv_arrived
    * The gallery opens, and keeps opening. Gravenhold is not a cave. It is a city with the sky taken off and a mountain put on instead.
    * Avenues wide enough for six carts run off between pillars thick as mill-towers. Furnace-light breathes somewhere to the east. Every wall, at every height a hand can reach, is carved with words.
    if party brakka
      brakka: There. THAT is a ceiling. You surface folk put up with weather; we voted against it.
    if party saffi
      saffi: It's all text. The whole city is a text. One: I take back everything I said about Dvarrin literacy. Two: nobody tell them I said it.
    if party corwin
      corwin: Came here once with the old King's embassy. They gave us a hall, a cask and a list of things we weren't to lean on. Good hosts.
    if party elowen
      elowen: No leaf, no wind, no moon. And yet it is kept, and loved. I can respect a thing I could not bear.
    * A guard in a slab-grey coat comes down the street at a trot, sees who is leading you, and slows to a resigned walk.
    "Wicket-Warden": Runesmith Ironvow. You are outside. The record says you are outside.
    if party brakka
      brakka: The record's out of date, Hafr. Carve a correction. And while you've the chisel out: the Moot shut the GATE. Statute of Gates, clause nine. Does it say "wicket"?
      "Wicket-Warden": ...It does not say "wicket".
      brakka: Then the wicket's open, and my clients may come and go by it like honest folk. Unless you'd like to be the one who tells an embassy it must leave by the drains.
    else
      * Brakka, who was not going to miss this for a seam of silver, has caught you up from the camp.
      cdf_brakka: The record's out of date, Hafr. And the Moot shut the GATE. A wicket is not a gate. My clients come and go by the wicket.
    "Wicket-Warden": I will have the wicket unbarred. I will also have it noted that I was argued at.
    set grv_gate_open
    * The small door beside the Great Gate now stands open to the Gate Road. Gravenhold can be reached from Cinderfoot.
    quest mq03 30

# ---------------------------------------------------------------- Brakka at the gate

[npc cdf_brakka]
name = Brakka Ironvow
sprite = char.brakka
face = face.brakka
script:
  if !cdf_brakka_met
    set cdf_brakka_met
    * A Dvarrin woman built like an anvil stands with one boot on the frame of a siege catapult, shading her eyes uphill. Beside her is a neat stack of stone slabs, each carved edge to edge in small exact letters.
    * She has a maul across her back and a braid full of stamped metal tags that chime when she turns.
    cdf_brakka: Dead centre! Did you see it? Left of the hinge, where the bailiff stands. If that's not delivery to the respondent's gate, I don't know my statutes. And I do. I know them better than the gate does.
    choice
      "What are you doing?"
        cdf_brakka: Serving a writ. Writ of grievance, Brakka Ironvow against Dorrin Flintlaw, High Graver, and the Moot of Seven Hammers jointly. Nineteen clauses. I kept it short.
      "You're throwing rocks at a mountain."
        cdf_brakka: I am SERVING DOCUMENTS at a mountain. There's a difference, and the difference is about four hundredweight of precedent.
      "Is that legal?"
        cdf_brakka: HA! Now THAT is the right question. Sit down. No, stand, there's nowhere to sit, I've used the bench as a counterweight.
    cdf_brakka: The Moot voted the Great Gate shut. Against the Fading, they say. My own uncle moved it. And when I went to file an objection, the bailiff wouldn't take the slab. "Gate's shut, Brakka. Can't receive."
    cdf_brakka: Well. The Statute of Service says a writ must be delivered to the respondent's gate. Delivered. It does not say carried. It does not say gently.
    cdf_brakka: That was the twelfth. They keep ruling them improperly served, on the ground of being embedded.
    if party corwin
      corwin: Twelve. And the gate?
      cdf_brakka: The gate has a dent that says "WHEREAS" backwards. I'm rather proud of it.
  elif !cdf_q3_begun
    cdf_brakka: Still here? Good, hold this lever. No. Not that lever. That one is load-bearing.
  if !cdf_q3_begun
    cdf_brakka: You've a look about you, though. Like somebody on business. Have you standing? A seal, a stamp, a charter, anything with a crown on it?
    cdf_brakka: No? Then you're a witness at best, and I've witnesses. I've the whole town; they complain about the noise. Come back when somebody important vouches for you. I'll be here. I've forty slabs.
    end
  cdf_brakka: Now. You're not Cinderfoot, and you're not Company; you walk like people on business. What's yours?
  choice
    "The Crown of Caldermark sent us. We need to reach the Plume of Stone."
      * You show her the Royal Writ. She takes it between two fingers, as one might take somebody else's handkerchief.
    "We carry the Princess's writ. It opens every border."
      * You hold out the Writ. She takes it the way one takes somebody else's handkerchief.
    "We light lamps. Lately we also argue with mountains."
      cdf_brakka: Ha! A colleague. Show me your papers, colleague; I can see the corner of something official in that coat.
      * You show her the Royal Writ.
  cdf_brakka: Ink. On SKIN. Sheep skin, at that. One rainy afternoon and your whole kingdom's a grey smear.
  cdf_brakka: ...But it is a sovereign's hand, and that's a seal, and you've not blotted it. Hm. Hm! Statute of Embassies. "An officer bearing a foreign sovereign's writ shall be HEARD by the Moot entire."
  cdf_brakka: They can shut the gate on a niece. They can shut it on twelve slabs. They cannot shut it on an embassy. Well, they can. But then I can sue, and I would enjoy that so much I'd nearly prefer it.
  if party saffi
    saffi: You want to use us as a procedural device.
    cdf_brakka: I want to use you as a battering ram, girl, but a procedural one, yes. You've a quick ear. Do you carve?
    saffi: I write.
    cdf_brakka: We'll fix that.
  cdf_brakka: And the Plume of Stone, you said. Under the Wyrm, under the Forge, under the Underway, which my uncle means to brick up for good and all at the next sitting. So you're in a hurry and you don't know it. Lucky you met counsel.
  choice
    "Is there another way in?"
      cdf_brakka: There's always another way in. A mountain is mostly holes; we should know.
    "The gate's shut. You said so yourself."
      cdf_brakka: The GATE is shut. I've read that vote backwards and upside down, which is how it reads from this side. It says nothing of mines.
    "Then get us inside."
      cdf_brakka: Straight to the remedy. I like a client who skips the pleadings.
  cdf_brakka: The Cinderfoot Mines. East of town, Company diggings, four levels down. At the bottom's the Old Seventh Gallery, and at the end of the Seventh there's a wall between the Company's rock and ours.
  cdf_brakka: I know that wall. I built that wall. I built it badly, on PURPOSE, eleven years ago, in case I ever fell out with my family. That's called foresight. Carve it down.
  if party elowen
    elowen: You built a flaw into your own people's defences and kept it secret for eleven years.
    cdf_brakka: Kept it filed, forest-lady. There's a note of it in my own hand in my own strongbox. That's not a secret, that's an unpublished finding.
  cdf_brakka: One condition. I come with you. You don't know the galleries, you don't know the Moot, and you'd address my uncle as "sir", which would be the end of you. Also there are things down there with claws, and I've a maul. Its name is Counter-argument.
  choice
    "We'd be glad of you."
      cdf_brakka: Course you would. I'm excellent company. Ask anyone I haven't sued.
    "What do you get out of it?"
      cdf_brakka: Inside. Then twenty minutes on the Moot floor with a client they have to hear. I'd have paid for that. Don't tell me your rates; I've decided you're acting for free.
    "Fine. Keep up."
      cdf_brakka: HA! Keep UP, the long-legs says. I've walked under this mountain since before your grandmother was a bad idea. You keep up.
  * She pulls the pin from the catapult, pockets it, and pats the frame like a horse.
  cdf_brakka: Jory! Mind the engine. Anyone from the Company asks, it's evidence. Nobody's to move the slabs; they're in order.
  join brakka
  set brakka_joined
  * Brakka Ironvow joins the company.
  if party corwin
    corwin: Ser Corwin Hale. I hold the shield.
    cdf_brakka: Brakka Ironvow. I hold grudges. We'll get on.
  quest mq03 20
  * The Cinderfoot Mines now stand open to you, east of town.

[npc cdf_loader]
name = Jory Pask
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if !brakka_joined
    cdf_loader: I'm the loader. Tuppence a slab and my hearing. She carves 'em at night. I don't think she sleeps; I think she just gets quieter.
    cdf_loader: Stand back from the arm, would you? It's got a temper and so's she.
  elif !plume_stone
    cdf_loader: I'm to mind the engine. It's evidence. I asked what of, and she said "character".
    cdf_loader: Quietest week this town's had since she came. The dogs have stopped flinching.
  else
    cdf_loader: They say she got in. They say she shouted the Moot to a standstill. Course she did. I've got twenty-eight slabs of hers here and I'm not touching one till she tells me they're finished with.

# ---------------------------------------------------------------- the Seventh Gallery

[script dph_seventh_gallery]
script:
  if dph_wall_down
    end
  set dph_wall_down
  * The Old Seventh Gallery ends in a wall of dressed stone, as out of place in the rough diggings as a pulpit in a pigsty. No door. No handle. A band of cut runes across it at the height of a Dvarrin's eyes.
  if party brakka
    brakka: "Here ends the holding of the Cinderfoot Company. Beyond lies Gravenhold. Turn back." My chisel-work. Look at those serifs. I was showing off.
    brakka: Now. Third course from the floor, fourth block from the left. I set it dry. Told the foreman the mortar was a special kind you couldn't see.
    * She sets the head of Counter-argument against one block, almost tenderly, and leans.
    * The block slides out and drops. Then, after a pause in which the wall seems to consider its position, so does most of the rest.
    brakka: HA! Eleven years. Not a crack till I asked for one. THAT is craftsmanship.
  else
    * Running feet in the gallery behind you; Brakka, come up from the camp at a jog, maul already off her shoulder.
    cdf_brakka: You'd have stood there till the Fading took you. Third course, fourth block. Mind your toes.
    * She leans on one block with the head of her maul. It slides out. After a thoughtful pause, most of the wall follows it.
  if party saffi
    saffi: You sabotaged a border wall, in advance, for personal reasons.
    cdf_brakka: I reserved a right of way. It's a different thing entirely and I can cite you nine cases.
  if party corwin
    corwin: I've stormed keeps with less. Louder ones, too.
  * Beyond the dust: warm air, and lamplight, and the sound of ten thousand hammers a long way off.

# ---------------------------------------------------------------- the Moot of Seven Hammers

[npc grv_dorrin]
name = High Graver Dorrin Flintlaw
sprite = char.dorrin
face = face.dorrin
script:
  if q.mq03 < 30
    grv_dorrin: The Moot is not sitting. When it sits you may stand where the petitioners stand, and be heard, and be refused.
  elif q.mq03 == 30
    run grv_moot_scene
  elif q.mq03 == 40
    if grv_swayed >= 3
      quest mq03 50
      run grv_vote_scene
      end
    grv_dorrin: The Moot stands risen. Your petition will be put when you ask for it, lamplighter, and not before; that is your right, and I keep people's rights for them whether I like the people or not.
    if grv_swayed == 0
      grv_dorrin: As the hall stands you have Farwalker and nobody. One hammer. I advise you to ask for the vote today and take your refusal while the road down the mountain is still dry.
    elif grv_swayed == 1
      grv_dorrin: One of the three has shifted her seat, I'm told. One and Farwalker is two. Two is a strong minority. We have a corridor named after strong minorities; it is where we keep the mops.
    else
      grv_dorrin: Two of the three. Hm. You are more trouble than you looked, and my niece is exactly as much trouble as she has always looked.
    choice
      "Who can still be swayed?"
        grv_dorrin: I am not your counsel. ...Tallies, Lore and Hearths, as all the hold knows. Their halls are on the upper street, west of this door. Barrowlock and Deepdelve are with me and will be with me when the roof comes in.
      "Why seal the mountain?"
        grv_dorrin: Because I can count. Forty of my hall-guard swore the Oath-in-Arms on the fourth course of the Wall. Last month the fourth course went white between one bell and the next, and forty good soldiers woke with tags that say nothing.
        grv_dorrin: I cannot fight that. I cannot arrest it or fine it. I can put a mountain between it and my people, and I will.
      "We're going down. Vote or no vote."
        run grv_defy_scene
      "Not yet."
        grv_dorrin: Then stop standing on the petitioners' flag. It wears.
  elif q.mq03 == 50
    run grv_vote_scene
  elif !plume_stone
    if moot_swayed
      grv_dorrin: You have your leave. It is carved; I watched it done. The seal is off the Underway door, north-east, past the spring.
      grv_dorrin: The Wyrm sleeps on the Plume. It has slept since before there was a Moot to forbid waking it. Do not wake it. If you wake it, do not lose. If you lose, do not come back up; I have enough to explain.
    else
      grv_dorrin: You broke a seal of the Seven Hammers. My niece broke it; you held her coat. It is noted. Everything is noted.
      grv_dorrin: ...The guard at the Underway has orders not to see you. That is all I will do, and it is more than the law allows, and you will not thank me for it in this hall.
  else
    run grv_dorrin_after

[script grv_moot_scene]
script:
  * The Moot Hall of Seven Hammers. Seven stone seats in a horseshoe, and before each an anvil-block worn hollow by eight hundred years of votes. A Dvarrin does not raise a hand. A Dvarrin strikes.
  * All seven seats are filled. In the highest sits an old Dvarrin with a beard like a frozen waterfall and more tags in it than a counting-house has ledgers. He does not look up from the slab on his knee.
  grv_dorrin: Usher. There is a draught. I believe it is my niece.
  if party brakka
    * It is.
  else
    * It is. Brakka has come up from the camp at a pace that has left two door-wardens arguing with the air.
  cdf_brakka: Brakka Ironvow! Runesmith, plaintiff, kinswoman, and as of this morning COUNSEL to the embassy of Caldermark, which stands behind me and which this Moot is bound by the Statute of Embassies to hear entire. Good afternoon, Uncle.
  grv_dorrin: Twelve slabs, Brakka.
  cdf_brakka: Thirteen. One fell short and killed a goat. I've amended the count and compensated the goat's people.
  grv_dorrin: Let the embassy show its warrant.
  * You hold up the Royal Writ. A clerk carries it to the high seat on a slate, so that no one need touch it. Dorrin reads it at arm's length.
  grv_dorrin: Rosalind of Caldermark. The Candle King's girl. A fair hand, for ink. What does Caldermark want of Gravenhold?
  choice
    "The Plume of Stone. Before the Redactors reach it."
      grv_dorrin: You ask for the one thing in this mountain that is not mine to give or keep.
    "Leave to go down the Underway to the Forge."
      grv_dorrin: You ask for the one road in this mountain I mean to close for ever.
    "Your help. The Fading is everybody's, or it will be."
      grv_dorrin: A lamplighter says it plainer than my Moot has in a month. It changes nothing. But it is noted.
  grv_dorrin: Hear the motion that stands before this Moot, since you have walked in on it. I, Dorrin Flintlaw, move the Deepening. That the Great Gate be filled with slag from the Thousand Anvils and faced with granite. That the Underway be sealed at the first stair. That Gravenhold wait out the Fading in stone, as stone waits out weather.
  "A Hammer, broad and scarred (Skaldi Barrowlock, of Gates)": Seconded. A gate is a hole with opinions. Fill it.
  "A Hammer, grey with rock-dust (Ulf Deepdelve, of Seams)": Seconded again. I have men who cannot read their own beards. Shut it out.
  "A lean Hammer in a travelling cloak (Kettil Farwalker, of Roads)": And opposed, as I have been opposed every day for a month. You do not shut out a thing that is already on the fourth course of your own wall.
  cdf_brakka: Uncle, you can't brick up a mountain against FORGETTING! What'll you do, carve "we are still here" on the inside of the door?
  grv_dorrin: If need be. Stone stays.
  cdf_brakka: Stone stays. And who reads it?
  * Nobody strikes. Somewhere in the hall a tag chimes against a tag, very small.
  grv_dorrin: ...The embassy has a petition. It may be put. Farwalker will move it, because Farwalker moves everything.
  "Kettil Farwalker": I move that the embassy of Caldermark have leave to descend the Underway to the Forge, and that neither gate nor stair be sealed while they are below.
  grv_dorrin: Four hammers carry. You have one. Barrowlock, Deepdelve and I are three against. Which leaves Tallies, Lore and Hearths, who have sat on their hands for a month.
  "A Hammer with an abacus of stone beads (Hroda Geldspar, of Tallies)": The Hammer of Tallies does not vote while there is an account outstanding. There is an account outstanding.
  "A very old Hammer, eyes shut (Thrain Echohall, of Lore)": The Hammer of Lore has not yet been entertained. He votes poorly when bored.
  "A Hammer who has not looked up once (Bryndis Coalbraid, of Hearths)": The Hammer of Hearths is not listening. The Hammer of Hearths has troubles of her own.
  grv_dorrin: Then by custom the petitioner may carry the case hall to hall, and the Moot rises until the petitioner asks for the vote. Or leaves. I would leave. Usher: the hammers.
  * Seven hammers ring once each on seven anvils, and the Moot is risen. Three Hammers go out by the west door without a backward look.
  if party corwin
    corwin: Three votes. I've taken keeps that were easier than three votes.
  if party saffi
    saffi: A debt, a bored old man and a grieving woman. One: we can do this. Two: I am not doing the grieving woman; I'd say something accurate.
  if party elowen
    elowen: They are afraid, and they have made the fear into a motion so that it may be seconded. My people only sang about it. I am not sure which is wiser.
  "Kettil Farwalker": Lamplighter. A word, when the hall clears. I am the one vote you have, and I should like company.
  set grv_moot_met
  quest mq03 40

[script grv_sway_count]
script:
  add grv_swayed 1
  rep graven 3
  if q.mq03 != 40
    end
  if grv_swayed >= 3
    * Tallies, Lore and Hearths. With Farwalker of Roads, that is four hammers of seven.
    quest mq03 50
  elif grv_swayed == 2
    * Two of the three. One Hammer more.
  else
    * One Hammer swayed. Two more will carry it.

[script grv_vote_scene]
script:
  * The usher strikes the floor. Seven seats, seven Hammers, seven anvil-blocks. The hall is full to the pillars: half Gravenhold has come to see whether the High Graver can still count.
  grv_dorrin: The petition of the embassy of Caldermark. Leave to descend the Underway; neither gate nor stair to be sealed while they are below. Clerk, call the hammers.
  "Clerk of the Moot": Barrowlock, of Gates.
  "Skaldi Barrowlock": Against. (He strikes once, flat.)
  "Clerk of the Moot": Deepdelve, of Seams.
  "Ulf Deepdelve": Against. And I hope I am wrong. (Once, flat.)
  "Clerk of the Moot": Farwalker, of Roads.
  "Kettil Farwalker": For, as every day this month. (Twice, ringing.)
  "Clerk of the Moot": Geldspar, of Tallies.
  "Hroda Geldspar": The account is closed. The Hammer of Tallies has no reason left to hide behind. For. (Twice.)
  "Clerk of the Moot": Echohall, of Lore.
  "Thrain Echohall": I was asked a question in my own hall that I could not answer, and I am older than this building's roof. For. Let them go and find out. (Twice, and a third time, because he is enjoying it.)
  "Clerk of the Moot": Coalbraid, of Hearths.
  * Bryndis Coalbraid turns a small smooth pebble over in her fingers, and puts it away in her breast pocket, and picks up her hammer.
  "Bryndis Coalbraid": More. (Twice.)
  "Clerk of the Moot": ...The Hammer of Hearths will say "for", for the record?
  "Bryndis Coalbraid": The Hammer of Hearths said what she meant. Carve it as it was said.
  "Clerk of the Moot": Four for. The High Graver.
  * Dorrin Flintlaw looks at his niece for a long moment. Then he strikes once, flat, hard enough to raise dust.
  grv_dorrin: Against. Four to three. Carried. I can count, and I'll not have it said otherwise.
  grv_dorrin: The motion of Deepening is laid on the table until the embassy returns or does not. The seal comes off the Underway within the hour. Let it be carved.
  if party brakka
    brakka: HA! Now THAT is what I call a rebuttal!
    grv_dorrin: It is what I call a majority of one, niece. Do not lean on it. It will not bear your weight.
  else
    cdf_brakka: HA! Now THAT is what I call a rebuttal!
    grv_dorrin: It is a majority of one, niece. Do not lean on it.
  * The hall empties in a roar of argument, which in Gravenhold is the sound of things going well. Dorrin comes down from the high seat. Standing, he is not tall. It had not been obvious.
  grv_dorrin: Lamplighter. I voted against you and I would again. You understand that I do not get to be wrong about this. If I am wrong there are nine thousand people under this roof.
  choice
    "You're not wrong to be afraid."
      grv_dorrin: I am not afraid. I am responsible. From the inside they feel the same, I grant you.
    "You lost by one. That's nearly a compliment."
      grv_dorrin: From my Moot it is a declaration of love. Do not repeat that.
    "Then let us go and be right for you."
      grv_dorrin: Hm. That is how she talks. You have been in her company too long, or just long enough.
  grv_dorrin: The Wyrm sleeps on the Plume. Do not wake it. If you wake it, do not lose.
  grv_dorrin: And bring my sister's daughter back up. I have a great many things to say to her and most of them are objections.
  set moot_swayed
  rep graven 10
  xp 900
  quest mq03 60
  * The Moot has given leave. The Underway door, in the north-east of Gravenhold, is unsealed.

[script grv_defy_scene]
script:
  grv_dorrin: Say that again, slowly, so that the clerk has it right.
  choice
    "We are going down the Underway without the Moot's leave."
      * The clerk's chisel taps four times and stops.
    "...No. Not yet. We'll make the case."
      grv_dorrin: Then I did not hear it, and neither did the clerk. Did you, clerk?
      "Clerk of the Moot": I was sharpening, High Graver.
      end
  if party brakka
    * Brakka steps up beside you. Her tags chime once.
  else
    * Brakka is in the doorway. She has a way of being in doorways when the word "without" is spoken.
  cdf_brakka: And counsel goes with her clients. Carve that too.
  grv_dorrin: Niece. There is a seal of the Seven Hammers on that door. If you break it you are in contempt of the Moot entire, and I must strike your tags. Not the debts. The oaths. All of them.
  cdf_brakka: I swore on my beard-tags. Do you know what my grandmother would do to me?
  grv_dorrin: She was my mother. I know precisely.
  cdf_brakka: Then strike neat, Uncle. I'll want them legible for the appeal.
  * She goes out. Nobody stops her. Dorrin Flintlaw sits looking at the place where she stood.
  grv_dorrin: ...Lamplighter. The guard on the Underway door goes off watch at the bell and his relief has been delayed by a matter I am about to invent. That is not help. It is a gap in the rota. Go away.
  * At the Underway door, a little later, Counter-argument comes down once on the seal of the Seven Hammers. The sound goes through the whole hold, like a bell with a crack in it.
  if party corwin
    corwin: Seen a few people throw a career away. Never seen one do it with a run-up.
  if party elowen
    elowen: She has made herself an exile to open a door for us. We will remember it. I will, at least, for as long as I am able.
  set grv_moot_defied
  rep graven -10
  quest mq03 60
  * The seal is broken. The Underway lies open in the north-east of Gravenhold, and the Moot of Seven Hammers will not forget who opened it.

[script grv_dorrin_after]
script:
  if !grv_dorrin_thanked
    set grv_dorrin_thanked
    * Dorrin Flintlaw looks at the grey feather for some time. He does not ask to hold it.
    grv_dorrin: So that is what we kept a dragon on. It is smaller than the paperwork.
    if moot_swayed
      grv_dorrin: The Deepening is withdrawn. I withdrew it myself; I'll not be voted down twice in a season, it sets a habit. The gate stays a gate.
      grv_dorrin: When you send word, lamplighter, Gravenhold will march. It will march slowly, in step, and under protest, and it will arrive. Carve that somewhere and keep it by you.
      give gold_ingot
      rep graven 10
    else
      grv_dorrin: You went down in contempt of this Moot and came up with the thing itself in your hand. The law has no clause for that. I looked. I was up all night looking.
      grv_dorrin: Her oath-tags are struck. I struck them myself, neatly, as she asked. Gravenhold will not march for you; I have not the votes and I will not pretend to them. But the wicket stays open to you. That much is mine to give.
      give silver_ingot
    if party brakka
      brakka: Uncle. You asked who reads it. I have been thinking. I say we do. I say that's the whole job.
      grv_dorrin: ...You were a loud child. You argued with the porridge. I see now it was practice.
    xp 400
  else
    if moot_swayed
      grv_dorrin: The masons have begun a new course on the Wall, over the blank. It says, at the top: THESE THINGS WERE SO. Then the names of everyone who can no longer read their tags. It is not law. It is only true. We are trying it.
    else
      grv_dorrin: The Moot sits tomorrow, and the day after. We will argue until the roof comes in or the white does. Go and do your work, lamplighter. Somebody ought to be getting on with something.

# ---- the four Hammers who sit in the hall

[npc grv_kettil]
name = Kettil Farwalker, Hammer of Roads
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  if q.mq03 < 40
    grv_kettil: Farwalker, Hammer of Roads. I am the one who thinks a road ought to go somewhere. It is a minority view at present.
  elif q.mq03 == 40
    grv_kettil: Sit. No? Petitioners never do. Listen, then. I have walked to Zahirat and to Port Sable and I have seen the white patches in both. A door does not keep it out. Dorrin knows that. He would rather be wrong behind a door than right in the open with nine thousand lives on his back.
    grv_kettil: Three Hammers are loose. Each wants something small and will say they want something large.
    choice
      "Tell me about Hroda of Tallies."
        grv_kettil: Geldspar keeps the hold's accounts and has never once rounded a number. Cinderfoot owes us three hundred marks on an old pumping contract, or does not, depending on a stone nobody can read any more. Settle it and she has no excuse left. She dislikes having no excuse; she will vote out of sheer tidiness.
      "Tell me about Thrain of Lore."
        grv_kettil: Echohall is three hundred and something and has heard everything twice. Petitioners bore him. Riddles do not. He will offer you a duel of three; win two. Lose, and insult him a little; he'll offer again. He cannot bear an unfinished game.
      "Tell me about Bryndis of Hearths."
        grv_kettil: Coalbraid's son went up to work the Company's seams, to be near humans, and a roof came down on him in the Seventh Gallery six years since. They never found his word-pebble. You know what those are? Then you know why she votes to shut the surface out, and why I have never had the heart to argue with her.
        grv_kettil: The kobolds in those diggings carry off anything that shines. Second level, the miners say. I would look there, if I were not a Hammer and forbidden to look.
      "And if I can't sway them?"
        grv_kettil: Then you tell Dorrin to his face that you are going down regardless, and my colleague's niece breaks a seal, and I lose the only ally I have on that floor. It would work. I ask you not to.
  elif q.mq03 == 50
    grv_kettil: Four. I have counted it three times on my fingers like an apprentice. Tell Dorrin to call it before somebody has second thoughts. Thrain has second thoughts as a pastime.
  elif moot_swayed
    grv_kettil: For a month I have been the Moot's one fool. Now I am a quarter of its majority. The roads will be glad. I will have the Gate Road swept; somebody has left a great many slabs on it.
  else
    grv_kettil: You broke the seal. I understand it. I do not forgive it yet; give me a year. Come back alive and with the feather, and I will have something to say to the Moot that is not an apology.

[npc grv_skaldi]
name = Skaldi Barrowlock, Hammer of Gates
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.3
script:
  if plume_stone and moot_swayed
    grv_skaldi: You came back up. I had the granite cut for your memorial. I will have to find another use for it. A doorstop, perhaps. That is nearly a joke; do not tell anyone I made it.
  elif plume_stone
    grv_skaldi: You broke a seal that I set with my own hands. And you were right to go. I can hold both of those. I have held a gate for sixty years; I can hold two opinions.
  elif q.mq03 >= 60 and moot_swayed
    grv_skaldi: I voted against. I lost. Therefore the door is open and I will hold it open with my own back if need be. That is what a vote is. Otherwise it is only shouting with counting.
  else
    grv_skaldi: Barrowlock, of Gates. Do not trouble to sway me. I have been a gate-warden since before your kingdom changed its coinage. Things come through gates. That is the whole trouble with gates.
    grv_skaldi: Twelve slabs she has thrown at mine. I have had each one brought in and stacked. One does not waste good stone, and her lettering is very fine.

[npc grv_ulf]
name = Ulf Deepdelve, Hammer of Seams
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.5
script:
  if plume_stone
    grv_ulf: My forty-and-more with the blank tags. They have asked to be sworn again, on new stone, with the lamplighter for witness. They say you are the one witness that cannot be scraped. Will you stand? ...Not today. When there is time. If there is time.
  elif q.mq03 >= 60
    grv_ulf: You'll pass my old workings on the second stair of the Underway. We left tools. We left in a hurry; I do not now recall why, and that is the part that keeps me from sleeping.
  else
    grv_ulf: Deepdelve, of Seams. I am against you, and I will tell you why, which is more than Barrowlock will. I have a hewer, Garm, forty years at the face. Last week he asked me his wife's name. He was holding her hand.
    grv_ulf: If a wall will keep that out, I will build the wall with my teeth. If it will not, do not tell me today.

[npc grv_moot_clerk]
name = Clerk of the Moot
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.3
script:
  if has dph_petition
    * You set Grindle's slab on the clerk's desk. The desk considers its position. The clerk reads the bitten letters twice, once with each eye.
    grv_moot_clerk: "I GRINDLE KEEP THE ROAD. I ASK TO BE WRIT DOWN AS KEEPING IT." A petition, in due form, on stone, from a resident of eighty years' standing. The Statute of Roads does not say "Dvarrin". It says "who keeps a road". I have looked for the word "troll" in it. It is not excluded.
    grv_moot_clerk: I have clerked this Moot forty years and never once been surprised by a document. Entered: Grindle, Keeper of the Second Stair, at a stipend of one cheese monthly, lowered by rope. The Hammer of Roads will sign anything with a road in it. Tell the petitioner he is carved.
    take dph_petition
    quest dph_toll 20
    end
  if q.mq03 < 40
    grv_moot_clerk: Petitions are heard from the flag marked PETITIONS. Grievances from the flag marked GRIEVANCES. The Ironvow matter has its own flag now. We had one cut.
  elif q.mq03 < 60
    grv_moot_clerk: I carve the record. Every word. When your counsel speaks I use the wide chisel; it saves time on the capitals.
  elif grv_moot_defied
    grv_moot_clerk: "Counsel goes with her clients. Carve that too." I carved it. It is the deepest line on the slab. I did not mean it to be; my hand went heavy.
  else
    grv_moot_clerk: Four to three. I have carved closer. I carved the Soup Question of '61, which went to a recount and a duel. But I never carved one I was gladder to finish.

[npc grv_moot_usher]
name = Usher of the Hammers
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.2
script:
  if q.mq03 < 40
    grv_moot_usher: Weapons may be worn in the Moot. Words may be used as weapons in the Moot. Weapons may not be used as words. It is carved over the door; nobody reads it till afterwards.
  elif plume_stone
    grv_moot_usher: I have ushered three High Gravers and a hundred embassies. You are the first that came back from the errand they announced. It is irregular. I approve.
  else
    grv_moot_usher: When she came in, I announced her. "A draught," says the High Graver. Forty years I have waited for him to make a joke in session, and I was not permitted to laugh.

# ---- the three who can be swayed (in their halls until the vote; then in their seats)

[npc grv_hroda]
name = Hroda Geldspar, Hammer of Tallies
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.mq03 < 40
    grv_hroda: The Tally-Hall is open for payments from the first bell to the ninth. It is not open for conversation at any bell. The Moot sits shortly; whatever you want, want it there.
  elif grv_sway_debt
    grv_hroda: The account is closed and the stone is being cut. I have nothing against you now. I find it uncomfortable. Go and call your vote.
  else
    if !grv_debt_known
      set grv_debt_known
      grv_hroda: The embassy. You have come to tell me that the world is ending and I should vote accordingly. Everyone has. I do not vote on the world. I vote on accounts.
      grv_hroda: Forty-one years ago this hold pumped the Cinderfoot Company's Fourth Level dry. Three hundred marks of silver, agreed and carved. The Company says it paid. It waves a paper. PAPER. I could write "paid" on a cabbage leaf; it would be worth as much and keep longer.
      grv_hroda: There was a receipt-stone. Set in the Wall of Law, by the Statute of Gates, where all may see. Go and look at it. I will wait. I am good at it.
      grv_hroda: A debt without a receipt is a debt. I will not strike my hammer to open this hold to its debtors. It is nothing to do with the Fading. It is simply so.
    else
      grv_hroda: Three hundred marks, forty-one years, one stone that has gone white. Well?
    choice
      "The embassy will pay it. Three hundred." if gold >= 300
        gold -300
        grv_hroda: You are paying another's debt, and I think you are paying it a second time. I think so. I cannot prove it, and what I cannot prove I do not enter.
        grv_hroda: Received, of the embassy of Caldermark, three hundred, in full. It will be on the Wall by the ninth bell. You overpay like a human and without haggling like a fool, and I have a hold full of clever people who are no use to me at all. Tallies will strike for you.
        set grv_sway_debt
        set grv_debt_paid
        run grv_sway_count
      "I can read the white patch. The receipt is still there." if grv_debt_seen
        grv_hroda: Can you. Half the hold says it remembers what stood there. They remember it four different ways, and three of those to their own advantage.
        grv_hroda: Every receipt-stone ends with the mason's mark. No one outside the Tally-Hall troubles to learn them. Tell me the mark at the foot of that stone.
        choice
          "A hammer inside a ring."
            grv_hroda: That is the mark on our small coin. You have looked in your own purse and guessed. Out. Come back when you have looked at the wall.
          "Three chevrons and a dot."
            * Hroda Geldspar's stone beads stop clicking. It is, by the look of the clerk, the first time in some years.
            grv_hroda: Old Vigdis Marrowcut's mark. Dead these thirty years. It is on six stones in the hold and nowhere in any book. ...What did it say above the mark?
            * You tell her: PAID IN FULL, THE CINDERFOOT COMPANY, THREE HUNDRED MARKS, FOR THE PUMPING OF THE FOURTH LEVEL. WITNESS THIS STONE.
            grv_hroda: Then for forty-one years I have... no. For one month. It was paid, and I knew it was paid, and then the stone went white and I did not know it any longer, and I dunned an honest debtor for a month and felt righteous doing it.
            grv_hroda: That is what it does, then. It does not only take things. It makes liars of the careful. I have been keeping the door shut against the one witness who can read the hole.
            grv_hroda: Clerk. Cut a new stone. "Paid in full; witnessed by one whom the Margin does not hold." And Tallies strikes for the embassy. Do not thank me. It is arithmetic.
            set grv_sway_debt
            rep graven 5
            xp 300
            run grv_sway_count
          "A key over a wave."
            grv_hroda: That is a Port Sable chandler's stamp. I have it on forty crates of lamp oil. Out, and look at the wall before you look at me again.
      "I'll go and look at the stone."
        grv_hroda: Do. Third panel of the Wall of Law, west of the great avenue. It is the white one. There are, I regret, several white ones.
      "Has Cinderfoot offered to pay again?"
        grv_hroda: Their factor offered me half "to close the matter". One does not close a matter by halves. One closes a matter and then it is shut, like a ledger, or a gate.

[npc grv_hroda_seat]
name = Hroda Geldspar, Hammer of Tallies
sprite = char.dvarrin_f
face = face.folk.dvarrin_f.2
script:
  if q.mq03 == 50
    grv_hroda_seat: I am in my seat. My hammer is in my hand. All that is wanting is a High Graver to call the vote, and he is sitting just there.
  elif plume_stone
    grv_hroda_seat: I have opened a new ledger. On the left, what the hold knows it has. On the right, what the hold has lost and cannot name. The right-hand page is blank, of course. I make them initial it anyway. One accounts for what one can.
  else
    grv_hroda_seat: Your vote cost the hold nothing and may yet save it a great deal. It is the best bargain on my books, and I did not make it. Do not let that be known.

[npc grv_thrain]
name = Thrain Echohall, Hammer of Lore
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.mq03 < 40
    grv_thrain: Hush. I am listening to the hall. Say something in here and it comes back a little wiser. It is why I never leave. ...The Moot? Is it today? It is always today.
  elif grv_sway_riddle
    grv_thrain: A name that has been erased. Hm. Hm. I keep turning it over. I have set two cups out again this morning and I still do not know for whom. But now I know that I do not know. That is a great deal more than I had.
  else
    if !grv_riddle_met
      set grv_riddle_met
      grv_thrain: Ah. The petitioner. You will tell me the world is being rubbed out. They all tell me. I am three hundred and twelve; the world has been ending in one way or another since I had brown in my beard.
      grv_thrain: I will not be lectured. I will be ENTERTAINED. The old way: a duel of three riddles. Answer two and the Hammer of Lore strikes for you. Fail, and you may insult me and try again; that is also the old way.
      if party saffi
        saffi: Riddles. Finally, a civilised people. Let me...
        grv_thrain: Not you, bright one. You would win, and I would learn nothing. The other. The one I cannot get an echo off.
    else
      grv_thrain: Back, and your wits cooled, I hope. Three riddles. Two to carry. Begin again from the first; I am too old to remember where we stopped and too proud to ask.
    choice
      "Ask."
        run grv_riddle_duel
      "Not yet."
        grv_thrain: Then go away and be dull somewhere else. Mind the echo on the way out; it bites.

[script grv_riddle_duel]
script:
  set grv_riddle_score 0
  grv_thrain: The first. An easy one, for manners.
  grv_thrain: "I have a face that no one kisses and hands that hold nothing. I am struck every hour and never strike back. I tell the whole hold when to stop arguing and eat."
  choice
    "An anvil."
      grv_thrain: An anvil is struck oftener than hourly, if the smith is any good. And nothing in this hold has ever stopped an argument. No.
    "A clock."
      grv_thrain: The shift-clock in the great avenue. Just so. One.
      add grv_riddle_score 1
    "A debtor."
      grv_thrain: Ha! Geldspar would like that one. No.
  grv_thrain: The second. A miner's riddle; my grandfather's.
  grv_thrain: "Take from me and I grow greater. Add to me and I am less. Every hewer leaves one behind him, and no hewer ever carried one home."
  choice
    "A debt."
      grv_thrain: Take from a debt and it shrinks, more's the pity. No.
    "A beard."
      grv_thrain: Every hewer carries his beard home, or his wife wants to know why. No.
    "A hole."
      grv_thrain: A shaft, a pit, a hole. The more you take out of it, the more of it there is. Which is the whole history of my people, in a sentence. One for that.
      add grv_riddle_score 1
  grv_thrain: The third. This one is new. It came to me last month, in the night, and I do not know who made it. I have never before known a riddle without knowing its maker.
  grv_thrain: "No hand carved me, yet I was carved. No hall keeps me, yet I was kept. Strike me out and nobody mourns, for nobody knows. And yet one stands in this hall today who would."
  choice
    "A lie."
      grv_thrain: A lie is mourned by the liar, at least. No. ...No, it is not that. I had hoped it was that.
    "An echo."
      grv_thrain: I have lived among echoes all my life, child, and I would know a riddle about one. No.
    "A name that has been erased."
      * The old Dvarrin opens his eyes. They are very pale. The hall gives the answer back, twice, from two directions, and then a third time from somewhere it should not have had a wall.
      grv_thrain: ...And the one who would mourn is the one who cannot be made to forget. You.
      grv_thrain: I set two cups on that table every morning. Three hundred years I have lived alone, and I set out two cups, and there is a second stool with the seat worn, and I have been telling myself it was habit. Habit of WHAT?
      add grv_riddle_score 1
      set grv_riddle_third
  if grv_riddle_score >= 2
    if grv_riddle_third
      grv_thrain: I wanted to be entertained. Instead I have been told the truth in my own hall, by a stranger, in the form of an answer. That is the oldest trick in the Lore and I walked straight onto it.
      grv_thrain: The Hammer of Lore strikes for the embassy. Go down and find who is unmaking my riddles' makers. And if you learn whose cup that is... no. No, tell me. I would rather grieve than wonder.
    else
      grv_thrain: Two of three. It carries. You missed the last, and I am almost glad; I do not think I wanted it answered today. The Hammer of Lore strikes for the embassy. Come back and try the third when you have been down and seen what is there.
    set grv_sway_riddle
    xp 300
    run grv_sway_count
  else
    grv_thrain: Not two. A pity. The old way allows you an insult now; make it a good one, I collect them.
    choice
      "Your riddles are older than your beard and not so well kept."
        grv_thrain: HA. Serviceable. Come back and I will ask again.
      "With respect, Hammer, a clock would have known the first one."
        grv_thrain: Oh, that is nasty. That is going on the wall. Come back and I will ask again.
      "I'd sooner not."
        grv_thrain: Kindness! In a duel! You will never get on in this hold. Come back anyway.

[npc grv_thrain_seat]
name = Thrain Echohall, Hammer of Lore
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if q.mq03 == 50
    grv_thrain_seat: I am awake. I wish that entered in the record; it is not always so at a vote.
  elif plume_stone
    grv_thrain_seat: I have had the second stool moved to the hearth-side, and I talk to it. Do not look like that. I talked to it before. Now I do it on purpose.
  else
    grv_thrain_seat: Go down, go down. And listen, on the fourth stair. The Underway has an echo that answers in a voice not your own. I always took it for a trick of the stone. I am less sure of what I took things for, lately.

[npc grv_bryndis]
name = Bryndis Coalbraid, Hammer of Hearths
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.mq03 < 40
    grv_bryndis: If it's Moot business, the Moot sits shortly. If it's the boy, he's had his supper, whatever he tells you.
  elif grv_sway_heir
    grv_bryndis: It's on the mantel, between his father's and mine. Torvi asked what it says. I told him it says his da was a greedy little beast at table, and that it's the family motto.
  elif has grv_pebble
    * You hold out the pebble from the kobolds' hoard. The Hammer of Hearths looks at it as one might look at a door one has stopped expecting to open.
    grv_bryndis: Where... No. Don't tell me where. I know where. I've known where for six years; I only didn't know which heap of rock.
    * She turns it to the lamp. One word, in a careful adult hand, cut the day a child first said it.
    grv_bryndis: "MORE." Hah. Oh, hah. He was ten months old and he meant porridge. His father laughed so that he dropped the chisel, and then he said, well, that's a Coalbraid, and he cut it deep so it'd last.
    grv_bryndis: Aske went up to the Company's seams because one mountain wasn't enough for him. He wanted humans and weather and a say in things. More. And a roof came in, and I've sat in that Moot six years voting for less. Less gate. Less road. Less of anything that could take another one.
    if party brakka
      brakka: Bryndis. He was the best hewer on the Seventh, and he'd have had my uncle's seat off him by sixty. I never said. I should've carved it somewhere.
      grv_bryndis: You did, girl. You carved "COALBRAID HELD THIS ROOF" on the prop where they found him. I've seen it. I thought nobody had told you I had.
    choice
      "He sounds like someone worth voting for."
        grv_bryndis: He'd have liked you. He liked anybody who was going somewhere.
      "The word's still good."
        grv_bryndis: So it is. So it is. It's been good the whole time; I only couldn't read it for a while.
      "Will you vote, Hammer?"
        grv_bryndis: Straight to it. He was like that too. Yes.
    grv_bryndis: Hearths strikes for the embassy. Not for your Plume or your princess. For a ten-month-old with his fist in the porridge. You may tell the Moot so; I shall.
    take grv_pebble
    set grv_sway_heir
    xp 300
    run grv_sway_count
  elif cdf_pebble_sold
    grv_bryndis: They tell me a pebble with a Dvarrin word on it is in a curio-seller's case in Cinderfoot, between a stuffed owl and a human saint's toe. I don't ask how it came there. I only say that I'd know it, and that I would not haggle.
  else
    if !grv_heir_known
      set grv_heir_known
      grv_bryndis: You're the embassy. Sit, you're making the room tall. I know what you've come to say and I'll save your breath: I'm not against you. I'm not anything. I've not been anything for six years.
      grv_bryndis: My son Aske died in the Company's Seventh Gallery. That's his boy by the hearth, and that's his stool. We brought his body home. We never found his word-pebble, and a Dvarrin's not rightly buried without the first thing he ever said.
      grv_bryndis: So I can't seem to finish the thing. And until it's finished I vote for shut doors. It isn't reason. I'm the Hammer of Hearths; nobody chose me for reason.
    else
      grv_bryndis: A pebble the size of a thumb, in four levels of rock, and kobolds in it. I know what I'm asking. That's why I've never asked.
    choice
      "What does it look like?"
        grv_bryndis: River pebble, grey, worn on one side where he thumbed it. One word on it. I'll not tell you the word. If you find it you'll know, and if you tell me the wrong one I'll know that too.
      "I'll look for it."
        grv_bryndis: Don't promise. People promised, six years ago. Look, and if there's nothing, come and tell me there's nothing. That would be something.
      "The kobolds carry off what shines. Second level, they say."
        grv_bryndis: Then that's where his whole life's first word is. Under a kobold. Thale's knots. He'd have laughed.

[npc grv_bryndis_seat]
name = Bryndis Coalbraid, Hammer of Hearths
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if has grv_pebble and !grv_sway_heir
    * You hold out the pebble from the kobolds' hoard. The Hammer of Hearths goes very still in her stone seat.
    grv_bryndis_seat: "MORE." He was ten months old and he meant porridge. Six years I've waited for that, and it comes to me after the vote, from the hand of somebody in contempt. Well. He never did anything in the right order either.
    grv_bryndis_seat: Thank you. That is all. That is everything, but it is all I can say in this chair.
    take grv_pebble
    set grv_sway_heir
    rep graven 3
    xp 300
    end
  if q.mq03 == 50
    grv_bryndis_seat: I've my hammer. I've my word. Tell Dorrin to stop glowering and call it.
  elif plume_stone
    grv_bryndis_seat: Torvi wants to go up to Cinderfoot and see weather. I've said yes. I said it quickly, before I could hear myself.
  else
    grv_bryndis_seat: Go careful on the stairs. And come back; I've grown used to people coming back, this week. I'd like to keep the habit.

[npc grv_seal_guard]
name = Warden of the Seal
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.1
script:
  if q.mq03 < 40
    grv_seal_guard: The Underway. Sealed by the Seven Hammers, wax and lead and a stone the size of a hog. Nobody goes down. Nothing comes up. So far both halves of that have held.
  else
    grv_seal_guard: The Moot has your petition, they say. Until it's carved, I've a seal behind me and a halberd in front, and you're on the halberd side.
    grv_seal_guard: No offence meant. I'd rather the door were open. A door that's sealed, you start listening at it.

# ---------------------------------------------------------------- the Underway and the Forge

[script dph_isolde_meets]
script:
  if dph_isolde_met
    end
  set dph_isolde_met
  * The last stair of the Underway ends at a door of black iron, three times the height of any Dvarrin door, and warm to stand near. Somebody is sitting on the final milestone with a long sword across her knees.
  * Dark plate, a crest filed through with a single line. She is alone. No masks, no acolytes. She does not get up.
  if party corwin
    dph_isolde_forge: Corwin. You're late. I've been listening to you come down for an hour. You still favour the left knee.
    corwin: Isolde. You still sit with your back to the wall.
    dph_isolde_forge: It is the only thing I was taught that held.
    corwin: Where are your blank-faced friends?
    dph_isolde_forge: He does not spend them on dragons. He sent the one he could spare. I chose to find that restful.
  else
    dph_isolde_forge: The lamplighter. Hale's lamplighter. Where is he?
    * You tell her: at the camp, above.
    dph_isolde_forge: Then he will come when it matters. He always did. One retreat excepted, and he has paid for that longer than anyone asked him to.
  dph_isolde_forge: You want the Plume. I am ordered to bring it. Beyond that door the last thing left of the First Writing is asleep on top of it, and I have stood and looked at it, and I cannot take it alone. Neither can you.
  dph_isolde_forge: So. To the Forge floor, I do not strike at you and you do not strike at me. After the beast, we settle who carries the feather up.
  choice
    "You could just walk away from him. From Vael."
      dph_isolde_forge: I struck my name. There is no one left to walk away. Do not be kind to me, lamplighter; it is a waste of you.
    "A truce with an Erratum. Osric would have something to say."
      dph_isolde_forge: The lamplighter of Hollowmere. He held a lane against Dele with a glyph I had not seen in twenty years. I would have liked to hear what he said. I only saw the lamp fall.
    "Truce. Try anything and it ends."
      dph_isolde_forge: Good. Say it like that at the bottom, too.
  if party corwin
    corwin: Shield-brother rules, then. To the floor.
    dph_isolde_forge: Those were struck with the rest. ...Yes. Those.
  if party brakka
    brakka: Wait. WAIT. This is one of the ones who's been scraping my Wall? And we're to walk down a stair with her?
    dph_isolde_forge: I have never touched your Wall, smith. I cut names, one at a time, to their faces. What is happening to your Wall is done by people I do not care for.
    brakka: That's the worst defence I've ever heard, and I've heard my own.
  if party saffi
    saffi: For the record, I think this is a terrible idea, I can list the reasons, and I notice nobody is asking me to.
  if party elowen
    elowen: She does not lie. I have watched her eyes while she spoke. I do not say that she is safe. I say that she does not lie.
  * Isolde stands, in one movement, and puts her shoulder to the iron door. It opens on heat and a red dark.
  dph_isolde_forge: I go first. If you must put something in my back, be sure of it.
  quest mq03 70

[npc dph_isolde_rest]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  * Isolde has stopped where the gallery widens above a slow river of slag. She is sharpening nothing; she only has the stone in her hand.
  if !dph_isolde_talked
    set dph_isolde_talked
    dph_isolde_rest: Rest, if you rest. I will be here. The hounds do not come near me. They can smell that there is nothing written on me to chew.
  if party corwin
    choice
      "(Let Corwin speak to her.)"
        corwin: We held a service. I told you. Forty knights and the old King, and I got up and said you were the best of us. I'd have said it shorter if I'd known you were listening.
        dph_isolde_rest: You said I once carried you two miles with an arrow in me. It was a mile and a half.
        corwin: It was my speech.
        dph_isolde_rest: ...It was a good one. I said so. I do not say things twice.
        corwin: Why, Isolde? Not him. I can guess him; he's got a way of being right at people. Why the name?
        dph_isolde_rest: Because a knight-captain has a mother in Brindleford and a brother's children and a shield-brother who drinks. A name is a handle. I took the handle off. Now no one can pick them up by it.
        corwin: They don't know you.
        dph_isolde_rest: That is how I know it worked.
        set dph_isolde_heard
      "Why did Vael send you alone?"
        dph_isolde_rest: Because he has read how this goes, or says he has. He told me: "You will meet the Rusted Knight at the bottom, and it will be good for you." He says things like that. Like a physician.
      "(Leave her be.)"
        * She does not look up. The stone turns over once in her fingers.
  else
    choice
      "Why did Vael send you alone?"
        dph_isolde_rest: Because he has read how this goes, or says he has. He told me I would meet the Rusted Knight at the bottom. I have not, yet. It is a relief to find him wrong in small things.
      "What does your sword do?"
        dph_isolde_rest: It cuts names. If I take yours, the people who love you will set a place at table and not know for whom. ...I have tried to find yours, lamplighter, since the top of the stair. There is nothing there to put an edge to. I do not know what you are. Sit further off.
      "(Leave her be.)"
        * She does not look up.

[npc dph_isolde_forge]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  if plume_stone
    end
  * The Forge of the Wyrm. No Dvarrin built this: the anvils are the size of houses, and the hammers leaning by them were made for hands that had mountains for knuckles. Everything is cold but the floor.
  * In the middle, coiled round a plinth of black stone the way a cat coils round a warm pipe, the Wyrm of Brannoch is asleep. Its back is slag and its belly is banked coal. It breathes four times a minute. You count.
  * Under the long jaw, standing upright in the plinth like a quill in a stand: one grey feather.
  dph_isolde_forge: There. I can reach it. I cannot reach it without touching the beast. And my sword is no use; that thing is older than names. I looked for one to cut and found a noise like a rockfall.
  if party brakka
    brakka: Eight hundred years we've had "DO NOT WAKE THE WYRM" on the Wall. First course, big letters. And here's me about to watch a client do it. I'd object, but I want to see.
  if party saffi
    saffi: One: it is asleep. Two: it is the size of the Athenaeum. Three: there is no three, I've stopped at two, two is sufficient.
  if party elowen
    elowen: It dreams. I can nearly hear it. It dreams of a world with no small things in it at all. We would not have been worth stepping round.
  dph_isolde_forge: Someone must take it who can be quick and who can afford to be seen. I would say you, lamplighter. I do not think it can see you at all.
  choice
    "I'll take it. Everyone be ready."
      * You go forward. Nobody else does.
    "Lamps, wells, dragons. It's all reaching into dark places."
      * You go forward, since somebody has to and you made the joke.
    "Stand back."
      * You go forward. They stand back.
    "Not yet. We need a moment."
      dph_isolde_forge: Take it. It has slept two thousand years. It can spare you a quarter hour.
      end
  * Up close the Wyrm smells of struck flint. One nostril is the size of a well-mouth. You reach in under the jaw, past a tooth as long as your arm, and close your hand on the Plume of Stone.
  * It is heavy. It is so much heavier than a feather has any right to be. It comes out of the plinth with a sound like a chisel leaving a cut.
  fx shake
  * An eye opens. It is the size of a shield and the colour of the inside of a kiln. It looks straight through you, as though you were a gap in the air, and settles on everyone else.
  if party corwin
    corwin: Shields. SHIELDS. Lamplighter, behind me. That is not a request.
  * Isolde has already moved, wide, toward the tail. She does not look back to see whether you approve.
  fx flash
  battle forgewyrm noflee
  * The Wyrm of Brannoch lays its great head down again, on the bare plinth, with a sigh that blows the ash off the floor for forty yards. It is not dead. It has been persuaded, at length, the way one persuades an old dog off a chair.
  * The eye closes. Four breaths a minute. You count.
  if party brakka
    brakka: We did not just beat that. I want that understood. We out-argued it, and it's sleeping on the verdict.
  xp 1500
  heal
  * And then there is only the cooling floor, and the company, and Dame Isolde twenty paces off with her sword not yet sheathed.
  dph_isolde_forge: The truce was to the Forge floor. This is the floor. Give it to me, lamplighter.
  if party corwin
    corwin: No.
    * Ser Corwin Hale walks out between you and her. He is limping. He does not hurry.
  else
    * Boots on the last stair. Ser Corwin Hale, come down from the camp alone through every level of the Underway, with his shield on his arm and a great deal of dust on him.
    "Corwin": Somebody said she'd be here. I'd have come sooner. The knee.
    "Corwin": No, Isolde.
  "Corwin": You'll not take it from a lamplighter. You'll take it from me or not at all. That's how we were taught, and one of us still knows the lesson.
  dph_isolde_forge: You will lose. You are fifty-six and you have just fought a dragon.
  "Corwin": I've had worse. I've had worse this week.
  dph_isolde_forge: ...Alone, then. The rest of you stand off. If he falls I will not cut his name. I give my word. I still have that; it was not written anywhere they could reach.
  if party elowen
    elowen: Ser Corwin. I will not sing over you until it is done. But I will stand very near.
  * They salute. It is the same salute, a hair out of time, like two people singing a hymn they learned in the same pew.
  battle isolde_1 noflee nolose alone corwin
  set isolde_duel_1
  if won
    set dph_corwin_won
    * Her sword turns in the air and rings on the giants' floor. Isolde is on one knee with the rim of a very old, very dented shield resting against her gorget.
    dph_isolde_forge: ...You always did hit harder after you had apologised.
    "Corwin": I haven't apologised.
    dph_isolde_forge: You have been apologising for nine years. All of Brindleford could hear it.
    * He takes the shield away. He holds out a hand. She looks at it for a long time and does not take it, and gets up by herself.
    dph_isolde_forge: Keep the feather. He will have it from you in the end; he has read how this goes. But not from my hand, and not today. I find I am glad. Do not tell him I said glad.
  else
    * Corwin's shield goes one way and Corwin goes the other, and when the dust comes down he is on his back with the point of the name-cutting sword resting on the crest over his heart.
    "Corwin": Go on, then. You'd be doing me a favour. Nobody'd have to remember Greywatch.
    dph_isolde_forge: No. One of us should keep one.
    * She lifts the sword away and turns to you, and holds out her hand for the Plume. And stops. The point of the blade wanders, like a compass needle in an iron mine.
    dph_isolde_forge: ...I cannot find you. I am looking straight at you and there is nothing to put an edge to. It is like trying to cut the gap between two words.
    dph_isolde_forge: I was ordered to bring him the Plume. I was not told how to take it from someone who is not there. Keep it. He will have it from you in the end; he says he has read how this goes. Let him come and do his own reading.
  * She sheathes the sword. At the mouth of the gallery she stops, without turning round.
  dph_isolde_forge: Corwin. The speech. It was a mile and a half.
  * Then she is gone up into the dark, alone, the way she came.
  if party corwin
    corwin: ...It was two miles. I was there. I was the one being carried.
  give plume_stone_item
  set plume_stone
  * The Plume of Stone. It sits in the hand like a mason's chisel, and wherever its tip rests, the rock remembers being written.
  if party brakka
    brakka: Hold still, the lot of you. I'm not leaving this floor unsigned.
    * She takes a chisel from her belt and cuts a line of runes into the foot of the plinth, quick and deep: the names of the company, every one, and the day.
    brakka: Ink runs. Stone stays. You want to be remembered? Get carved.
    * Yours is there with the rest. She did not hesitate over it. In all the world's writing, this is the first time your name has been set down, and it is in granite, under a dragon.
  if party saffi
    saffi: Two Plumes or three or however many it is now, I've lost count, which I never do. I'd like it noted that I was right about this being a terrible idea and also that it worked.
  quest mq03 100
  xp 1200
  * The climb back is long, and nobody talks much. The Underway's echo follows you up, stair by stair, and on the fourth stair it says something in a voice that is not any of yours.
  warp grv_city U
  * Gravenhold: lamplight, hammers, argument. It sounds very much alive. High Graver Dorrin will want to see what was under his dragon.
  run plume_check

# ---- things found below

[script dph_rub_seventh]
script:
  * Under the grime of the gallery wall, cut by a Dvarrin hand into a pit-prop of stone: COALBRAID HELD THIS ROOF WHILE NINE GOT OUT. B.I. CARVED IT.
  if party brakka
    brakka: That's mine. That's all I could do for him. Don't read it aloud, I've managed six years.

[script dph_rub_forge_door]
script:
  * Letters come up grey under your hand, in the square Dvarrin script, very old: BELOW IS NOT OURS. WE FOUND IT MADE. WE MADE THE STAIR TO IT, AND THEN WE MADE THE LAW AGAINST THE STAIR. LET THAT STAND FOR US.
  if party saffi
    saffi: "We found it made." That's the First Writing. They built a road down to a ruin older than gods and then legislated against their own curiosity. I have never felt so understood by a wall.

[script dph_rub_first_writing]
script:
  * These are not letters. They are gouges the length of a man, in rows, in the living rock. Under your fingers they almost mean something: a weight, a heat, a word for "mountain" that is also the mountain.
  * The Scriveners wrote this, and found it crude, and scraped it. The scraping missed a line.
  if !dph_first_writing_seen
    set dph_first_writing_seen
    xp 250
