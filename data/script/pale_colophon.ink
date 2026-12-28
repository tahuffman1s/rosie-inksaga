# Mount Colophon: Quire 10. Every place in the book, replayed in white; then the Last Page.

# ------------------------------------------------------------ the echoes

[script col_echo_1]
script:
  * The stair opens on a village green. There is a mill, a well and three lamp-posts. All of it is white, like a drawing that nobody has coloured in. You know this place.
  * It is Hollowmere. The mountain is showing you every place you have been, from the beginning.
  * A white figure stands in the mill lane with a lamp in its hand. It is wearing a lamplighter's coat. You know who it looks like. It turns its head and speaks.
  "The white figure": Run, {wren}, and don't
  * It stops there. Then it turns its head and says the same words again.
  if party corwin
    corwin: Don't answer it, lamplighter. That's not him. It's a trick, and a cheap one.
  if party mari
    mari: Vael is erasing your whole journey, from the first place to the last. He began with Hollowmere, because you began there.
  choice
    "(Light the three lamps.)"
      * You cast Kindle three times. They are not real lamps, but they light up yellow. It is the only colour on the mountain. The white figure looks at them and stops talking.
      set col_lit_lamps
    "(Walk past. It isn't him.)"
      * You walk past it. It is very hard to do.
  * Blank masks come out of the white mill road, just as they did that night. This time you can fight them.
  battle white_knight white_knight errata_shade noflee
  * The green is quiet. Behind you the white figure has put down its lamp. It does not speak again.
  xp 3000

[script col_echo_2]
script:
  * A white bridge with a toll-bar across it. A white sergeant holds up his hand. NO WRIT, NO CROSSING. Beyond it is a white inn. Through the window you see a big man asleep on a table, beside a tankard.
  if party corwin
    corwin: That's me. That's what I looked like. ... Thank you for not leaving me there.
  * Right behind the inn there is a stair, and at the top of it stands Greywatch keep, with grey soldiers walking round it. The real places are days apart. Here they are side by side.
  * Something is sitting on the stair, swinging its legs. It wears black and white motley and holds a quill as long as a scythe. It has a grin but no face.
  "The shade of Mister Dele": Stet, stet, stet... no.
  if dele_dead
    * It is not really him. He is dead. You saw it happen. This is only his shape.
  if party nib
    nib: Nib killed you. Nib was THERE. Nib will do it again, as many times as the mountain likes!
  "The shade of Mister Dele": Dele.
  battle errata_shade last_line last_line noflee
  * The shape falls apart into lines, and the lines disappear. A small tin bell from a jester's cap is left on the stair. It is real. It does not ring.
  xp 3200

[script col_echo_3]
script:
  * Trees with white trunks and white leaves. The paths between them move when you are not looking. Somewhere a kettle is boiling.
  * You see a white cottage, full of shelves. On the shelves are empty jars with neat labels. A stout, smiling woman in a shawl stands in the doorway. Her shadow is a hole.
  "The shade of Mother Lacuna": Oh, don't look at me like that, duck. They ASKED me to.
  if party elowen
    elowen: That is not really Lacuna. I am glad. I have nothing left to say to her.
  if jars_smashed
    * The jars are empty because you smashed the real ones. The memories went home. The shade keeps counting the jars and cannot find what it is looking for.
  else
    * The jars are empty here. Far to the south the real ones are still full, and the people who gave up their memories are still smiling. The shade pats the jars as it comes towards you.
  if pal_ally_sylvar
    * An arrow hits the door-post beside it. Then another. They have grey feathers. From far down the mountain comes a Sylvar horn, three notes. The shade steps back, afraid.
    battle errata_shade noflee
  else
    battle errata_shade unwritten_beast noflee
  * The cottage is only lines now. The kettle has stopped.
  xp 3400

