# Mount Colophon: Quire 10. Every place in the book, replayed in white; then the Last Page.

# ------------------------------------------------------------ the echoes

[script col_echo_1]
script:
  * The stair opens on a village green. You know the slope of it under your feet before you know what it is. A mill. A well. Three lamp-posts. All of it white: not snowed on, but drawn in outline and never coloured in.
  * Hollowmere. The mountain is made of everywhere you have been. It has started at the beginning, as a careful reader would.
  * A white figure stands in the mill lane with a lamp in its hand. It has a lamplighter's coat and a way of standing you would know in the dark. It turns its head. It says, in no voice at all:
  "The white figure": Run, {wren}, and don't
  * It stops there. It always stops there. Then it begins again from the turn of the head, as a line does when a finger is drawn back along it.
  if party corwin
    corwin: Don't answer it, lamplighter. It's not him. It's the hole he left, being shown to us. That's a cheap trick and I've seen it work on better soldiers than me.
  if party mari
    mari: He is unwriting the world in the order it was read. Hollowmere first. He means to end where you began, so that nothing of you is left over.
  choice
    "(Light the three lamps.)"
      * Kindle: a caret in the air, three times. They are not real lamps. They light anyway, yellow, the only colour on the mountain. The white figure looks at them, and for once does not begin again.
      set col_lit_lamps
    "(Walk past. It isn't him.)"
      * You walk past. It is the hardest forty yards of the climb, and there is a mountain still to come.
  * Out of the white mill road come blank masks, as they came that night. They have had a year to learn you can be hit.
  battle white_knight white_knight errata_shade noflee
  * The green is quiet. Behind you the white figure has put down its lamp. It does not say the line again.
  xp 3000

[script col_echo_2]
script:
  * A bridge, in white, with a toll-bar across it and a white sergeant who holds up a hand. NO WRIT, NO CROSSING. Beyond it a white inn; through the window, a big man asleep on a table with a white tankard.
  if party corwin
    corwin: That's me. That's what I looked like. ... I'd have left me there. I'm obliged you didn't.
  * And past the inn, impossibly, a stair, and at the top of the stair a keep with grey soldiers walking their rounds. The mountain has no patience with geography. It has folded Caldermark in three like a letter.
  * On the stair something is sitting with its legs dangling: a shape in black and white motley with a quill like a scythe across its knees. It has no face under the grin. It is the outline a laugh leaves.
  "The shade of Mister Dele": Stet, stet, stet... no.
  if dele_dead
    * It is not him. He is dead; you saw it. This is the proof-mark he left in the world, still doing what it was drawn to do.
  if party nib
    nib: Nib killed you. Nib was THERE. Nib will do it again as many times as the mountain likes. Nib has a song with forty verses and all the time in the world.
  "The shade of Mister Dele": Dele.
  battle errata_shade last_line last_line noflee
  * The motley comes apart into ruled lines and the lines into nothing. On the white stair lies a real thing: a jester's bell, tin, very small. It does not ring.
  xp 3200

[script col_echo_3]
script:
  * Trees. White trunks going up into a white canopy, and between them paths that move when you are not looking. Somewhere a kettle is on.
  * A cottage, in outline. Shelves and shelves of jars, each one white and empty, each one labelled in a round kind hand. And in the doorway a stout smiling shape in a shawl, with a shadow that is a hole.
  "The shade of Mother Lacuna": Oh, don't look at me like that, duck. They ASKED.
  if party elowen
    elowen: That is not Lacuna. That is only her appetite, walking. I am glad. I should not have liked to meet her again and find I still had something to say.
  if jars_smashed
    * The jars are empty because you emptied them. Every one of those labels went home. The shade keeps touching the shelves, counting, and coming up short.
  else
    * The jars are empty here. Somewhere far south they are still full, on a real shelf, and their owners are smiling. The shade pats them fondly as it comes.
  if pal_ally_sylvar
    * An arrow stands in the door-post beside it. Then another. Grey fletching, a hair to the left. From far down the mountain comes a Sylvar horn, three notes, and the thing in the doorway flinches as from a name.
    battle errata_shade noflee
  else
    battle errata_shade unwritten_beast noflee
  * The cottage is only lines. The kettle, wherever it was, has boiled dry.
  xp 3400

