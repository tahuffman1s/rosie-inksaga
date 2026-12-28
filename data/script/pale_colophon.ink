# Mount Colophon: Quire 10. The two camps, and the Last Page.

# The echoes: data/script/pale_white.ink.
# ------------------------------------------------------------ the camps

[script col_camp1_enter]
script:
  if !col_camp1_reached
    set col_camp1_reached
    * A flat place on the mountain, out of the wind. There are a fire, a tent and a mule. Some of your friends from the army have climbed this far with you.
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

[npc col_mule]
name = Postscript
sprite = char.horse
face = face.folk.horse.0
script:
  * She has decided to stay here.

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
  col_greta: I'll be honest. I voted against coming. I was one of the three. Did you see the lettering on step nine? That's mine.
  if party brakka
    col_greta: Ironvow. Your carving is untidy, and your uncle's proud of you. He said I should only tell you the first part.

[npc col_ithiel]
name = Warden Ithiel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  col_ithiel: No trees grow this high up. So we planted one. It is a small rowan, in a pot, by the tent. We are guarding it.
  col_ithiel: Please do not laugh. It has a name, but we have not agreed on it yet.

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

[script col_camp2_enter]
script:
  if !col_camp2_reached
    set col_camp2_reached
    * The second camp, just under the summit.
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
      col_vesper: Sit down. The water's hot. Tell me your names.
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
      mari: He was here, then. He must have knelt just there.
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

[script col_last_enter]
script:
  if !col_last_seen
    set col_last_seen
    scene face col_vael 8,0
    scene look 8,5
    * The top of Mount Colophon is flat, and it is not rock. It is a huge white page, with faint lines ruled across it. It gives a little under your feet.
    * At the far edge a tall thin man in a grey coat stands with his back to you. He is writing in the air. Past him you can see the world.
    scene erase col_last_page 1,0 4x2 quill
    * That was a wood.
    scene erase col_last_page 11,0 5x2 quill
    * That was a farm, with people in it. He is very careful, and he does not hurry.
    * He is wearing the Crown. It was not made for him, and it keeps slipping.
    if q.mq10 < 40
      quest mq10 40
  if col_vael_fallen
    scene kneel col_vael_after
    if !col_editor_here
      run col_editor_rises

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
  scene hero 8,6
  scene friends 7,7 9,7 8,8
  scene face col_vael 8,6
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
      * He does not take it. His hand comes down, with the pen still in it.
      col_vael: I left that at the cairn. I had forgotten.
      col_vael: She tied it herself that morning. It was crooked, so I tied it again. She was furious. I still remember that. I wrote it on my arm.
      set col_ribbon_shown
  if has asm_page
    col_vael: You have read your page at the monastery. I can see that. Then you know what she asked for.
    col_vael: She wanted "someone to be older than", for her name-day. I told her she could not have that just by asking. It was the last thing I ever taught her, and I was wrong. Here you are.
  col_vael: Please listen to me. I am not going to hurt you. I never wanted to hurt anyone.
  col_vael: I can write a world where she lives. Osric is never taken. Your knight's village is still there. The Sylvar archer's arm is whole. Nobody is erased. Nobody dies. No little girl is ever lost in the white while her father runs to her and is too slow.
  col_vael: And I can write you into it, with a real name. You would have a sister to boss you about. Nobody would leave you on a doorstep. Tell me what is wrong with that. I have looked for nine years, and I cannot find it.
  if party mari
    mari: I can tell you. I held that pen when I was twenty. In your world nothing would ever surprise anyone. Nothing would ever change. I know, because I lived in it. It was called Asterane.
  if party corwin
    corwin: I'd give anything to have that village back. But not like this. There's a cook down there peeling forty pounds of turnip for the whole town. What happens to him?
  if party elowen
    elowen: You would make my arm whole. But it would tell some other life, not mine. I want to keep my own.
  if party nib
    nib: Forty houses, back? ... Nib wants that. Nib wants it so much. But in the kind world nobody would sing about them, because nobody would know they could be lost. Nib does not know if that is better. Nib thinks you do not know either.
  if party isolde
    isolde: It was only a line through a word, you told me. My mother asked me what I was selling.
  choice
    "It wouldn't be her. It'd be someone you wrote, with her name."
      col_vael: ... You would know. You are the only one who would.
    "You'd have to erase everyone who is alive now."
      col_vael: They would not suffer. They would just stop. I have seen it. Their faces go smooth.
      col_vael: Sallow used to say that. Now I am saying it. When did I start to do that?
    "It's perfect. Nobody could ever change. That's what's wrong with it."
      col_vael: Hesper said that too, on the first day. Then I showed her the page where her son does not die. After that she stopped saying it.
  col_vael: It is too late for me to stop. I have erased so many people. If I finish, I can bring everything back, and better. If I stop now, then I am only a man who did something terrible because he was sad.
  col_vael: So I am going to finish. You are going to try to stop me, because Osric raised you, and he would have tried too. I am sorry. I should have knocked on his door.
  battle vael_1 noflee
  scene walk col_vael 8,3
  scene face col_vael 8,6
  * His grey coat is torn at the shoulder. He looks at the tear, surprised. Then he lifts the pen. This time he does not write in the air. He writes on the PAGE.
  scene shake
  col_vael: I was the Archivist. I looked after what other people wrote. Then I learned to write for myself. Let me show you.
  scene erase col_last_page 5,0 6x2 quill
  * The Crown has stopped slipping. There is nothing left behind him.
  battle vael_2 noflee
  fx flash
  * The pen stops. From far below you hear hundreds of voices, saying names. Yours comes last. They have not stopped all this time. He hears it too. He cannot erase those names.
  heal
  * The Crown has slid down over one eye. He pushes it back with his wrist. He is not writing any more. He has only the little pen-knife.
  scene walk col_vael ~0,-1
  col_vael: I cannot stop. Do you understand? If I stop, she is just dead. She is a little girl who died, and I am her father, and there is nothing I can DO. I don't know how to live with that.
  battle vael_3 noflee
  * He stops. The knife is an inch from your coat, right over the place where the page is. He can feel that it is warm.
  col_vael: ... It took.
  col_vael: I thought you were lost. I thought it had failed. I sat in that room for three nights writing her name. ... Was it warm enough? The cupboard?
  scene walk col_vael 6,5
  scene put icon.knife 7,5 0.6
  scene kneel col_vael
  * The knife has left no mark on the Last Page. Vaughn Vael puts his inky hands over his face.
  if col_ribbon_shown
    * After a while he holds out one hand. You put the ribbon in it. His fingers close.
  col_vael: She would be twenty-one now. She would have liked you. She would have told everyone you were hers.
  set col_vael_fallen
  scene kneel col_vael_after
  quest mq10 50
  run col_editor_rises
  save