[script col_echo_4]
script:
  * A great hall under a mountain. The Wall of Law goes up into the dark, but there is not one word on it. It is all white.
  if party brakka
    brakka: That's the Wall. That's OUR Wall, and all the laws are gone! Don't tell Uncle. No. DO tell Uncle. I want to see his face.
  * Below the Wall lies something huge, drawn in one long line. It is a wyrm from the first world, and it is asleep.
  if pal_ally_dvarrin
    * Four words are cut deep into the white stairs in front of you, in Dvarrin runes, on step after step. WE ARE STILL HERE. WE ARE STILL HERE.
    * The Hammers came up here in the night and carved them. No monster will stand on these stairs now. The wyrm does not wake.
    if party brakka
      brakka: They CARVED the mountain! They carved HIS mountain! HA! Now THAT is what I call a rebuttal!
    xp 3600
  else
    * The wyrm lifts its head. Pages peel off the blank Wall and fold themselves into golems.
    battle page_golem page_golem white_knight noflee
    * The pages lie on the floor. Each one has four faint words on it: WE ARE STILL HERE.
    xp 3600
  * Above the hall you see daylight. You can smell a fire, and hear somebody swearing at a mule.

[script col_camp1_enter]
script:
  if !col_camp1_reached
    set col_camp1_reached
    * A flat place on the mountain, out of the wind. There are a fire, a tent and a mule. Some of your friends from the army have climbed this far with you.
    * Somebody has stuck a board in the snow. It says: THE DEDICATION. Under it is written: (this page usually says who the book is for).
    if q.mq10 < 20
      quest mq10 20

[npc col_bede]
name = Brother Bede
sprite = char.monk
face = face.folk.monk.1
script:
  col_bede: Sit down. Can you hear them? Down the mountain they are reading your names aloud, one after another. There are four hundred scribes if Qasreth came, and forty monks if it did not. They do not stop. It keeps you from being erased.
  choice
    "Rest here."
      col_bede: Say your names, slowly. Yours last, lamplighter. I know you have no True Name. Say the one Osric gave you.
      heal
      save
    "Change who walks with me."
      party
    "What is this mountain?"
      col_bede: A colophon is the note at the end of a book that says who made it, and where. The gods signed their names here when they finished the third world.
      col_bede: So this is the one place where the world can be erased. Vael is at the top with the pen. He is starting from the end. The white places you are climbing through are the ones he has finished.
    "We'll go on."

[npc col_tam]
name = Tam Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  col_tam: Uncle Wilmot said I'm to charge you only what it cost him. So that's what I'll do. I did argue.
  col_tam: The mule's called Postscript. She won't go any higher than this. She's a clever mule.
  choice
    "Show me."
      shop col_sutler
    "Why did you come up?"
      col_tam: Somebody had to bring the tea. And I'm nineteen, and I didn't want to be the one who stayed at home.
    "Nothing."

[npc col_greta]
name = Hammer Greta Coalbrow
sprite = char.dvarrin_guard
face = face.folk.dvarrin_guard.7
script:
  col_greta: We've cut words into four hundred and twelve steps between here and the foot. I'd have done them all, but above this camp the stone isn't solid. The chisel goes in and there's nothing behind it.
  col_greta: I'll be honest. I voted against coming. I was one of the three. I was wrong. Those stairs are the best work I've ever done.
  if party brakka
    col_greta: Ironvow. Your carving is untidy, and your uncle's proud of you. He said I should only tell you the first part.

[npc col_ithiel]
name = Warden Ithiel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  col_ithiel: No trees grow this high up. So we planted one. It is a small rowan, in a pot, by the tent. We are guarding it.
  col_ithiel: Please do not laugh. Every forest was small once.

[npc col_stonewife]
name = Mother Garrow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  col_stonewife: I'm nobody special. I'm from Lastlight. I couldn't sit at home, so I followed the army with a kettle.
  col_stonewife: I had four sons, I think. There are four hooks by my door, and four bowls. I can't remember their faces. But I still know how much porridge to make.
  if q.col_cairn >= 10 and !col_tokens_laid
    col_stonewife: They say the cairn's at the top camp. If you've things to lay there, lay them carefully. And look at what's there already. People have been leaving things on this mountain for a long time.

[npc col_runner]
name = Orrin Six-Dogs
sprite = char.farmer
face = face.folk.farmer.2
script:
  col_runner: My six dogs can pull a sledge this far, but no further. They don't mind the snow. They don't like the quiet.
  choice
    "Take me down to Lastlight."
      time 180
      warp lst_town A
    "Stay ready."
      col_runner: I'll be here. I've got a blanket.