[script col_echo_4]
script:
  * A hall under a mountain, inside a mountain. The Wall of Law goes up into the dark, and every statute on it is white: not erased, simply not there yet, or not there any more. It is hard to tell which on Colophon.
  if party brakka
    brakka: That's the Wall. That's OUR Wall, and there's not a clause on it. Don't tell Uncle. No. DO tell Uncle. I want to see his face.
  * Below the Wall something huge is curled, drawn in a single unbroken line: a wyrm of the First Writing, asleep on nothing.
  if pal_ally_dvarrin
    * And cut into the white stair in front of you, tread after tread, deep and square and dressed, are four words in Dvarrin runes. They go up as far as you can see. WE ARE STILL HERE. WE ARE STILL HERE.
    * The Hammers have been up this far in the night. Nothing white has cared to stand on those stairs since. The outline wyrm does not wake.
    if party brakka
      brakka: They CARVED the mountain. They carved HIS mountain. HA! Now THAT is what I call a rebuttal!
    xp 3600
  else
    * The line that is the wyrm lifts its head. Pages peel off the blank Wall and fold themselves into things with fists.
    battle page_golem page_golem white_knight noflee
    * The pages lie where they fell. You notice that each one has four words on it, faint, as if pressed through from a slab on the other side: WE ARE STILL HERE.
    xp 3600
  * Above the hall there is daylight, and the smell of a fire, and somebody swearing at a mule.

[script col_camp1_enter]
script:
  if !col_camp1_reached
    set col_camp1_reached
    * A shoulder of the mountain, out of the wind. A fire, a tent, a mule. People who followed you up as far as people can.
    * Somebody has stuck a board in the snow. It says: THE DEDICATION. Under it, in another hand: (this page usually says who the book is for).
    if q.mq10 < 20
      quest mq10 20

[npc col_bede]
name = Brother Bede
sprite = char.monk
face = face.folk.monk.1
script:
  col_bede: Sit. We are reading you. Can you hear it? Down the mountain. Four hundred scribes if they came, forty monks if they did not, saying your names in rota. It does not stop. That is why you are still a company.
  choice
    "Rest here."
      col_bede: Names, slowly. Yours last. I know you have none; say what the lamplighter called you. It has always been enough.
      heal
      save
    "Change who walks with me."
      party
    "What is this mountain?"
      col_bede: A colophon is the note at the end of a book: who made it, where, with what. The Scriveners signed here when the Third Writing was done. It is the one place the world admits it was written.
      col_bede: So it is the one place it can be unwritten. He is at the top with the pen, going down the page from the end. What you are climbing through is what he has finished with.
    "We'll go on."

[npc col_tam]
name = Tam Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  col_tam: Uncle Wilmot said charge cost. So it's cost. I'd like it known I argued.
  col_tam: The mule's called Postscript. She won't go higher than this. She's got more sense than the rest of us put together and I've told her so.
  choice
    "Show me."
      shop col_sutler
    "Why did you come up?"
      col_tam: Somebody had to bring the tea. That's the honest answer. The other one is I'm nineteen and I didn't want to be the fellow who stayed down. Don't tell the mule; she thinks it was the tea.
    "Nothing."

[npc col_greta]
name = Hammer Greta Coalbrow
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.7
script:
  col_greta: Four hundred and twelve steps cut, dressed and lettered between here and the foot. I'd have done the lot, but the stone gets vague above this camp. Chisel goes in and there's nothing behind it.
  col_greta: Listen. I voted against coming. I was one of the three. I'm telling you so you'll know it's a convert talking: I've never cut a truer line than the one on those stairs.
  if party brakka
    col_greta: Ironvow. Your serifs are sloppy and your uncle's proud of you. I'm to tell you only the first part.

[npc col_ithiel]
name = Warden Ithiel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  col_ithiel: There are no trees above the first hundred paces. So we planted one. A rowan, in a pot, by the tent. It is our tree-line. We are holding it.
  col_ithiel: Do not laugh. Everything anyone has ever defended began as something small in a pot.

[npc col_stonewife]
name = Mother Garrow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  col_stonewife: I'm nobody. I'm from Lastlight. I followed the army up with a kettle because I couldn't sit at home.
  col_stonewife: I had four sons. I think. I've four hooks by the door and four bowls. I can't see their faces, but I know how much porridge to make. That's a kind of remembering, isn't it? The hands do it.
  if q.col_cairn >= 10 and !col_tokens_laid
    col_stonewife: The cairn's at the top camp, they say. If you've things to lay, lay them careful. And look at what's there already. Folk have been leaving things on this mountain a long while. Not all of them ours.

[npc col_runner]
name = Orrin Six-Dogs
sprite = char.farmer
face = face.folk.farmer.2
script:
  col_runner: Six dogs and a sledge, as far up as dogs'll go. They don't mind the white. It's the quiet they don't like.
  choice
    "Take me down to Lastlight."
      time 180
      warp lst_town A
    "Stay ready."
      col_runner: I'll be here. I've a blanket and a low opinion of mountains.