[script col_editor_rises]
script:
  scene put icon.crown 8,3 0.8
  * The Crown is not on his head any more. It has rolled to the edge of the page. There is something inside it, looking at you.
  scene emerge col_editor 8,2
  scene take icon.crown
  * It has come up through the page, from the other side, like ink through thin paper. It is very tall and wears a robe. Its face is a blank circle. It is wearing the Crown.
  if met_oblivar
    "Oblivar": Little blank. We spoke in the Margin. I told you he would write a kind world, and that it would cry too, and that I would be so tired.
    "Oblivar": I was wrong about one thing. You stopped him before he could write it. So I shall not have to read it.
  else
    "The Editor": You do not know me. I am the sixth god, the one who would not sign. I read every world the others wrote. I am the only one who did.
    "The Editor": He heard my voice under the archive floor. He thought it was his own.
  * He has a pen in one hand and a knife in the other. He looks very tired.
  set col_editor_here

[npc col_editor]
name = Oblivar
sprite = char.oblivar
face = face.oblivar
script:
  if col_editor_done
    col_editor: Take your time. I have.
    end
  scene hero 8,3
  scene friends 7,4 9,4 8,5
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
      col_editor: I have looked. There is somebody like you in every world. In the first, a giant carried hot coals from one mountain to the next. In Asterane, a princess hid a crown. In yours, a man opened a cupboard and found a baby.
      col_editor: The gods did not write that. Neither did I. It is there every time, and I do not know why.
    "Then erase me first. If you can."
      col_editor: I cannot. You are not on the page. If I erase everything else, you will be left standing on nothing, holding a lamp. I do not like to think about that.
  col_editor: Enough. I never strike out a line until I have read it at its best. That is my one rule. Stand up straight, all of you.
  heal
  * Your wounds close. Your strength and your ink come back. He has healed you, so that the fight will be fair.
  col_editor: Now. I am going to take away your commands, one at a time, until you have only one left. That one was never mine to take. Let us see what you write with it.
  battle the_editor noflee
  fx flash
  scene put icon.knife 10,2 0.8
  scene lay col_last_page 10,0 5x2 t
  * He drops the knife first. It stands in the Last Page. Behind it, where there was only white, some trees have come back.
  * Then he looks at the pen for a moment, and holds it out to you.
  col_editor: I struck out every command you had, and you wrote a new one. An editor cannot do that. Only an author can.
  col_editor: Take the Crown too. It fits only someone who cannot be read. I can be read. I have been reading myself for two thousand years, and I am sick of it.
  col_editor: I will not tell you what to write. I only ever said what was wrong. I never knew what was right.
  scene put icon.crown 9,3 0.8
  * The Crown lies on the page at your feet. It is quite small. It is exactly your size.
  set col_editor_done
  scene take icon.crown
  scene take icon.knife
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
    if !col_editor_here
      run col_editor_rises
  else
    col_vael_after: It fits you. Of course it does. I made the only person in the world it could fit, and then I spent twelve years trying to wear it myself.
    col_vael_after: I have no right to ask you for anything. But please: don't write it for me, and don't write it for her. That was my mistake. Look at the whole world first.

[script col_choice]
script:
  scene friends 7,4 9,4 8,5
  set col_crown_up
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
      set col_crown_up 0
      * You put the Crown down. It can wait a little longer.