[script col_echo_5]
script:
  * A maze of bookshelves, like the lower floors of a library. Every book is white. You take one down and open it. All the pages are blank.
  if party saffi
    saffi: The Blank Stacks. Look, he's even kept the books in the right order. Of course he has. He was the Royal Archivist. He isn't just burning them. He's filing them away.
  * At the end of the shelves there is a white fire. It gives no heat. A thin man with gloved hands stands beside it and watches the books burn.
  "The shade of Brother Sallow": There, now. Doesn't that feel lighter?
  if pal_ally_qasreth
    * A line of red Qasrethi writing appears across the shade's forehead: COUNTER-SIGNED. VOID. Down the mountain, four hundred scribes have crossed out his orders.
    battle errata_shade proof_reader noflee
  else
    battle errata_shade proof_reader proof_reader noflee
  if library_saved
    * The white fire goes out. You put the book back on its shelf. The real book is safe in the real Library, because you were fast enough.
  else
    * The white fire goes out. You put the book back on its shelf. The real one burned a year ago.
    if party saffi
      saffi: I know every book we lost. When this is over I'm going to write down all the titles from memory. It'll take the rest of my life. Good. I want to do it.
  xp 3800

[script col_echo_6]
script:
  * The floor moves. You are on the deck of a white ship, on a white sea. The waves stand still. The flag on the mast is blank.
  if party nib
    nib: The Marginal Gains! All in white! Nib wonders if there is a white Nib in the apple barrel, stealing white apples.
  * The mast is burning with the same cold fire. High up in the rigging sits a shape in motley, laughing without a sound. It points at an empty place on the sea. Forty houses used to stand there.
  if pal_ally_flag
    * Far below, somebody fires a whaling-gun, just for fun. The bang comes all the way up the mountain. The shape in the rigging jumps and loses its footing.
    battle errata_shade last_line noflee
  else
    battle errata_shade last_line last_line noflee
  * The deck is a floor again. On the white sea, where the shade was pointing, there is a small spot of green. It is a lily-pad with a little roof on it.
  if party nib
    nib: One house! One has come back, because Nib was looking. Thirty-nine to go. Nib can look VERY hard.
  xp 4000

[script col_echo_7]
script:
  * A white lake with lily-roads across it. The moon above has its eye closed. You are in the cloister of the Moon Abbey, but the water shows no reflections.
  * This is where you learned that the gods erased Asterane. At the end, a monster made of your regrets stood up and fought you.
  * Now it stands up again. It has new regrets to use.
  "The Unfinished": You had a year. Look what you did with it. Look who is not here.
  if hesper_erased
    * It has Hesper's hands. It has the toll-sergeant's bent back, and the gate-captain's frosty eyebrows. It is made of all the people you did not save in time.
  if party mari
    mari: It is only a list of things that went wrong. I have a longer list than that, and I am still walking.
  if party isolde
    isolde: Nine hundred people. I know what I did. It can't tell me anything new.
  battle unwritten_beast blank_seraph noflee
  * It does not fall down. Its missing pieces fill in, and for a moment it is a whole knight. It salutes you. Then it is gone.
  * You hear a dry voice that you know: "It was a blank sheet, and it was warm."
  xp 4200