[script col_echo_5]
script:
  * Shelves. A maze of them, a library's lower floors, and every book on every shelf has a white spine and white leaves. You take one down. It is not blank. It is a book of blank: each page a careful, deliberate absence, justified at both margins.
  if party saffi
    saffi: The Blank Stacks. He's shelved them properly. Look, he's even kept the classification. Of course he has. He was the Royal Archivist. He's not destroying the Library. He's ACCESSIONING it.
  * At the end of the stack there is fire. It is white and gives no heat and the books go into it without curling. A thin gentle shape stands beside it with gloved hands folded, watching, as a physician watches a fever break.
  "The shade of Brother Sallow": There, now. Doesn't that feel lighter?
  if pal_ally_qasreth
    * Across the brow of the shape, as across a forged deed, a line of red script writes itself in a fair Qasrethi hand: COUNTER-SIGNED. VOID. Down the mountain, four hundred pens have reached his name in the rota.
    battle errata_shade proof_reader noflee
  else
    battle errata_shade proof_reader proof_reader noflee
  if library_saved
    * The white fire goes out. You put the book back on its shelf. Far away and a year ago, the real one is on the real shelf, a little scorched at the corner. You were fast enough.
  else
    * The white fire goes out. You put the book back on its shelf, for form's sake. Far away and a year ago the real one burned.
    if party saffi
      saffi: I know the count. To the scroll. I'm going to write every title out from memory when this is over. It'll take me the rest of my life. Good. I wanted something to do.
  xp 3800

[script col_echo_6]
script:
  * The floor moves. It is a deck, white planks, white rigging, a white sea standing motionless in waves all round. A flag hangs from the mast with nothing on it at all.
  if party nib
    nib: The Marginal Gains! In chalk! Nib wonders if chalk-Nib is in chalk-barrel, stealing chalk-apples. Nib would be.
  * The mast is burning with the same cold fire. Up in the cross-trees something in motley is laughing without sound, swinging its legs, drawing a line in the air over a spot of sea where once there were forty houses.
  if pal_ally_flag
    * Far below on the mountain's flank somebody fires a whaling-gun, for no reason but high spirits. The sound comes up the stairs like a cork leaving a bottle. On the white deck, the shape in the rigging loses its footing.
    battle errata_shade last_line noflee
  else
    battle errata_shade last_line last_line noflee
  * The deck is a floor again. Where the shade pointed, on the white sea, there is now a small smudge of green: a lily-pad, drawn in outline, with a suggestion of a roof.
  if party nib
    nib: One. It has put one back. By accident, because Nib was looking. Thirty-nine to go. Nib can look VERY hard.
  xp 4000

[script col_echo_7]
script:
  * Black water, white, and lily-roads, and a moon in the ceiling with its eye closed. The Moon Abbey's cloister goes round a mere that reflects nothing.
  * This is where you were told the first half. The gods erased Asterane. You walked through it in ghost-text and something made of the company's regrets stood up at the end of it.
  * It stands up again. It has learned new ones.
  "The Unfinished": You were given a year. Look what you did with it. Look who is not here.
  if hesper_erased
    * It has Hesper's hands. It has the stoop of a toll-sergeant, a gate-captain's frosted brows, a nurse's fold of the blanket. It is every person you could not get to in time, drawn in one line.
  if party mari
    mari: It is only a list of things that went wrong. Anyone can compile one. I have a longer one, and I am still walking.
  if party isolde
    isolde: Nine hundred. It hasn't got mine in it. Mine wouldn't fit.
  battle unwritten_beast blank_seraph noflee
  * It does not fall. It finishes: the outline closes, the blank pieces fill, and for a moment it is a whole knight, saluting. Then it is not needed any more.
  * A voice you know, dry as paper, from no direction: "It was a blank sheet, and it was warm."
  xp 4200

[script col_echo_8]
script:
  * A vault. Shelves of warded cases, a reading-desk, and five empty stands where five feathers were laid. A white woman is standing with her hands held out, giving something away.
  "The white figure": I am so sorry. I am not sorry enough.
  * Hesper. Then the wall of the vault is a street, and the street is a bridge, and the river under it does not move. Highcalder, the night the candle went out. At the middle of the bridge someone is standing with a long straight sword.
  if isolde_spared
    * It is in dark plate with a struck-through crest. It is not Isolde. It is the line she drew through herself, still standing where she left it, with a sword that cuts names.
    if party isolde
      isolde: That's mine. Stand back. I made it. I'll unmake it.
      isolde: You. Strikethrough. I have a name. Kerr. I'm taking it back. Say it or stand aside.
      * The shade says nothing. It never had anything to say. That was the whole idea of it.
    if party corwin
      corwin: She wore that for nine years and I never once saw under it. I see under it now. There's nothing. There was never anything under it but her.
    battle errata_shade white_knight noflee
    * The struck-through crest lies on the bridge. Someone has drawn a second line across the first, at an angle, the way a proof-reader does to say: no. Restore.
  else
    * It is Dame Isolde. Not a shade. The river did not keep her. She has walked here on her own feet, by a road nobody else could have survived, to stand on the last bridge there is.
    "Dame Isolde": He said you'd come this way. He said everyone does. I asked for the bridge.
    if party corwin
      corwin: Isolde. You went into the water.
      "Dame Isolde": I came out. No one saw. No one ever does. Draw, Corwin. I'm tired, and you're the only one left who'd do it properly.
      corwin: I held a service for you once. I'm not holding another. Yield.
      "Dame Isolde": There's nobody under this to yield. I struck her. Draw.
    else
      "Dame Isolde": I had hoped Hale would be with you. It doesn't matter. Draw.
    battle isolde_2 white_knight white_knight noflee
    * She goes to one knee. The sword that cuts names lies across the bridge between you. She does not reach for it.
    "Dame Isolde": Don't. I know what you'd say. It's late for it. Go up. He's waiting. He's kinder than I was; that's what makes him worse.
    * She gets up, slowly, and walks down the mountain the way you came, through Qasreth, through the forest, through a white village with three lamps. She does not look back. You do not see her again.
    if party corwin
      corwin: Kerr. Isolde Kerr. Knight-Captain. ... I said it. She'll have heard. She always heard.
  * Beyond the bridge there is a fire, and tents, and above the tents the last of the mountain.
  xp 4500