[script col_echo_8]
script:
  * A vault with a reading-desk, and five empty stands where the five Plumes used to be. A white woman is holding out her hands, as if she is giving something away.
  "The white figure": I am so sorry. I am not sorry enough.
  * It is Hesper. Then the vault turns into a street, and the street into a bridge. This is Highcalder, on the night the King's candle went out. Someone is standing in the middle of the bridge with a long sword.
  if isolde_spared
    * It wears dark armour, and its crest is crossed out. It is not Isolde. It is only the shape of who she used to be, and it still holds the sword that cuts names.
    if party isolde
      isolde: That's mine. Stand back. I made it. I'll end it.
      isolde: You. Strikethrough. I have a name. It's Kerr. I'm taking it back.
      * The shade does not answer.
    if party corwin
      corwin: She wore that armour for nine years, and I never saw who was under it. There's nobody in this one. She's down here, with the living.
    battle errata_shade white_knight noflee
    * The crossed-out crest lies on the bridge. Someone has drawn a mark beside it. It is the mark an editor uses to say: put this back.
  else
    * It is Dame Isolde. She is no shade. She did not die in the river. She has walked here alone.
    "Dame Isolde": Vael said you'd come this way. I asked him to let me guard the bridge.
    if party corwin
      corwin: Isolde. You went into the water.
      "Dame Isolde": I came out. No one saw me. Draw, Corwin. I'm tired, and I want it to be you.
      corwin: I spoke at your funeral once. I won't do it again. Yield.
      "Dame Isolde": There's nobody here to yield. I erased her. Draw.
    else
      "Dame Isolde": I had hoped Hale would be with you. It doesn't matter. Draw.
    battle isolde_2 white_knight white_knight noflee
    * She goes down on one knee. The sword lies on the bridge between you. She does not reach for it.
    "Dame Isolde": Don't say it. It's too late for me. Go up. He's waiting. He's kinder than I was. That's why he's worse.
    * She gets up slowly and walks away, down the mountain, the way you came. She does not look back. You do not see her again.
    if party corwin
      corwin: Kerr. Isolde Kerr. Knight-Captain. ... I said it out loud. I hope she heard.
  * Beyond the bridge there are a fire and some tents. Above them is the top of the mountain.
  xp 4500

[script col_camp2_enter]
script:
  if !col_camp2_reached
    set col_camp2_reached
    * The second camp, just under the summit. The board in the snow says: THE ERRATA SLIP. Under it is written: (the little paper where a book says what it got wrong).
    * There is a cairn, a pile of stones, at the edge of the cliff. People have been leaving things on it for a very long time.
    if q.mq10 < 30
      quest mq10 30

[npc col_vesper]
name = Sister Vesper
sprite = char.monk
face = face.folk.monk.5
script:
  col_vesper: I said I'd come as high as an old woman could be carried. Four Dvarrin brought me up in a chair. They sang the whole way. I now know eleven verses about a goat.
  choice
    "Rest here."
      col_vesper: Sit down, child. The water's hot. Tell me your names.
      heal
      save
    "Change who walks with me."
      party
    "What will he say to me?"
      col_vesper: The truth, mostly. He is not a liar. He will tell you the world hurts, and it does. He will tell you he can end that, and he can.
      col_vesper: He will not tell you what it costs. He has forgotten that himself. You will have to tell HIM. I think you are the only one who can.
    "We'll go on."

[npc col_tam2]
name = Tam Ash
sprite = char.merchant
face = face.folk.merchant.3
script:
  col_tam2: Postscript wouldn't come any further, so I carried it all up myself. Two trips! I hope somebody writes that down.
  choice
    "Show me."
      shop col_sutler
    "Nothing."

[npc col_jory]
name = Jory Half-a-Crown
sprite = char.pirate
face = face.folk.pirate.1
script:
  col_jory: We carried a longboat up to the top camp. The Admiral says if the world goes white, we'll want something to row in. I said, row in WHAT?
  col_jory: If you see Nix up there, tell him the Blotted Flag has paid its debt in full. We want a receipt.

[npc col_layla]
name = Scribe-Sergeant Layla
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.5
script:
  col_layla: We have read the list of your names nine hundred times. My scribes have blisters. One has lost his voice. The Calligarch told us to read "until they come down". So we will.
  if party saffi
    col_layla: Highness. Your name is on the list as "Safiya al-Zahir, scholar". Not "princess". We asked your aunt which to write. She said: "Whichever she'd choose."
    saffi: ... Scholar. Leave it as it is.

[npc col_runner2]
name = A Lastlight Picket
sprite = char.guard
face = face.folk.guard.0
script:
  col_runner2: Captain Brask sends her compliments. We've held the camp. She says to tell you she's still counting.
  choice
    "Take me down to Lastlight."
      * It is a long walk down.
      time 240
      warp lst_town A
    "Hold here."