[script col_camp2_enter]
script:
  if !col_camp2_reached
    set col_camp2_reached
    * The second camp, under the summit. The board in the snow says: THE ERRATA SLIP. Under it: (the little paper where a book owns up to its mistakes).
    * There is a cairn at the edge of the ledge. People have been leaving things on it for longer than this army has existed.
    if q.mq10 < 30
      quest mq10 30

[npc col_vesper]
name = Sister Vesper
sprite = char.monk
face = face.folk.monk.5
script:
  col_vesper: I said I would be as high as an old woman could be carried. This is it. Four Dvarrin and a chair. They sang the whole way. I now know eleven verses about a goat.
  choice
    "Rest here."
      col_vesper: Sit, child. Water's hot. Names, now.
      heal
      save
    "Change who walks with me."
      party
    "What will he say to me?"
      col_vesper: The truth, mostly. He is not a liar. That is why he has been so hard to stop. He will tell you the world hurts, and it does. He will tell you he can end that, and he can.
      col_vesper: He will not tell you what it costs, because he has stopped being able to see it. He paid it so long ago. You will have to tell HIM. I do not envy you. I do not think anyone else could.
    "We'll go on."

[npc col_tam2]
name = Tam Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  col_tam2: Postscript wouldn't come. I carried it all up myself. Two trips. I want that in the saga: "and a grocer's nephew, twice".
  choice
    "Show me."
      shop col_sutler
    "Nothing."

[npc col_jory]
name = Jory Half-a-Crown
sprite = char.pirate
face = face.folk.pirate.1
script:
  col_jory: We hauled a longboat to the top camp. Don't ask. The Admiral says if the world goes white we'll want something to row in. I said row in WHAT. She said "that's the spirit".
  col_jory: If you see Nix up there, tell him the Blotted Flag paid in full. Tell him we want a receipt.

[npc col_layla]
name = Scribe-Sergeant Layla
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  col_layla: We are on the nine-hundredth reading of the roll. My scribes have blisters. One has lost his voice and is mouthing it. The Calligarch's instruction was "until they come down". She did not specify a limit. She never does.
  if party saffi
    col_layla: Highness. Your name is on the roll under "Safiya al-Zahir, scholar". Not "princess". The Scribe-General asked which, and Her Radiance said: "Whichever she'd choose. She'll have chosen by now."
    saffi: ... Scholar. Leave it as it is.

[npc col_runner2]
name = A Lastlight Picket
sprite = char.guard
face = face.folk.guard.0
script:
  col_runner2: Captain Brask's compliments, and the shoulder's held. She says to tell you she's still counting.
  choice
    "Take me down to Lastlight."
      * It is a long way down. It is shorter than it was.
      time 240
      warp lst_town A
    "Hold here."

[script col_cairn]
script:
  if col_tokens_laid
    * The cairn. Berta's spoon, a wick-end, a notched stake, a blank tag, each wedged where the wind will not get it. They look as if they had always been here.
    end
  * A cairn of ordinary stones, waist-high. Wedged into it, everywhere: a child's shoe. A wedding spoon. A Sylvar bead. A Dvarrin tag gone green. A comb of Asteranean make, two thousand years old, clean as the day it was set down.
  * People have been climbing this far, and leaving something, and going home, since before the Third Writing was dry.
  if q.col_cairn == 10 and has col_token_spoon and has col_token_wick and has col_token_stake and has col_token_tag
    * You set them in, one at a time. The spoon that fed everyone. The inch of every night. The stake for the border that is not. The promise with nothing on it.
    take col_token_spoon
    take col_token_wick
    take col_token_stake
    take col_token_tag
    set col_tokens_laid
    * When you settle the tag, a stone shifts, and behind it is something that does not belong to this army or to Lastlight.
    * A hair-ribbon. Blue, once. Tied round a pebble in a scholar's knot: the same knot as on a blanket, in a letter, in a cupboard. It has been here twelve winters.
    * He came up here first. Before the Crown, before the Order, before any of it. He climbed as far as people climb, and left the one thing he had of hers on the pile with everyone else's, like anybody. And then he kept walking.
    if party mari
      mari: He was one of us for exactly as long as it took to tie that. I should like to have met him that day. I think I could have talked him down. I was very persuasive, at fourteen.
    choice
      "(Take the ribbon. He should see it again.)"
        give col_ribbon
        * It weighs nothing. You put it in the coat pocket on the other side from the page.
      "(Leave it. It's the last ordinary thing he did.)"
        * You put the stone back, gently, the way you found it.
    give seed_might
    give seed_wit
    give seed_life
    xp 6000
    quest col_cairn 100
  elif q.col_cairn == 10
    * You have not got everything Lastlight meant to send. Berta's spoon, Henna's wick-end, Ines's stake, the old serjeant's tag. It would be wrong to lay half a town.
  else
    * You have nothing to add. You stand a minute anyway. It seems to be what the cairn is for.