[script col_cairn]
script:
  if col_tokens_laid
    * The cairn. Berta's spoon, the end of a wick, a notched stake and a blank tag are pushed in between the stones, safe from the wind.
    end
  * A pile of stones, as high as your waist. Things are pushed in between the stones: a child's shoe, a wedding spoon, a Sylvar bead, an old Dvarrin tag. There is a comb from Asterane, two thousand years old.
  * People have been climbing up here to leave something behind since the world was new.
  if q.col_cairn == 10 and has col_token_spoon and has col_token_wick and has col_token_stake and has col_token_tag
    * You put them in, one at a time: Berta's spoon, Henna's wick, Ines's stake and the serjeant's blank tag.
    take col_token_spoon
    take col_token_wick
    take col_token_stake
    take col_token_tag
    set col_tokens_laid
    * When you push in the tag, a stone moves. There is something behind it.
    * It is a hair-ribbon. It was blue once. It is tied round a pebble in a scholar's knot. You have seen that knot before, on the blanket you were left in. The ribbon has been here for twelve winters.
    * Vael left it. He climbed up here after Liesel died, before the Crown and before the Redactors. He left her ribbon on the cairn, just as other people do. Then he went on.
    if party mari
      mari: He was only a sad father that day. I wish I had met him then. I think I could have talked to him.
    choice
      "(Take the ribbon. He should see it again.)"
        give col_ribbon
        * You put it in your coat, in the pocket across from the page.
      "(Leave it. He left it here for her.)"
        * You put the stone back gently, the way you found it.
    give seed_might
    give seed_wit
    give seed_life
    xp 6000
    quest col_cairn 100
  elif q.col_cairn == 10
    * You do not have everything yet. You need Berta's spoon, Henna's wick-end, Ines's stake and the old serjeant's tag. Then you can lay them all together.
  else
    * You have nothing to leave here. You stand by the cairn for a minute.

[script col_echo_9]
script:
  * A white sky and white ground. You see towers, and a well that flows upward, and a street with lamps along it. Every lamp has been trimmed.
  * This is the Verso, the other side of the page, where the erased live. Vael has got this far. There is not much of the world left to erase.
  * A white figure in a lamplighter's coat walks along the street. It stops at each lamp and lights it. It does not speak.
  if party mari
    mari: That is my city. That is the tower I watched from. He has drawn it very well. It makes me miss it.
  "A voice under everything": I read every world the gods wrote. I am the only one who did. Do you know what I found in every one of them, little blank?
  choice
    "The crying. You told me."
      "A voice under everything": I did. And you listened. Nobody ever listens to the editor.
    "In each one, somebody kept the lamps lit."
      "A voice under everything": ... That is not in my notes.
      "A voice under everything": But it is there. I see it now. I thought it was not important. I shall look at it again.
    "Get out of my head."
      "A voice under everything": I am not in your head. I cannot read you at all. I find that restful.
  "A voice under everything": Vael is nearly finished. You will beat him, I think. Then the Crown will be empty, and I shall come up and take it. I am telling you now, so that it will be fair.
  * The towers fold up and become creatures with too many wings.
  battle blank_seraph blank_seraph noflee
  * The white lamplighter has reached the end of the street. It looks back once at its lit lamps. Then the street is gone, and there is only the stair.
  xp 5000

[script col_echo_10]
script:
  * Snow, a wooden wall and a ring of logs. A white fire is burning. This was last night.
  * Your friends are all there, drawn in white, sitting in their usual places.
  if corwin_joined
    * The white knight looks up from his strap and says a name. You cannot hear it. You know it is yours.
  if elowen_joined
    * The white archer has her sleeve rolled up to the shoulder. You can still read the writing on her arm.
  if nib_joined
    * The small white shape by the fire is counting on its fingers: thirty-one, thirty-two.
  if mari_joined
    * The faintest one is holding a piece of bread up to the fire. You can see the light through her hand.
  * One log is empty. It is yours. The mountain has drawn every place and every person you have met, but it could not draw you.
  * Vael cannot read you and he cannot write you. You are the one thing in the world he cannot erase.
  if party corwin
    corwin: So that's it. He's got the whole world on his page except for one empty seat. ... He's going to hate that. Good.
  if party saffi
    saffi: He's written down the entire world, and you're the only thing missing. He must be so annoyed. I would be.
  if party brakka
    brakka: Sit on it. Go on. It's YOUR log. Show him you're here!
  * You sit down on the log. You remember last night: the smell of birch, the ham, the silly song. Then you get up. There is a stair behind the fire. It goes to the top.
  heal
  xp 5000

# ------------------------------------------------------------ the Last Page

[script col_last_enter]
script:
  if !col_last_seen
    set col_last_seen
    fx blank
    * The top of Mount Colophon is flat, and it is not rock. It is a huge white page, with faint lines ruled across it. It gives a little under your feet.
    * At the far edge the world stops. Beyond it is the Blank. There is nothing there at all, only white.
    * A tall thin man in a grey coat stands with his back to you. He is writing in the air. With every line he writes, a piece of the world goes white: a hill, a road, a roof. He is very careful.
    * He is wearing the Crown. It was not made for him, and it keeps slipping.
    if q.mq10 < 40
      quest mq10 40

[script col_rub_colophon]
script:
  * You rub the page near its edge with the flat of your hand. Slowly, some old words come up.
  "The Last Page": SIX GODS BEGAN THIS WORLD, AND FIVE FINISHED IT. THE SIXTH WOULD NOT SIGN. HE SAID IT WAS NOT READY. HE WAS RIGHT. WE MADE IT ANYWAY.
  if !col_rubbed_col
    set col_rubbed_col
    xp 2000

[script col_rub_halftitle]
script:
  * A smooth slab where the stair turns. You rub it, and a line of writing comes up.
  "The slab": AUMEREN. THE THIRD WORLD. And, in smaller letters: we hope this one is kinder.
  if !col_rubbed_half
    set col_rubbed_half
    xp 1000

[script col_rub_footnote]
script:
  * Low on the wall is a line of very small writing. You find it with your fingertip.
  "The wall": We did not plan for grief. It came into the world with love. We could not take out one without the other. We tried that once, in Asterane.
  if !col_rubbed_foot
    set col_rubbed_foot
    xp 1000

[script col_rub_errata]
script:
  * A pale square on the cave wall, where a piece of paper used to be. You rub it, and crooked print comes up.
  "The slip": ERRATA. For "the Fading" read "the Lord Redactor". For "fate" read "habit". For "the Unwritten" read
  * It stops there. Whoever wrote it did not know what to put.
  if !col_rubbed_err
    set col_rubbed_err
    xp 1000