[script col_echo_9]
script:
  * Dark sky, pale ground: but here the dark is white and the pale is whiter, a negative of a negative. Towers. A well that flows upward. A street with lamps along it, every lamp trimmed.
  * The Verso, replayed. He has reached the back of the page. There is not much book left.
  * A white figure in a lamplighter's coat is walking the street with a taper. It stops at each post. It does not say anything; this one was not taken mid-sentence. It only does the work.
  if party mari
    mari: That is my city. That is the tower I watched from. He has got the proportions right. He was always a careful copyist. I wish he had been a worse one; I might have missed it less.
  "A voice under everything": I read every draft. I am the only one who ever did. Do you know what every one of them has in common, little blank?
  choice
    "The crying. You told me."
      "A voice under everything": I did. You listened. Nobody listens to the editor. They only wait for him to finish so they can go on being wrong.
    "Somebody in each one kept the lamps."
      "A voice under everything": ... That is not in my notes.
      "A voice under everything": It is in the text. I see it. I had marked it as incidental. I shall look at it again. I have time. I am about to have a great deal of time.
    "Get out of my head."
      "A voice under everything": I am not in your head. There is nothing in there with my mark on it. That is what I find so restful about you.
  "A voice under everything": He is nearly done. When he falls, and he will, you hit very hard for a draft, the Crown will be empty, and I shall come up into it. I am telling you so that it will be fair. I was always fair. It is all I was ever for.
  * The towers fold themselves into things with too many wings.
  battle blank_seraph blank_seraph noflee
  * The white lamplighter has reached the end of the street. It looks back along its lit lamps, once, with what would be satisfaction if it had a face. Then the street is a stair.
  xp 5000

[script col_echo_10]
script:
  * Snow, a palisade, a ring of logs. A fire, white, laid and lit. Last night.
  * They are all there in outline, in the order they always sit. The mountain has drawn them carefully: the strap in the knight's hands, the unstrung bow, the hammer with a new word on its cheek.
  if corwin_joined
    * The white knight looks up from his strap. He says a name. You cannot hear which. You know which.
  if elowen_joined
    * The white archer has her sleeve rolled to the shoulder. The script on the arm is the only writing on the whole mountain that is not blank.
  if nib_joined
    * The small white shape by the fire is counting on its fingers: thirty-one, thirty-two. It does not slow down.
  if mari_joined
    * The palest of them is holding something up to the fire to see the light come through it. It is hard to tell the bread from the hand.
  * There is one log with nobody on it. Yours. The mountain has replayed everything in the book, every town and every death, and when it came to you it had nothing to draw.
  * He cannot read you. He cannot write you. He has reached the last scene of the story and there is a hole in the middle of it the shape of a person, and the hole is warm.
  if party corwin
    corwin: That's it, then. That's all of it. A whole world's worth and it comes down to an empty seat at a fire. ... He's going to hate that. Good.
  if party saffi
    saffi: He's indexed the entire world and you're the one entry with no page reference. As a scholar, I want you to know that is the single most annoying thing you could possibly be.
  if party brakka
    brakka: Sit on it. Go on. It's YOUR log. Sit on it and let the hill see somebody's home.
  * You sit down on the log. For a moment you are back there: the smell of birch, a ham, a very silly song. Then you get up, because there is a stair behind the fire, and it only goes one way.
  heal
  xp 5000

# ------------------------------------------------------------ the Last Page

[script col_last_enter]
script:
  if !col_last_seen
    set col_last_seen
    fx blank
    * The top of Mount Colophon is flat, and it is not rock. It is a page. Vast, cream-white, faintly ruled. It gives a little underfoot, as vellum does.
    * At the far edge of it the world stops. Not at a cliff. It stops the way writing stops: mid-line, the last word still wet. Beyond is the Blank, without edges, and it is not evil. It is only what a page is before.
    * A tall spare man in a grey scholar's coat stands with his back to you, writing downward in the air. Each stroke, a line of the world behind him goes white: a hill, a road, a roof. He does it with great care. He does not want to smudge.
    * There is a circlet on his head that does not sit quite right. It keeps slipping, a little, as a thing does that was made for another size.
    if q.mq10 < 40
      quest mq10 40

[script col_rub_colophon]
script:
  * The surface of the Last Page, near the margin. You rub it with the flat of your hand, as you have rubbed walls and stones and chairs the length of the world. It gives up its text slowly; it has been waiting a very long time to be asked.
  "The Last Page": THIS BOOK WAS BEGUN BY SIX HANDS AND FINISHED BY FIVE. THE SIXTH WOULD NOT SIGN. HE SAID IT WAS NOT READY. HE WAS RIGHT. WE PUBLISHED ANYWAY.
  if !col_rubbed_col
    set col_rubbed_col
    xp 2000

[script col_rub_halftitle]
script:
  * A slab at the turn of the stair, smooth as a flyleaf. Under your palm, a single centred line.
  "The slab": AUMEREN. THE THIRD WRITING. And, smaller, in a hand that sounds tired even in stone: we hope this one is kinder.
  if !col_rubbed_half
    set col_rubbed_half
    xp 1000

[script col_rub_footnote]
script:
  * Low on the shelving wall, where a footnote would go, a line so small you find it with your fingertip before your eye.
  "The wall": 1. The author concedes that grief was not in the first plan. It came in with love and could not be got out without taking love too. He tried. See under: Asterane.
  if !col_rubbed_foot
    set col_rubbed_foot
    xp 1000

[script col_rub_errata]
script:
  * A pale oblong on the cave wall, like the ghost of a paper once pasted there. You rub, and print comes up, set crooked by somebody in a hurry.
  "The slip": ERRATA. For "the Fading" read "the Lord Redactor". For "fate" read "habit". For "the Unwritten" read
  * It stops there. Whoever set the slip did not know what to put.
  if !col_rubbed_err
    set col_rubbed_err
    xp 1000