[npc col_vael]
name = Vael
sprite = char.vael
face = face.vael
script:
  * He finishes his line, caps the pen and turns round. He is younger than you expected. He looks as if he has not slept for years.
  col_vael: You. The gap. I know you now. I *made* you. I wanted my daughter back so badly that I tried to write her. And I got... an empty space, the shape of a person.
  col_vael: I left you where it was warm. It was the last kind thing I did.
  choice
    "It was enough. Come down."
      col_vael: Enough. ... It is a long time since anyone said that to me.
    "You were a terrible father for about a week. Osric did the rest."
      col_vael: Osric. Osric Vane? The lamp-house at the end of... of course. Of course it was his door. He wrote to me once to say he had found something. I never opened the letter. I thought it was about a book.
    "Then you know I can't be erased. Put it down."
      col_vael: I know. I have tried for nine years to erase you, and I did not even know who you were.
    "(Hold out the ribbon.)" if has col_ribbon
      * You hold out the ribbon. It was blue once. It is tied round a pebble in a scholar's knot.
      * He looks at it for a long time. His hand comes down, with the pen still in it.
      col_vael: I left that at the cairn. I had forgotten.
      col_vael: She tied it herself that morning. It was crooked, so I tied it again. She was furious. I still remember that. I wrote it on my arm.
      set col_ribbon_shown
  if has asm_page
    col_vael: You have read your page at the monastery. I can see that. Then you know what she asked for.
    col_vael: She wanted "someone to be older than", for her name-day. I told her she could not have that just by asking. It was the last thing I ever taught her, and I was wrong. Here you are.
  col_vael: Please listen to me. I am not going to hurt you. I never wanted to hurt anyone.
  col_vael: I can write a world where she lives. Osric is never taken. Your knight's village is still there. The Sylvar girl's arm is whole. Nobody is erased. Nobody dies. No little girl is ever lost in the white while her father runs to her and is too slow.
  col_vael: And I can write you into it, with a real name. You would have a sister to boss you about. Nobody would leave you on a doorstep. Tell me what is wrong with that. I have looked for nine years, and I cannot find it.
  if party mari
    mari: I can tell you. I held that pen when I was fourteen. In your world nothing would ever surprise anyone. Nothing would ever change. I know, because I lived in it. It was called Asterane.
  if party corwin
    corwin: I'd give anything to have that village back. But not like this. You'd wipe out every person alive today to do it. I won't pay for my mistake with their lives.
  if party elowen
    elowen: You would make my arm whole. But it would tell some other life, not mine. I want to keep my own.
  if party nib
    nib: Forty houses, back? ... Nib wants that. Nib wants it so much. But in the kind world nobody would sing about them, because nobody would know they could be lost. Nib does not know if that is better. Nib thinks you do not know either.
  if party isolde
    isolde: You told me it was only a line through a word. But my mother forgot me. You never count the people who are left. You only count your daughter.
  choice
    "It wouldn't be her. It'd be someone you wrote, with her name."
      col_vael: ... You would know. You are the only one who would.
    "You'd have to erase everyone who is alive now."
      col_vael: They would not suffer. They would just stop. I have seen it. Their faces go smooth.
      col_vael: Sallow used to say that. Now I am saying it. When did I start to do that?
    "It's perfect. Nobody could ever change. That's what's wrong with it."
      col_vael: Hesper said that too, on the first day. Then I showed her the page where her son does not die. After that she stopped saying it.
  col_vael: It is too late for me to stop, child. I have erased so many people. If I finish, I can bring everything back, and better. If I stop now, then I am only a man who did something terrible because he was sad.
  col_vael: So I am going to finish. You are going to try to stop me, because Osric raised you, and he would have tried too. I am sorry. I should have knocked on his door.
  battle vael_1 noflee
  * His grey coat is torn at the shoulder. He looks at the tear, surprised. Then he lifts the pen. This time he does not write in the air. He writes on the PAGE.
  fx page
  col_vael: I was the Archivist. I looked after what other people wrote. Then I learned to write for myself. Let me show you.
  * The ground moves under your feet as he writes. The Crown has stopped slipping. The world behind him is going white, faster and faster.
  battle vael_2 noflee
  fx flash
  * The pen stops. From far below you hear hundreds of voices, saying names. Yours comes last. They have not stopped all this time. He hears it too. He cannot erase those names.
  heal
  * The Crown has slid down over one eye. He pushes it back with his wrist. He is not writing any more. He comes at you with only the little pen-knife.
  col_vael: I cannot stop. Do you understand? If I stop, she is just dead. She is a little girl who died, and I am her father, and there is nothing I can DO. I don't know how to live with that.
  battle vael_3 noflee
  * He stops. The knife is an inch from your coat, right over the place where the page is. He can feel that it is warm.
  col_vael: ... It took.
  col_vael: I thought you were lost. I thought it had failed. I sat in that room for three nights writing her name. I got one thing right in my whole life. And I left it on a doorstep and went away to end the world.
  * The knife falls on the Last Page and leaves no mark. Vaughn Vael sits down beside it and puts his inky hands over his face.
  if col_ribbon_shown
    * After a while he holds out one hand. You put the ribbon in it. His fingers close.
  col_vael: She would be twenty-one now. She would have liked you. She would have told everyone you were hers.
  set col_vael_fallen
  quest mq10 50
  save
  run col_editor_rises

[script col_editor_rises]
script:
  * The Crown is not on his head any more. It hangs in the air above the Last Page, turning slowly. There is something inside it, looking at you.
  fx dark
  * Something comes up through the page, from the other side, like ink through thin paper. It is very tall and wears a robe. Its face is a blank circle. It rises into the Crown.
  if met_oblivar
    "Oblivar": Little blank. We spoke in the Margin. I told you he would write a kind world, and that it would cry too, and that I would be so tired.
    "Oblivar": I was wrong about one thing. You stopped him before he could write it. So I shall not have to read it. I am glad of that.
  else
    "The Editor": You do not know me. I am the sixth god, the one who would not sign. I read every world the others wrote. I am the only one who did.
    "The Editor": He heard my voice under the archive floor. He thought it was his own.
  * He stands on the Last Page with a pen in one hand and a knife in the other. He looks very tired.
  set col_editor_here