[npc col_vael]
name = Vael
sprite = char.vael
face = face.vael
script:
  * He finishes the line he is on. He caps the pen. He turns round. He is younger than you expected and looks as if he has not slept since a winter twelve years ago.
  col_vael: You. The gap. I know you now. I *made* you. I wanted her back so badly that I tried to write her, and I got... a space the shape of a person.
  col_vael: I left you where it was warm. It was the last kind thing I did.
  choice
    "It was enough. Come down."
      col_vael: Enough. You say that as if it were a small word. I had forgotten it was a word at all.
    "You were a terrible father for about a week. Osric did the rest."
      col_vael: Osric. Vane? The lamp-house at the end of... of course. Of course it was his door. He always did leave a light. He wrote to me once to say he had found something. I never opened it. I thought it was about a catalogue.
    "Then you know I can't be erased. Put it down."
      col_vael: I know. I have been trying to strike you for nine years without knowing what I was aiming at. It was like trying to read the gap between two words.
    "(Hold out the ribbon.)" if has col_ribbon
      * You hold it out. Blue, once. A scholar's knot round a pebble.
      * He does not take it. He looks at it for a long time, and the hand with the pen in it comes down to his side on its own.
      col_vael: I left that at the cairn. I had forgotten I ever stopped there. I had forgotten I was ever the kind of man who would.
      col_vael: She tied it herself that morning. Badly. I retied it. She was furious. I have that. I have kept that, at least. I wrote it on my arm.
      set col_ribbon_shown
  if has asm_page
    col_vael: You have read the page at the monastery. I can see it on you; it is the only thing on this mountain I did not put here. Then you know what she asked for.
    col_vael: "Someone to be older than." I told her such things could not be had by asking. That was the last thing I ever taught her, and it was false. Here you are.
  col_vael: Listen to me. Not as an enemy. I am not going to hurt you. I have never wanted to hurt anyone; it is the whole reason for all of this.
  col_vael: I can write a world in which she lives. In which Osric was never taken, and your knight's village stands, and the Sylvar girl's arm is whole. No one is erased. No one dies. No one is ever nine years old in a white field with her father running and not fast enough.
  col_vael: And I can write you into it. Properly. With a name. You would have a place in the Margin, and a sister who orders you about. You would never have been left on a step. Tell me what is wrong with that. I have looked for nine years and I cannot find the flaw.
  if party mari
    mari: I can. I held that pen at fourteen, Lord Redactor, with a better hand than yours. The flaw is that nobody in your world would be surprised. Not once. Not by anything. I know. I lived in it. We called it Asterane.
  if party corwin
    corwin: My village stands, in your book. And the man who learned something from losing it? He's not in there. You'd be saving them from me by making sure I never became anyone worth having around.
  if party elowen
    elowen: You would write my arm whole. With whose life? Not mine. I have read mine to someone. It is spoken for.
  if party nib
    nib: Forty houses, back? ... Nib wants that. Nib wants it so much. But Nib asks: is there a song, in the kind world? No. Because nothing was lost. So nobody ever sings about the houses. They are just houses. Nib does not know if that is better. Nib thinks you do not know either.
  if party isolde
    isolde: You told me it was only a line through a word. It was a line through everyone who knew the word. You never count them. You only count the one.
  choice
    "The flaw is that it wouldn't be her. It'd be someone you wrote, with her name."
      col_vael: ... You would know. You are the only one who would.
    "You'd erase everyone alive to make room. That's rather a large flaw."
      col_vael: They would not suffer. They would simply not have been. I have watched it. Their faces go smooth.
      col_vael: That was Sallow's phrase. I am using Sallow's phrase. When did I begin doing that?
    "There's no flaw. It's perfect. That's what's wrong with it."
      col_vael: That is what Hesper said. On the first day. Before I showed her the page where she does not bury her son. Then she stopped saying it.
  col_vael: I am too far up the mountain to come down, child. I have unmade too much to stop one line short. If I stop now, then all of it was only... damage. Do you see? I have to finish, or I am only a man who did a terrible thing because he was sad.
  col_vael: So I am going to finish. And you are going to try to stop me, because Osric raised you, and that is what he would raise. I am sorry. I should have knocked.
  battle vael_1 noflee
  * The grey coat is torn at the shoulder. He looks at the tear with mild surprise, as at a misprint. Then he lifts the pen, and does not write on the air. He writes on the PAGE.
  fx page
  col_vael: I was the Archivist. I kept what others wrote. I was good at it, and it was not enough. Let me show you the other thing I learned to be.
  * The ground reads differently. Where you were standing there is a clause that says you are standing somewhere else. The Crown has stopped slipping. The world behind him is going white a paragraph at a time.
  battle vael_2 noflee
  fx flash
  * The pen falters. From far below, up ten floors of white, comes a sound like surf: voices, hundreds, saying names in rota. Yours last. They have not stopped. He hears it. He cannot make the names go.
  heal
  * He is not the Author any more. The Crown has slid down over one eye. He pushes it back with the wrist of the hand that holds the pen, the way a tired clerk pushes up his spectacles, and comes at you with nothing but the pen-knife.
  col_vael: I cannot stop. Do you understand? I can't. If I stop, she is only dead. She is only a little girl who died, and I am only her father, and there is nothing to be DONE. I cannot be only that. I do not know how.
  battle vael_3 noflee
  * He stops. Not struck down: stopped, the knife an inch from your coat, exactly over the place where the page is. He can feel it. It is warm.
  col_vael: ... It took.
  col_vael: I thought you fell through. I thought it failed. I sat in that room for three nights writing her name and I got one thing right in my whole life and I left it on a doorstep and went away to end the world.
  * The pen-knife falls on the Last Page and does not make a mark. Vaughn Vael sits down beside it, all at once, like a man whose strings have been cut, and puts his ink-stained hands over his face.
  if col_ribbon_shown
    * After a while one of the hands comes down and feels in the air beside him, blind, and you put the ribbon into it. It closes.
  col_vael: She would have been twenty-one. She'd have been unbearable. She would have liked you. She would have said you were hers.
  set col_vael_fallen
  quest mq10 50
  save
  run col_editor_rises

[script col_editor_rises]
script:
  * The Crown is no longer on his head. It did not fall. It is hanging in the air above the Last Page where his head was, turning slowly, and it is empty, and the emptiness inside it has begun to look back.
  fx dark
  * Something rises through the page. Not from below: from BEHIND, from the other side, as ink comes through thin paper. A robe. A height. A face that is a blank circle. It comes up into the Crown the way water comes up into a footprint.
  if met_oblivar
    "Oblivar": Little blank. We spoke in the Margin. I told you he would write a kind world, and that it would cry too, and that I would be so tired.
    "Oblivar": I was mistaken in one particular. He did not get to write it. So I shall not have to read it. I find I am relieved. Is that not strange? The oldest thing alive, and relieved.
  else
    "The Editor": You do not know me. I am the sixth. I read the drafts. All of them. I am the only one who ever did.
    "The Editor": He called it my voice, under the archive floor. It was only reading aloud. One does, after long enough in the dark.
  * He stands on the Last Page with a pen in one hand and a knife in the other. He holds them as a tired man holds his keys.
  set col_editor_here