[npc col_editor]
name = Oblivar
sprite = char.oblivar
face = face.oblivar
script:
  col_editor: The first world was crude, and I said so. The second was vain, and I said that too. The others wanted to erase it because they were AFRAID. I would not sign. So they shut me under the page, with everyone they had erased.
  col_editor: Do you know what is down there? People. They ask each other if anyone remembers their names. They have asked for two thousand years. And above us I could hear your world, with its births and its weddings, making the same mistakes again.
  col_editor: I have read every line of your world, and I have one note. It is the same note I gave the last two times: it hurts. The gods put death in at the very first line.
  col_editor: Only one page has nothing wrong with it: an empty one. So I am going to erase everything. I am not angry with you. This is not a punishment. I only want it to stop hurting.
  choice
    "You refused to erase Asterane. They locked you up for it. What happened to you?"
      col_editor: I listened to them weep. Somebody had to. I listened for so long that I could think of only one way to help them. I could make it stop.
      col_editor: You are right. I was the one who would not use the knife, and now I am using it. I know that. It changes nothing. I am so tired, little blank.
    "Your notes missed the lamps. You said so yourself."
      col_editor: I said I would look at it again.
      col_editor: I have looked. There is somebody like you in every world. In the first, a giant carried hot coals from one mountain to the next. In Asterane, a girl hid a crown. In yours, a man opened a cupboard and found a baby.
      col_editor: The gods did not write that. Neither did I. It is there every time, and I do not know why.
    "Then erase me first. If you can."
      col_editor: I cannot. You are not on the page. If I erase everything else, you will be left standing on nothing, holding a lamp. I do not like to think about that.
  col_editor: Enough. I never strike out a line until I have read it at its best. That is my one rule. Stand up straight, all of you.
  heal
  * Your wounds close. Your strength and your ink come back. He has healed you, so that the fight will be fair.
  col_editor: Now. I am going to take away your commands, one at a time, until you have only one left. That one was never mine to take. Let us see what you write with it.
  battle the_editor noflee
  fx flash
  * He drops the knife first. It falls point-down and stands in the Last Page. Round it, a little colour comes back.
  * Then he looks at the pen for a moment, and holds it out to you.
  col_editor: I struck out every command you had, and you wrote a new one. An editor cannot do that. Only an author can.
  col_editor: Take the Crown too. It fits only someone who cannot be read. I can be read. I have been reading myself for two thousand years, and I am sick of it.
  col_editor: I will not tell you what to write. I only ever said what was wrong. I never knew what was right.
  * He turns away to face the Blank. The Crown comes down out of the air and lies on the page at your feet. It is quite small. It is exactly your size.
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
    col_vael_after: Don't look at me. Look at HIM. I let him in. I heard his voice, and I thought it was my own.
  else
    col_vael_after: It fits you. Of course it does. I made the only person in the world it could fit, and then I spent twelve years trying to wear it myself.
    col_vael_after: I have no right to ask you for anything. But please: don't write it for me, and don't write it for her. That was my mistake. Look at the whole world first.

[script col_choice]
script:
  * You pick up the Crown. It is warm.
  * Only someone who cannot be read can wear it, and that is you. The five Plumes are in the pen. The pen is in your hand. The Last Page is under your feet. You can write anything.
  if party mari
    mari: I stood here once, with this same choice. I am not going to say anything. I said it last night.
  if allies >= 4 and met_oblivar and tom_named and isolde_spared
    * You came up this mountain with nearly the whole world behind you. You listened to Oblivar, and he was fair to you. You gave a nameless man his name, and you let Isolde keep hers. Because of all that, you can see a third thing to write. Nobody has ever thought of it before.
  else
    * There are two things you could do. You can feel that there is a third, but you cannot find the words. You would need more friends behind you, and more of the lost brought back.
  choice
    "Stet. Break the Crown. Let the world stand."
      run col_end_stet
    "Rewrite. Wear it, and write the kind world."
      run col_end_rewrite
    "Palimpsest. One line: 'Let both sides be read.'" if allies >= 4 and met_oblivar and tom_named and isolde_spared
      run col_end_palimpsest
    "(Not yet. Look at them all once more.)"
      * You put the Crown down. It can wait a little longer.