[npc col_editor]
name = Oblivar
sprite = char.oblivar
face = face.oblivar
script:
  col_editor: I said the First Writing was crude. I was right. I said the Second was a vanity. I was right, and they scraped it out of FEAR, and that I would not sign; and for that they put me under the page with everyone they had ever struck.
  col_editor: Do you know what is down there? Not monsters. People. Being polite. Asking one another whether anyone remembers their name. For two thousand years. And over the top of it, faintly, the Third Writing, going on being written. Births. Weddings. The same mistakes in a new hand.
  col_editor: I have read every line of your world. I have notes. Do you want the notes? There is one. It is the same note as last time and the time before: it hurts. It was written so that it would hurt. They put death in at the first line and called it caution.
  col_editor: There is only one draft with nothing wrong in it. The one before the first word. I am going to restore it. Not in anger. I have no anger left; I used it up about the time of your Scrivener Wars. This is not a punishment. It is the correction.
  choice
    "You refused to erase Asterane. You were bound for refusing. What happened to him?"
      col_editor: He listened to them weep. Is that not what a conscience is for? I listened so long that listening was all that was left, and the only thing I could think of to do for them was to make it stop.
      col_editor: You are right. I know you are right. I was the one who would not lift the knife. I have become the knife. I can read that as well as you can. It changes nothing. I am so tired, little blank.
    "Your notes missed the lamps. You said so yourself."
      col_editor: I said I would look at it again.
      col_editor: I have looked. There is a lamplighter in every draft. In the First there was a giant who carried coals from one mountain to the next. In Asterane a girl hid a crown. In yours a man opened a cupboard.
      col_editor: It is one line in each. It is always in the margin. I had marked it "incidental; cut for length". I do not know why they keep writing it in. I do not know who "they" is. It is not the Scriveners. It is not me.
    "Then correct me first. If you can find where to put the knife."
      col_editor: I cannot. That is the difficulty. You are not on the page. I can strike everything round you and you will be left standing on nothing, holding a lamp, which is a ridiculous image and I resent being made to imagine it.
  col_editor: Enough. I do not strike a line until I have read it at its best. It is the one rule I never broke. Stand up straight. All of you.
  heal
  * Something goes through the company like a deep breath. Cuts close. Ink comes back. It is the fairest thing an enemy has ever done to you, and it is going to make this very much harder.
  col_editor: Now. I am going to take your words away, one at a time, until you have only the one that was never mine to take. Let us see what you write with it.
  battle the_editor noflee
  fx flash
  * The knife goes first. It falls point-down into the Last Page and stands there, quivering, and where it stands a little colour comes back into the vellum, like blood into a cold hand.
  * Then the pen. He looks at it a moment. He holds it out to you, cap first, the way one clerk passes a pen to another across a desk.
  col_editor: You wrote over me. I struck every command you had and you wrote over the strike. That is not in the rules of editing. That is a thing authors do.
  col_editor: Take it. It fits no one who can be read. I can be read; I have been reading myself for two thousand years and I am sick of the text.
  col_editor: I will not tell you what to write. I only ever said what was wrong. I never once knew what was right. Perhaps that was the note I should have given myself.
  * The blank circle of his face turns away, toward the Blank, and stays turned. The Crown comes down out of the air by itself and lies on the page at your feet. It is quite small. It is exactly your size.
  set col_editor_done
  quest mq10 60
  save
  run col_choice

[npc col_vael_after]
name = Vael
sprite = char.vael
face = face.vael
script:
  if !col_editor_done
    col_vael_after: Don't look at me. Look at HIM. I let that in. I thought it was my own voice telling me what I wanted to hear. It was only waiting for someone tired enough.
  else
    col_vael_after: It fits you. It would. I made the one thing in the world it could fit and then spent twelve years trying to put it on myself.
    col_vael_after: Whatever you write: I have no right to ask anything. I'll ask anyway; it is what fathers do. Don't write it for me. Don't write it for her. I did that. Look at the page.

[script col_choice]
script:
  * You pick up the Crown. It is warm. Everything that matters seems to be.
  * It will sit only on someone who cannot be read. In all the Writings there has been one such person. The Plumes are in the pen; the pen is in your hand; the Last Page is under your feet, and it is waiting, with the terrible patience of paper.
  if party mari
    mari: This is where I stood. I am not going to say anything. I said it last night.
  if allies >= 4 and met_oblivar and tom_named and isolde_spared
    * And because you came up this mountain with nearly the whole world behind you; because you have spoken to the thing under the page and it was fair to you; because you gave a nameless man his name and let a struck one keep hers: you can see a third line. It was not there before. You are fairly sure you are the one who put it there.
  else
    * There are two things you could do. You can feel the shape of a third, like a word on the tip of the tongue. You have not gathered enough of the world to hold the other side of the page.
  choice
    "Stet. Break the Crown. Let it stand."
      run col_end_stet
    "Rewrite. Wear it, and write the kind world."
      run col_end_rewrite
    "Palimpsest. One line: 'Let both sides be read.'" if allies >= 4 and met_oblivar and tom_named and isolde_spared
      run col_end_palimpsest
    "(Not yet. Look at them all once more.)"
      * You set the Crown down. It will keep. It has kept two thousand years.
