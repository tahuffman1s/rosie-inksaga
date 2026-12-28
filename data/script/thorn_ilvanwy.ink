# Ilvanwy, the Bough-City: its people, shops and troubles. Writer: thorn.

[shop ilv_bows]
name = Hazel's Bows
items = bow_3 bow_4 knife_3 knife_4 sword_4 maul_4 light_3 light_4 heavy_4 spark_stone

[shop ilv_simples]
name = The Simple-House
items = tincture salve draught antidote eyewash lozenge smelling_salts ink_vial ink_flask panacea camp_kit staff_4 robe_4 leaf_ward

[item thw_ashbough_ring]
name = Ashbough Thumb-Ring
kind = charm
atk = 4
spd = 4
price = 0
desc = An archer's ring of heart-oak, carved by Caer Ashbough for a daughter who has outgrown three. Attack +4, Speed +4.

[item thw_jar_verse]
name = Jar: "The night she forgot the words"
kind = key
price = 0
desc = A glowing jar. The label: "Wenna, chorister. The night she forgot the words. ASKED FOR. Such a little thing to mind so much."

[item thw_jar_patrol]
name = Jar: "Where he left them"
kind = key
price = 0
desc = A glowing jar. The label: "Tamsel, warden. Where he left them. ASKED FOR. Twice."

[item thw_patrol_tokens]
name = Three Leaf-Brooches
kind = key
price = 0
desc = Thornwarden brooches, pinned together through a scrap of briar. The autumn watch.

[quest ilv_verse]
name = Nine for the Name
kind = side
region = The Thornwald
level = 14
stage 10 = "The Nine Oaks" has lost its ninth verse, everywhere, at once. Each chorister of Ilvanwy keeps one verse, and the ninth was Wenna's. She went to the healer in the Glade at midsummer. What she left there will be in a jar.
stage 20 = You have the jar: "The night she forgot the words". Wenna is in the Choir-House. So is Ysane, the choir-mistress, who has her own idea of who should open it.

[quest thw_patrol]
name = The Autumn Watch
kind = side
region = The Thornwald
level = 15
stage 10 = Four wardens of the autumn watch went out; only Tamsel came back, and he cannot say where he left the others. He went to the healer twice. Captain Faelar asks you to find what Tamsel gave her.
stage 20 = Tamsel's memory is back where it belongs: the autumn watch was taken by a Briar Mother in the thorn-nook at the north-east corner of the Weeping Glade. Go and see what is left.
stage 30 = The Briar Mother is dead, and the autumn watch are waking. Bring their brooches to Captain Faelar at the Warden Post.

[quest ilv_arm]
name = Read Me My Arm
kind = side
region = The Thornwald
level = 12
stage 10 = Old Orrin can no longer read his own arm, but he remembers that he carved the three chief days of his life into the city itself, where the Reeve could not see. Rub for them: at the south end of the warden bough, behind the roof of the Bough-Hall, and at the edge of the moth garden.
stage 20 = You have found all three of Orrin's carvings. Go and read him his life, in his bower on the north-east bough.

[quest ilv_ink]
name = Fair Copy
kind = side
region = The Thornwald
level = 12
stage 10 = Linnet the scribe is copying her neighbours' arms onto bark-paper before they fade, against the Reeve's law. She needs three ink vials. Bring them to her bower, or tell Corriel, the Clerk of Leaves, in the Bough-Hall.

# ----------------------------------------------------------------------
# The Bough-Hall
# ----------------------------------------------------------------------

[npc ilv_aelin]
name = Reeve Aelin
sprite = char.aelin
face = face.aelin
script:
  if q.mq02 < 40
    ilv_aelin: Be welcome under the nine oaks. You must forgive me; I am collecting myself. Come up the carpet when you are ready.
    end
  if plume_leaf and jars_smashed
    if !ilv_aelin_thanked
      set ilv_aelin_thanked
      * The Reeve is sitting very upright. Her sleeves are rolled. From wrist to elbow the skin is still bare; but she is looking at you, and she knows you before you reach the chair.
      ilv_aelin: {wren}. Lamplighter. I greeted you three times, the day you came. Corriel has told me. I made him tell me; he did not want to.
      ilv_aelin: What is gone from my arm is gone. The King under the Root was plain about that, I gather; he was always plain. But the Glade wept, and I wept with it, and something came loose that had been stuck. I can hold a morning now. I can hold your face.
      ilv_aelin: Listen. When you call, the Thornwald will come. Bows, and the oaks that walk. I say this now, in front of my clerk, so that it is written down by someone whose hand I trust more than my own.
      ilv_corriel: It is written, Reeve.
      ilv_aelin: Good. Then be welcome under the nine oaks, child of the short road. Once. And meant.
      give sovereign_remedy 2
      rep wardens 10
    else
      ilv_aelin: {wren}. You see? I have it still. I say it over each morning like a child with her letters: {wren}, who has no script; Elowen, who is getting hers back a line at a time. Go carefully.
  elif plume_leaf
    if !ilv_aelin_thanked
      set ilv_aelin_thanked
      ilv_aelin: Be welcome under the nine oaks, child of the short road. It is long since a lamplighter...
      ilv_corriel: Reeve. This is {wren}, who went down to the Root. The Plume is in safe hands.
      ilv_aelin: Is it? Then I am glad, whoever arranged it. You have a restful face. Have we met?
      choice
        "Once or twice. It was a pleasure each time."
          ilv_aelin: Then I look forward to the next. Corriel, give this child something for the road.
        "Three times, Reeve. This makes four."
          ilv_aelin: Four! And I enjoyed them all, I am sure. Corriel, give this child something for the road. For patience.
      give sovereign_remedy 2
      rep wardens 5
    else
      ilv_aelin: Be welcome under the nine oaks, child of the short road. It is long since a lamplighter climbed to us.
      * The clerk, behind her chair, meets your eye and very slightly shakes his head.
  else
    ilv_aelin: Be welcome under the nine oaks, child of the short road. It is long since a lamplighter climbed to us.
    choice
      "Thank you, Reeve."
        ilv_aelin: What pretty manners. Corriel, has this one been given anything to eat?
      "Reeve, what do you remember of the Hollow King?"
        ilv_aelin: Aur? He is very rude and very old and he once called me "sapling" in front of my whole Reeving. I was four hundred. I remember *that*. Isn't it strange what stays?

[npc ilv_corriel]
name = Corriel, Clerk of Leaves
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.ilv_ink == 10
    ilv_corriel: You have the look of someone deciding whether to tell me something.
    choice
      "Linnet the scribe is copying arms onto bark-paper. She says it's against the law."
        * Corriel is silent. He looks at the Reeve, who is reading her bare forearm with great attention, and back at you.
        ilv_corriel: It is against the law. "A life is written once. Who copies a life may forge one." The Reeve made that law herself, six hundred years ago, after the business of the false heir. It is a good law.
        ilv_corriel: The Reeve does not remember making it. I am the only one left who does. Which means that the law of Ilvanwy presently lives in the head of one tired clerk.
        ilv_corriel: Tell Linnet this. She is to stop hiding. She is to come here tomorrow with her best pen. And she is to begin with the Reeve's arm, what is left of it, before there is less. I shall hold the lamp myself.
        ilv_corriel: Take her these from the Hall's own store. And thank you. I had been hoping someone would force my hand.
        set ilv_ink_official
        give ink_vial 3
        rep wardens 5
      "Nothing. A fine hall you keep."
        ilv_corriel: It keeps itself. I only write down what it has forgotten.
    end
  if q.mq02 < 40
    ilv_corriel: The Reeve will hear you. Walk up the carpet. Speak clearly, and do not be alarmed if a thing is said more than once.
  elif plume_leaf and jars_smashed
    ilv_corriel: She knew my name this morning without the prompt. I had to go and stand behind a pillar. Forty years her clerk and I have never once been unprofessional in this hall. I was, behind the pillar.
  elif plume_leaf
    ilv_corriel: She is no worse. I have decided to count that as a victory. I am a clerk; I am allowed to decide how things are counted.
  else
    ilv_corriel: I write down everything she says, now, and read it back to her in the evenings. She says, "What a sensible woman. Who was she?" I tell her. She is always pleased.

[npc ilv_hall_warden]
name = Hall-Warden Brask
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.2
script:
  ilv_hall_warden: I stand at the Reeve's left hand. I have stood here ninety years. It is written on my arm, here: "took the Hall-watch". Below that it becomes difficult to read, and I do not care to try in company.
  if party corwin
    corwin: You keep your eyes front and your back straight and you let the rest go hang. I know the drill.
    ilv_hall_warden: Then you know also that it is not for the Reeve's sake one stands straight. It is so that one has something to do.

[npc ilv_petitioner]
name = Petitioner Alder
sprite = char.sylvar_m
face = face.folk.sylvar_m.2
script:
  if plume_leaf
    ilv_petitioner: My case was heard. A boundary between two boughs. The Reeve gave it against me, which I mind, and remembered doing so the next morning, which I find I do not mind at all.
  else
    ilv_petitioner: I have brought the same petition four days running. Each day she grants it, graciously. Each morning it is as if I had never come. I do not know whether I have won my case four times or not at all.

[npc ilv_elder_thorn]
name = Elder Thorn
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if jars_smashed
    ilv_elder_thorn: I was at the Glade in the summer. I let the woman take my wife's last winter. It came back to me three days ago, standing at the well, all at once, like a bough coming down.
    ilv_elder_thorn: I am told that you chose that for me. I have considered whether to thank you. I have decided to, but not yet.
  elif jars_kept
    ilv_elder_thorn: I was at the Glade in the summer. The woman took something of mine; I chose it, and I do not know what it was. I am told you had the breaking of the jars, and held your hand.
    ilv_elder_thorn: Thank you. Whatever it was, I must have wanted very much to put it down. Let an old man keep his hands empty.
  else
    ilv_elder_thorn: Six hundred and forty years. I could once recite them by the season. Now I sit in the Hall, where at least the forgetting is done in good company.

# ----------------------------------------------------------------------
# The landing and the market
# ----------------------------------------------------------------------

[npc ilv_sorrel]
name = Warden Sorrel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  if plume_leaf
    ilv_sorrel: The stair is open to Mosswater again, by the Reeve's word. I have been told to smile at humans. I am practising. This is it.
  elif elowen_joined
    ilv_sorrel: Ashbough vouches for you, so you may come and go by the stair. The Moving Paths lie a day south-west, where the ground falls away. Keep left at any tree that seems to know you.
  else
    ilv_sorrel: Guests of the Reeve. Yes. I was told. I was told this morning, and I have it written on my hand, in ink, like a human. I am not proud of that. It works.
  if party saffi
    saffi: Ink on the hand is a perfectly respectable mnemonic. I sat my second-year orals with the Seven Solvents on my wrist.
    ilv_sorrel: And did you pass?
    saffi: I *topped the year*.
    ilv_sorrel: Then I shall be less ashamed. A little.

[npc ilv_ithil]
name = Ithil, Moth-Ward
sprite = char.sylvar_f
face = face.folk.sylvar_f.4
script:
  if q.msw_moths == 100
    if msw_moths_pim
      ilv_ithil: The human lamp-keeper has her brood, I hear. Good. A moth does not ask whose green it lights. I shall beg a few grubs of her in the spring; it will do us both good to owe one another.
    else
      ilv_ithil: Your three have hatched. Forty grubs, and greedy. I have sent a dozen down the stair to the keeper at Mosswater. A city that hoards its light deserves the dark it gets.
    end
  ilv_ithil: Do you see how thin the light is? There should be ten thousand moths in these crowns at dusk. I have perhaps six hundred. The old broods are dying and I cannot remember the song that calls the new ones out of the Paths. I had it in the spring.
  if q.msw_moths == 10 and has thw_cocoon 3
    ilv_ithil: You are carrying cocoons. Three. I can hear them. Lamplighter, I will not pretend I do not want them.
    choice
      "They're promised to Pim, at Mosswater."
        ilv_ithil: Then keep your promise. We have forgotten enough of ours.
      "Take them. But send some of the brood down to Mosswater."
        take thw_cocoon 3
        ilv_ithil: That is fair, and I should have offered it before you asked. Take this from the moth-ward's store, and my thanks; I shall write your name on a leaf, since you have no arm to speak of.
        give leaf_ward
        give ink_flask
        rep wardens 5
        xp 400
        quest msw_moths 100
      "Not yet."
        ilv_ithil: As you wish. Keep them warm.
  elif q.msw_moths == 0
    ilv_ithil: The keeper at Mosswater, Pim, used to have her cocoons of me each spring. I sent none this year. I am ashamed of that, when I remember to be.

[npc ilv_runner]
name = Lodge-Runner Pip
sprite = char.child_m
face = face.folk.child_m.0
script:
  ilv_runner: Wayfarers' Lodge! West bough, by the landing, under the sign of the boot! Work for bows and blades, honest pay, no questions about your arm!
  ilv_runner: I'm the only human boy in Ilvanwy. I came up with a pedlar and got shut in when the wood closed. The Sylvar keep telling me how fast I'm growing. I've been here six weeks!

[npc ilv_quill]
name = Quill
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  if plume_leaf
    ilv_quill: Acorn-bread, heather mead, smoked chestnut. And prices. I have the prices again; my daughter wrote them on a board. A fine human invention, the board.
  else
    ilv_quill: Acorn-bread, heather mead, smoked chestnut. Take what you like. I have been selling at this table three hundred years and this month I cannot remember what anything costs. It seems simplest to let people decide.
    if party saffi
      saffi: You're letting customers set their own prices? One: that's economically suicidal. Two: how much is the mead?
      ilv_quill: What do you feel it is worth?
      saffi: ... Now I feel terrible. I'll pay double.
    if !ilv_quill_gift
      set ilv_quill_gift
      give travel_bread 2

[npc ilv_pell]
name = Master Pell
sprite = char.merchant
face = face.folk.merchant.1
script:
  if plume_leaf
    ilv_pell: The stair is open and I am free to go, and do you know, I've taken a lease on this corner. Somebody has to sell these people notebooks. I have sold four hundred notebooks. I am going to be the richest man in Brindleford and I am never going back there.
  else
    ilv_pell: Pell, of Brindleford. Pedlar. I came up six weeks ago with needles and ribbon and they shut the wood behind me. They are very apologetic. They apologise every morning, because every morning they have forgotten I am here.
    ilv_pell: The boy who came with me has gone native. Runs messages for the Lodge. I shall have to explain that to his mother.
    if party corwin
      corwin: I've been besieged in worse. The food's good and nobody's shooting.
      ilv_pell: They *did* shoot. It was a warning. It went through my hat. They apologised for that as well.

[npc ilv_sisters]
name = Senna and Sive
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
script:
  if jars_smashed
    "Senna": It is settled. I am the elder. Sive went to the Glade in the summer to forget a quarrel, and it has come back, and the quarrel was about this very thing.
    "Sive": And I was wrong then also. It is extremely vexing to be handed back an argument one had already lost.
  else
    "Senna": I am the elder. It is on my arm: "a sister was born to me." Here.
    "Sive": And on mine it says "a sister was born to me", here, at the same ring. One of these lines is the truth and the other is a patch where the truth used to be.
    "Senna": We have been to the Clerk. He says to share the room until it comes back.
    "Sive": We are four hundred years old. We have not shared a room since the Scrivener Wars.

[npc ilv_singer]
name = Bridge-Singer Lir
sprite = char.bard
face = face.folk.bard.0
script:
  if q.ilv_verse == 100
    ilv_singer: "Nine for the name that the leaves will keep." There. Did you hear the bridge hum? It has not done that since midsummer. A bridge of woven root likes to be sung over; it reminds it what shape to hold.
  else
    ilv_singer: I sing the bridges. Each has its verse of the Nine Oaks, to keep the roots in mind of their weaving. Eight bridges are well. The ninth, the long one east of the market... I stand on it and open my mouth and there is nothing to sing.
    ilv_singer: Walk lightly on that one.

# ----------------------------------------------------------------------
# The home boughs
# ----------------------------------------------------------------------

[npc ilv_miri]
name = Miri
sprite = char.child_f
face = face.folk.child_f.2
script:
  if q.msw_drawing >= 20
    ilv_miri: I have copied her drawing onto my arm, in ink. The vines, and the frog. My father says that ink is not script and will wash off. I said that I would then draw it again. He had no answer.
    end
  if q.msw_drawing == 10
    * The Sylvar child takes the flour-sack drawing and studies it gravely: the tall girl, the short one, the vines.
    ilv_miri: This is me. I know my own arm. And this short one is holding my hand. She has drawn me smiling. Who is she?
    choice
      "Her name's Tansy. You hunted frogs together every market day last summer."
        ilv_miri: Last summer.
      "Your friend. She thinks she did something wrong, because you stopped coming."
        ilv_miri: I stopped because the wood was shut. And because... last summer.
    * Miri pushes up her sleeve. She is ninety, and her script has barely reached her wrist: a few inches of fine green lines. The lowest inch is gone.
    ilv_miri: That is where last summer was. I asked my mother what was written there and she said, "Nothing much, you were small." It was not nothing much. It was a whole person.
    ilv_miri: I do not remember her. I wish that to be plain; I will not pretend. But somebody drew me smiling, and she did not have to. Wait.
    * She takes a pressed oak leaf from her belt, and a thorn, and writes on it with great care, breathing through her nose.
    ilv_miri: Give her this. And tell her that I shall want to be shown where the frogs are, as I have evidently forgotten.
    take msw_drawing
    give ilv_leaf_token
    quest msw_drawing 20
    xp 200
    end
  ilv_miri: I am practising my letters. When the script goes from your arm you are permitted to write it back in ink until it regrows. That is what my father says. He says it very cheerfully and then goes into the other room.
  if party elowen
    elowen: Your father is right to say it, Miri. I write mine back each night. It does not hold. I write it anyway.

[npc ilv_bracken]
name = Bracken
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  * A Sylvar man is standing at the edge of a patch of white platform, a door-key in his hand, with the patient look of someone waiting for a house to come back from an errand.
  ilv_bracken: I live here. It says so on my arm: "raised my bower on the south-east bough, between Ashbough and the choir." I have come home to it every evening for two hundred years.
  ilv_bracken: There is no bower. My neighbours tell me there has never been one; that this was always a gap. They are sure of it. I am sure of my arm.
  choice
    "Your arm's right. The house was erased. They've forgotten it; you've got it written down."
      ilv_bracken: Then I am not mad. I am only homeless. That is a great deal better. Thank you.
    "Maybe hang on to the key."
      ilv_bracken: I intend to. A key is a small promise that there is a door.
    "Where do you sleep?"
      ilv_bracken: At the Hanging Rest. The innkeeper forgets each morning that I have not paid. I remind her. One of us has to be honest, and it had better be the one with the arm.

[npc ilv_caer]
name = Caer Ashbough
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  if !elowen_joined
    ilv_caer: You are the ones my daughter brought up the stair. She does not bring people home. She brought a wounded owl, once, in her eightieth year. I hope you are less trouble than the owl.
    end
  if jars_smashed
    ilv_caer: Maelis is home. She sits there, by the window, and is angry, and reads our daughter's arm every time the girl comes through the door, and weeps, and is angry again. It is the best week I have had in a year.
    ilv_caer: I carve. That is all I am good for. I carved a hundred spoons this summer because I could not carve what I wanted, which was the healer's door off its hinges.
  elif jars_kept
    ilv_caer: I walked to the Glade yesterday. Maelis gave me good day and asked whether I had come far. I said: not far. I sat beside her an hour. It was pleasant. I shall go again tomorrow, and I shall be a stranger again, and it will be pleasant again.
    ilv_caer: Do not tell Elowen that I am content with that. I am not. But I will not call it nothing.
  else
    ilv_caer: My wife is at the Glade. My daughter is fading from the wrist. I am in excellent health. You see how the wood shares out its gifts.
  if party elowen and !ilv_caer_ring
    set ilv_caer_ring
    ilv_caer: Elowen. Hold out your hand. No, the draw hand.
    elowen: Father, I have a thumb-ring.
    ilv_caer: You have the one I made when you were a hundred and forty. It is too small and you have been too proud to say so. I measured your glove while you slept. Take it.
    give thw_ashbough_ring
    elowen: ... It fits. You measured my glove.
    ilv_caer: I cannot write on your arm, child. I can make sure the hand at the end of it is properly equipped.

[npc ilv_maelis_home]
name = Maelis Ashbough
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  ilv_maelis_home: Lamplighter. Sit, if you can find a chair that Caer has not turned into spoons.
  ilv_maelis_home: I have it all back. Every morning of the year I watched her fade, each one separately. I count them over like a miser. I had no idea I should be so glad of such a hoard.
  if party elowen
    ilv_maelis_home: Elowen. Arm.
    elowen: Mother, you read it at breakfast.
    ilv_maelis_home: And it is now past noon. Arm.
    * Elowen, with the dignity of two hundred and ten years, rolls up her sleeve for her mother.
    ilv_maelis_home: One new line. "Went down to the Root." Hm. You might have written home.

[npc ilv_ysane]
name = Choir-Mistress Ysane
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
script:
  if q.ilv_verse == 100
    if ilv_verse_wenna
      ilv_ysane: She stood up in front of the whole choir with her face like a beetroot and sang it. Flat on the second line. Nobody laughed. I had told them that I would have their ears if they did, but I do not think that was why.
    else
      ilv_ysane: Eight of us opened it together, with Wenna in the middle. The shame went eight ways and was hardly a mouthful apiece. The verse went nine ways and was whole in each. I have been teaching for three centuries and I learned something on Tuesday.
    end
  if has thw_jar_verse
    if q.ilv_verse < 20
      quest ilv_verse 20
    ilv_ysane: That is her hand on the label. The healer's. "Such a little thing to mind so much." It was not little. Let me tell you what is in that jar before you carry it over to the child.
    ilv_ysane: At midsummer Wenna stood up to sing the ninth verse before the whole city, as its keeper, for the first time. She is sixty. That is very young. She opened her mouth and the words went. Only for a breath. She found them again and finished. Nobody minded but Wenna.
    ilv_ysane: She minded so much that she walked to the Glade and had the night taken out. And the verse was *in* the night. So it went too, from her, and because she was its only keeper, from the song, and from everyone who ever sang it.
    ilv_ysane: Give it back to her and she has the verse, and she has also the worst moment of her short life, fresh as paint, and this time she knows that it cost the world a song. She is sixty. I would spare her. Give the jar to me. I shall open it with the whole choir round her, and we shall share it out.
    choice
      "Share it. Nobody should carry that alone."
        take thw_jar_verse
        add thw_jars_returned 1
        set ilv_verse_sung
        * Ysane calls. The choir comes in from the boughs, eight of them, and stand in a ring with the girl in the middle; and when the stopper is drawn the light does not go to Wenna alone but spreads, like a note taken up by many voices.
        * Wenna goes red to the ears. So, very slightly, does everyone else. And then somebody begins, and they all have it: "Nine for the name that the leaves will keep, / written in waking and read in sleep."
        ilv_ysane: There. An embarrassment divided by nine. Take this, for the choir; and if you pass through Mosswater, tell that pennywhistle of theirs that he may stop improvising.
        give ring_wit
        rep wardens 5
        xp 600
        quest ilv_verse 100
      "It's hers. She should decide. I'll take it to her."
        ilv_ysane: Hm. You think me a hen. Perhaps. Go on, then; she is by the wall, pretending to sweep.
    end
  ilv_ysane: You have come to hear the choir, and I must send you away. We do not sing the Nine Oaks at present. One does not perform a thing with a hole in it.
  ilv_ysane: Each chorister keeps one verse: holds it, as a warden holds a post. So that no one voice can lose the song. That was the idea. The ninth was Wenna's. She went to the Glade at midsummer, and came back easy in her mind, and the ninth verse is gone from every mouth between here and the sea.
  if q.ilv_verse == 0
    choice
      "If the healer has it, it's in a jar. I'll look."
        ilv_ysane: Then look for a small jar. She is a small girl, and it was, by any measure but her own, a small disgrace.
        quest ilv_verse 10
      "A song with a hole in it sounds like the right song for this year."
        ilv_ysane: That is clever, and I am too tired to enjoy it. Will you look for the verse or not?
        quest ilv_verse 10
      "I can't help with that."
        ilv_ysane: No. Well. Neither can I, it seems, and it is my trade.

[npc ilv_wenna]
name = Wenna
sprite = char.sylvar_f
face = face.folk.sylvar_f.3
script:
  if q.ilv_verse == 100
    if ilv_verse_wenna
      ilv_wenna: I have it. Both halves. The verse, and the night that I dropped it. I sang it for the choir and I went flat and I *did not die*. I wish that someone had told me at midsummer that one does not die.
    else
      ilv_wenna: They all took a share. Even Ysane. She went pink! I had not known that she could. I think that it was easier for me than it should have been, and I am going to let it be.
    end
  if has thw_jar_verse
    if q.ilv_verse < 20
      quest ilv_verse 20
    * The young chorister sees the jar and stops sweeping. She knows what it is. You can tell because she takes one step toward it and two steps back.
    ilv_wenna: That is mine. I do not know what is in it. I know only that I walked a day to be rid of it, and that since I came home there is a verse missing from the world and everybody is very carefully not looking at me.
    choice
      "It's the verse, and the night you lost it. You can't have one without the other. Your choice."
        ilv_wenna: Then I choose it. I would rather be the girl who forgot the words once than the girl who lost them for everyone.
        * She pulls the stopper before she can think better of it. The light goes in. She shuts her eyes, and her whole face clenches, and she says "oh, oh, *no*," very quietly, exactly as one does on remembering something foolish in the middle of the night.
        * Then she opens her eyes and sings it, alone, a little flat: "Nine for the name that the leaves will keep, / written in waking and read in sleep."
        ilv_wenna: There. It is back. And so am I, unfortunately. Please take this. It was my grandmother's, and she never forgot a word in her life, so perhaps it is lucky.
        take thw_jar_verse
        add thw_jars_returned 1
        set ilv_verse_sung
        set ilv_verse_wenna
        give ring_wit
        give seed_will
        xp 600
        quest ilv_verse 100
      "Not yet. Let me speak to Ysane."
        ilv_wenna: She will want to make it easy for me. She always does. I do not know that I deserve easy.
    end
  ilv_wenna: I am sweeping. I sweep a great deal now. Nobody asks a person questions while she is sweeping.

[npc ilv_crow]
name = A Crow
sprite = char.crow
face = face.folk.crow.0
script:
  * The crow has a bright thing in its beak: a single silver letter, torn from some sign. It looks at you sidelong, swallows the letter, and says, quite distinctly, "Aur."

# ----------------------------------------------------------------------
# The Warden Post
# ----------------------------------------------------------------------

[npc ilv_faelar]
name = Warden-Captain Faelar
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  if q.mq02 < 40
    ilv_faelar: Warden-Captain Faelar. If you have business with the wardens it will wait on the Reeve's audience. Everything does.
    end
  if q.thw_patrol == 30
    * You lay three leaf-brooches on the captain's table. He looks at them for a while without touching them.
    ilv_faelar: Bren. Oriel. Hask. Those are their marks. You say they live.
    ilv_faelar: Briar-sleep. I have heard of it; my grandmother's patrol lost a man to it for sixty years and he woke asking for his supper. I shall send a litter-party to the Glade tonight. I shall go myself.
    if thw_tamsel_chose
      ilv_faelar: Tamsel came to me. He told me all of it, standing where you stand. I have taken his brooch for a season and given him the litter-party to lead. He will carry them home on his own back. I think that is what he wants.
    else
      ilv_faelar: Tamsel I ordered to it, and he has not spoken to me since, and he is right not to. But there are three wardens alive who were dead on my roll. I will carry his silence. I have carried worse for less.
    ilv_faelar: This is from the Post's armoury, and this from me.
    take thw_patrol_tokens
    give light_4
    gold 500
    rep wardens 10
    xp 900
    quest thw_patrol 100
    end
  if has thw_jar_patrol and q.thw_patrol < 20
    if q.thw_patrol == 0
      quest thw_patrol 10
    ilv_faelar: "Tamsel, warden. Where he left them. Asked for. Twice." So that is what he bought with two visits.
    ilv_faelar: He is there, by the arms-rack. He should be the one to open it. But hear me: I can also order it. He is a warden; that memory is not his alone, it is a report he owes me. I had rather not command a man to be ashamed. Say the word, though, and I will.
    choice
      "Order him. Three wardens may be alive out there."
        ilv_faelar: Tamsel. To me.
        * The young warden comes, sees the jar, and goes grey as the Faded.
        ilv_faelar: This is your report on the autumn watch. You will make it now. That is an order. I am sorry for it.
        * Tamsel's hand shakes so that the captain must hold the jar while he draws the stopper. The light goes into him. He stands at attention the whole time. The tears run down his face and he does not lift a hand to them.
        ilv_tamsel: The thorn-nook, sir. North-east corner of the Weeping Glade. A Briar Mother. She had Bren before we saw her. Oriel said hold. I did not hold. I ran, sir. I heard them calling my name as far as the pool.
        ilv_faelar: Thank you, warden. Dismissed. ... Lamplighter. You heard. I cannot leave the city. Will you go?
        take thw_jar_patrol
        add thw_jars_returned 1
        set thw_patrol_known
        quest thw_patrol 20
      "No. I'll put it in his hands and let him choose."
        ilv_faelar: That is the kinder road. I hope that it is also the quicker.
    end
  if q.thw_patrol == 20
    ilv_faelar: The thorn-nook, at the north-east corner of the Glade. A Briar Mother is no small matter. Go armed, and go rested.
    end
  if q.thw_patrol == 10
    ilv_faelar: Whatever Tamsel gave the healer, it will be in her keeping, in a jar. If you find it, bring it here; to him or to me.
    end
  if q.thw_patrol == 100
    if plume_leaf
      ilv_faelar: The Plume is out of the Root and in a hand nobody can read. I slept, last night. Without tea.
    else
      ilv_faelar: Bren woke this morning. She asked whether it was still autumn. I said: near enough.
    end
  ilv_faelar: You came. Good. Take these; it is little enough. The Paths lie south-west. The things in them are not evil, most of them. They are a wood that has lost its keepers and does not know who is a friend.
  if !ilv_faelar_gift
    set ilv_faelar_gift
    give draught 3
    give antidote 2
    give smelling_salts
  ilv_faelar: And the thing I would ask. Last autumn I sent out a watch of four. One came back: Tamsel, there, by the rack. He said they were lost and could not say where. He was half out of his mind. Then he went to the Glade. Twice. Now he is calm, and still cannot say where, and no longer minds that he cannot.
  ilv_faelar: If the healer has what he gave her, I want it. Three wardens. I do not ask you to seek it. I ask that you do not walk past it.
  choice
    "If it's there, I'll bring it."
      ilv_faelar: Then I am in your debt, and I pay my debts. I have that written down in several places.
      quest thw_patrol 10
    "You lost a line you never offered. He sold his. Not quite the same thing, Captain."
      ilv_faelar: No. And still I cannot find it in me to despise him. I know how well I slept.
      quest thw_patrol 10
    "I've enough to carry."
      ilv_faelar: As have we all. The door stays open.

[npc ilv_tamsel]
name = Warden Tamsel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.4
script:
  if q.thw_patrol == 100
    if thw_tamsel_chose
      ilv_tamsel: I carried Oriel up the stair myself. She woke at the top and said, "You are late, Tamsel." I said: yes. She said, "Well. You came." I do not think that I am forgiven. I think I have been permitted to begin.
    else
      ilv_tamsel: They are alive. I am glad. I would have chosen it, I think, had I been asked. I shall never know that now, and neither will the captain. That is the cost, and it is fair that I pay some of it.
    end
  if q.thw_patrol >= 20
    if thw_tamsel_chose
      ilv_tamsel: North-east corner of the Glade. I would go with you. I am forbidden the Glade until the captain says otherwise. He is right. I would only run toward it this time, and that is no more use than running away.
    else
      ilv_tamsel: I made my report. I have nothing to add to it.
    end
  if has thw_jar_patrol
    if q.thw_patrol == 0
      quest thw_patrol 10
    * The young warden looks at the jar as a man looks at a letter in his own handwriting that he does not remember sending.
    ilv_tamsel: "Where he left them." I went twice, the label says. I must have wanted very much to be rid of it. I am brave now, did the captain tell you? I volunteer for everything. I have wondered why it feels like wearing another man's coat.
    if party corwin
      corwin: Lad. I ran from a village once. Under orders; makes no odds. I've had nine years of remembering it and I'd not sell you one day of them. They're the only reason I'm any use. Open the jar.
    choice
      "Three wardens might still be alive. Only you know where."
        ilv_tamsel: Then it is not mine to keep lost. Stand back, if you would. I think I am going to be sick, and then I think I am going to be a soldier.
        * He draws the stopper. The light goes into him, and he folds as if struck in the stomach, both hands on the arms-rack, breathing.
        ilv_tamsel: The thorn-nook. North-east corner of the Weeping Glade. A Briar Mother. Oriel said hold, and I ran. I heard them calling my name as far as the pool.
        ilv_tamsel: I must go to the captain. No, do not come with me. This is the one thing I shall do by myself.
        take thw_jar_patrol
        add thw_jars_returned 1
        set thw_patrol_known
        set thw_tamsel_chose
        quest thw_patrol 20
        xp 300
      "It's yours to open or not. I won't push."
        ilv_tamsel: That is generous. I wish you had pushed. Leave it with me a moment in my mind; ask me again.
    end
  ilv_tamsel: Warden Tamsel. I have the south watch tonight and the north watch tomorrow. I asked for both. I am not afraid of anything, lately. It is very convenient.

[npc ilv_ash]
name = Ash, Warden-Novice
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  ilv_ash: I have loosed forty arrows at that post this morning and hit it twice. Last year I could split a hazel-nut at sixty paces. The stance is on my arm, here: "learned the long draw". I can read that I learned it. I cannot read *how*.
  if party elowen
    elowen: Feet apart. Further. Your weight is in your heels; put it where the arrow is going. Now do not aim. You are not telling the arrow anything. You are agreeing with it.
    * The novice looses. The arrow stands in the centre of the post, humming.
    ilv_ash: ... Would you write that down for me?
    elowen: I shall carve it on the post. Guests are asked not to carve. I am not a guest.
  elif party corwin
    corwin: Your elbow's flying. I don't know bows, but I know an elbow that's about to embarrass its owner.

# ----------------------------------------------------------------------
# The scribes' bough
# ----------------------------------------------------------------------

[npc ilv_fennel]
name = Fennel
sprite = char.sylvar_m
face = face.folk.sylvar_m.4
script:
  ilv_fennel: This is the moth garden. Night-phlox, honeywort, pale stock. Everything here opens at dusk and smells of what you most wanted when you were small. For me it is my mother's bread. I can still smell it. I can no longer see her face. I have decided to be grateful for the bread.
  if party brakka
    brakka: Smells of hot iron and my gran's pipe! ... Don't look at me. Something in my eye. Pollen. Your fault.

[npc ilv_rowan]
name = Elder Rowan
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  * An old Sylvar woman sits with her sleeve rolled to the shoulder, reading aloud to nobody in a steady voice: "...in my three hundred and sixth year the frost took the south orchard, and I was glad in secret, for I had never liked plums..."
  ilv_rowan: Do not mind me. I am reading it while it is there to read. I begin at the shoulder and I go down, and each day I stop a little sooner. A scribe comes and sits just out of sight and thinks that I do not hear her pen.
  if q.ilv_ink == 100
    ilv_rowan: She has all of me now, down to the plums. On bark. In a box. I asked to see it. It is not as good as an arm. It is a great deal better than a blank.

[npc ilv_linnet]
name = Linnet
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.ilv_ink == 100
    if ilv_ink_official
      ilv_linnet: I have done the Reeve's arm. Shoulder to elbow, nine days, with the Clerk holding the lamp and saying nothing. At the end she read the copy through and said, "What a sensible woman. I should like to have met her." I had to go outside.
    else
      ilv_linnet: Elder Rowan is finished, and Bracken, and the sisters, each on her own sheet so that they may argue it out in writing. I keep them under the floor. If the Clerk asks, I am compiling a herbal.
    end
  if q.ilv_ink == 10
    if has ink_vial 3
      ilv_linnet: Three. Oh, that is a month of arms. Give them here before I lose my nerve.
      take ink_vial 3
      if ilv_ink_official
        ilv_linnet: And the Clerk says... he says I am to bring my best pen. To the Hall. To copy *her*. I thought he would have my hands.
        ilv_linnet: I have been a criminal for six weeks and it seems I was a civil servant all along. Take this. I was saving it for my defence.
        give seed_ink
        gold 300
        rep wardens 5
      else
        ilv_linnet: You said nothing to the Hall? Then I am still a secret. Good. Secrets work faster. Take this; a scribe finds things in old bark.
        give seed_ink
        give ink_flask
      xp 450
      quest ilv_ink 100
    else
      ilv_linnet: Three vials of ink. The Simple-House sells it, but Yarrow has begun to count what I buy.
    end
  ilv_linnet: Shut the door. Did the Clerk send you? No. You are the unreadable one. Good. Then I may tell you, because whatever I tell you cannot be read off you afterward.
  ilv_linnet: I am copying them. The arms. Onto bark-paper, line for line, before they go. I sit behind Elder Rowan in the moth garden while she reads herself aloud. It is forbidden. "A life is written once." I know the law. I have written the law out, for the Hall, in fair copy, forty times.
  ilv_linnet: But the law was made when an arm could be trusted to last. And I am out of ink.
  if party saffi
    saffi: A redundant archive. Off-body storage. That's not heresy, that's just *librarianship*. One: I'm helping. Two: I want to see your binding. Three: you're ruling your margins too narrow, you'll want room for corrections.
    ilv_linnet: I like her. Is she always like this?
  choice
    "I'll find you ink. Three vials?"
      ilv_linnet: Three. And do not tell Corriel. He is a kind man, and kind men enforce the law with such regret.
      quest ilv_ink 10
    "Shouldn't the Clerk know? He might surprise you."
      ilv_linnet: He might. He might also surprise me into a cell. Bring the ink, or tell him; I cannot stop you doing either.
      quest ilv_ink 10
    "This isn't my affair."
      ilv_linnet: No. It is nobody's. That is why it is not being done.

[npc ilv_orrin]
name = Old Orrin
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if q.ilv_arm == 100
    if ilv_arm_truth
      ilv_orrin: Edric. I say it over. I had a brother, and I cast him out, and I was right, and it cost me. A man should know the price of his own rightness. I thank you for not sparing me.
    else
      ilv_orrin: Two days. My oath, and my Liriel. It is a short life, read that way, and a kindly one. And yet I count the fingers of my hand and feel sure there were three. Never mind. Old men miscount.
    end
  if q.ilv_arm == 20
    ilv_orrin: You found them. I can see it. Sit. Read me my arm, young one. I am ready, or as near as makes no matter.
    * You tell him of the first: carved under the warden bough, the day he swore the watch, two hundred and twelve years old and so proud that he cut the letters crooked.
    ilv_orrin: Yes. Yes! My hand shook. Faelar's grandfather said, "Steady, Orrin, the tree is not going anywhere."
    * You tell him of the second: behind the Bough-Hall's roof, where the Reeve could not see: "Liriel said yes."
    ilv_orrin: She did. She said, "Yes, and get down from there before you fall." Ha. I have her voice. I have it. Go on. There was a third.
    * The third carving is in the moth garden, small and cut deep: "THIS DAY I CAST OUT MY BROTHER EDRIC, WHO SOLD HEART-OAK TO THE AXE-MEN. I WAS RIGHT. I HAVE NOT FORGIVEN MYSELF FOR BEING RIGHT."
    if party elowen
      elowen: {wren}. He cannot lie about his own life; none of us can. But he has asked *you* to tell it, and you are not one of us. I say only that it is in your mouth now, and not in his arm.
    choice
      "Tell him all of it."
        set ilv_arm_truth
        * You read him the third. He listens with his head down. When you have finished he is quiet for a long time.
        ilv_orrin: Edric. I had a brother. I had forgotten that I had a brother, and so I had forgotten that I was a man who could do that. I have been thinking myself gentler than I am.
        ilv_orrin: He will be dead now. They do not live long, away from the oaks. No. Do not be sorry. You have given me back the whole of myself, and the whole is the only size that fits. Here. It was his. I kept it, it seems, even when I did not know whose.
        give ring_guard
      "Leave out the third. Tell him there were only two, and a gentle life."
        * You hear yourself say it. It is the first lie anyone has told in this bower in six hundred years, and it sits in the air like a struck bell.
        ilv_orrin: Only two? I had thought... well. The young one cannot read what is not there. Two good days. Many have fewer. Thank you, child. Take this, for your trouble; I cannot think where I had it from.
        give ring_guard
    xp 500
    rep wardens 3
    quest ilv_arm 100
    end
  if q.ilv_arm == 10
    ilv_orrin: The warden bough, at its south end. Behind the high roof of the Hall. And the moth garden, by the great trunk. Rub the wood, the way you people do with brasses. It will come up. I cut deep.
    end
  ilv_orrin: Come in, come in. Forgive me if I do not rise. I am six hundred and ninety and I have mislaid most of it.
  * He holds out his arm. It is bare from wrist to shoulder: not a line.
  ilv_orrin: All gone. I was among the first. But I was a wicked youth, and I will tell you a secret: I did not trust my arm even then. An arm can be cut off. So on the three chief days of my life, I carved them. Into the city. Which guests are asked not to do, and residents are forbidden.
  ilv_orrin: I cannot walk so far now, and my eyes are poor. But you have young hands. Find my three days, and read me my arm.
  choice
    "I'll find them."
      ilv_orrin: Bless you. Whatever they say. Mind, I do not remember what they say. That is the adventure of it.
      quest ilv_arm 10
    "Defacing a heart-oak. At your age."
      ilv_orrin: At a much younger age, and with enormous satisfaction. Will you look?
      quest ilv_arm 10
    "Perhaps later."
      ilv_orrin: Later. Yes. I have a little later left.

[script ilv_rub_vow]
script:
  * You rub the old wood at the bough's end. Crooked letters come up, cut by a shaking and delighted hand:
  * "THIS DAY I, ORRIN, SWORE THE WATCH. I AM TWO HUNDRED AND TWELVE. I SHALL NEVER BE AFRAID AGAIN." And beneath, in another hand, neater: "Steady, Orrin."
  set ilv_rub_1
  run ilv_rub_check

[script ilv_rub_wedding]
script:
  * Behind the Hall's roof, where no one on the platform could see it, the wood gives up a line cut in great haste:
  * "LIRIEL SAID YES." And under it, a little heart-shaped leaf, and under that: "GET DOWN."
  set ilv_rub_2
  run ilv_rub_check

[script ilv_rub_brother]
script:
  * By the great trunk at the garden's edge, low down, where a kneeling man might cut it, small letters driven very deep:
  * "THIS DAY I CAST OUT MY BROTHER EDRIC, WHO SOLD HEART-OAK TO THE AXE-MEN. I WAS RIGHT. I HAVE NOT FORGIVEN MYSELF FOR BEING RIGHT."
  if party corwin
    corwin: Hm. I know that one. Different words. Same knife.
  set ilv_rub_3
  run ilv_rub_check

[script ilv_rub_check]
script:
  if ilv_rub_1 and ilv_rub_2 and ilv_rub_3 and q.ilv_arm == 10
    * That is all three of Orrin's days.
    quest ilv_arm 20
  elif q.ilv_arm == 0
    * Someone carved this long ago, where the Reeve would not see. It reads like one page torn out of a life.

# ----------------------------------------------------------------------
# Shops and the inn
# ----------------------------------------------------------------------

[npc ilv_innkeeper]
name = Bramwen
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  ilv_innkeeper: The Hanging Rest. The beds are slung from the bough, so if the wind gets up you will be rocked, and if you are human you will be sick. I have a bucket. I have learned to have a bucket.
  choice
    "A bed for the night."
      inn 25
    "What's the talk of the boughs?"
      if jars_smashed
        ilv_innkeeper: Grief. The whole city is in mourning for things it had been let off. It is terrible for trade and I have not seen my neighbours so much themselves in a year. I have run out of the strong mead twice.
      elif jars_kept
        ilv_innkeeper: That the healer is gone and her jars are shut in a cellar, and those who were lightened stay light. Half my regulars sit and smile. They tip well. They cannot remember what they are saving it for.
      elif elowen_joined
        ilv_innkeeper: That Ashbough's girl has gone off with a lamplighter to see the healer. People say it with a sort of hope, and then look as if they had said something improper.
      else
        ilv_innkeeper: That there is a gentleman at the end table, Bracken, who says he has not paid me. I have no memory of his owing. He insists. I have started taking his money to keep the peace.
    "Nothing, thank you."

[npc ilv_korrik]
name = Korrik Tallystone
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  ilv_korrik: Korrik Tallystone, Graven Guild, hinges and fittings. I came for payment on nine hundred bronze hinges. The Sylvar who ordered them shows me his arm, where the order was written, and there's nothing on it. He's not cheating me. He's *sorry*. He just doesn't know he bought them.
  ilv_korrik: How do you dun a man for a debt that's gone off his own skin? I've got my tag for it. He ought to have his line. That's two records. Ink runs, they say at home. Well, so does skin, it turns out.
  if party brakka
    brakka: Tallystone! You pebble-counter! Does my uncle know you're trading out of the mountain?
    ilv_korrik: Brakka Ironvow. Does your uncle know you're *out* of the mountain?
    brakka: HA! He does now! I told him by catapult! Listen. You hold the tag? Stamped and witnessed? Then the debt stands. Carve it on something of his. A door. He'll remember a door.
    ilv_korrik: ... That's sound law. I hate that that's sound law.
  elif plume_leaf
    ilv_korrik: The Clerk paid me, out of the Hall's chest, on the strength of my tag alone. "We will take your word, since we cannot take our own." I've never been so insulted by being trusted.

[npc ilv_old_warden]
name = Old Warden Gorse
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  ilv_old_warden: I was at the Root once. Not down it; only wardens' captains and Reeves go down. I stood guard at the mouth while Aelin went to be read. She came up three days later with white in her hair and said the King had called her "sapling".
  ilv_old_warden: They say he is dead. The oak is dead, right enough; it has not put out a leaf since before Asterane. But a thing that old does not stop only because it has died. Mind your manners down there.
  if thw_king_done
    ilv_old_warden: You have been down. I can tell; you have the look of someone who has been thoroughly looked at. And he could not read you! Ha. I should have liked to see that face. I should have liked to see a face on that face.

[npc ilv_hazel]
name = Hazel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  ilv_hazel: Bows, and what goes with them. Every stave is cut from a branch that agreed to it, and strung by reading the bow its own name. I still have the names. I keep them on tags now, like a Dvarrin. Do not tell the Dvarrin.
  if party elowen
    ilv_hazel: Ashbough. That recurve of yours wants its limbs re-written; the script on it is going the way of your arm. Bring it when this is over. No charge. I made it, I shall mend it.
    elowen: When this is over, Hazel, I shall hold you to that. It is a thing to come back for.
  choice
    "Let me see your bows."
      shop ilv_bows
    "Do you sell to humans?"
      ilv_hazel: I sell to anyone with a straight back and a crooked enough reason. You will find a Sylvar bow shoots a little to the left for you. It is not a fault. It is an opinion.
    "Another time."

[npc ilv_yarrow]
name = Yarrow
sprite = char.sylvar_f
face = face.folk.sylvar_f.4
script:
  if jars_smashed
    ilv_yarrow: I am selling a great deal of willow-bark and sleeping-draught. People are remembering, and remembering aches. It is an honest ache and I give an honest remedy: it will dull the edge. It will not take the blade away. I tell them so. That was the difference between me and her.
  elif q.mq02 >= 40
    ilv_yarrow: The healer in the Glade has taken half my custom. I do not grudge that. I grudge that mine came back the next week with the same pain, and hers do not come back at all. A remedy that works too well is the one to be afraid of.
  else
    ilv_yarrow: Simples, salves, ink for the scribes. I have nothing for the Fading. I say so before anyone asks; it saves them the hoping.
  choice
    "Show me your remedies."
      shop ilv_simples
    "What does a healer owe her patients?"
      ilv_yarrow: To leave them whole. Sore, if need be; but whole. I have set bones for four hundred years and I never yet cured a broken arm by taking the arm.
    "Nothing today."

[npc ilv_guard_a]
name = Hall-Guard
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  if q.mq02 == 20
    ilv_guard_a: The Reeve is at her remembering. Go in. Walk up the carpet and she will see you.
  else
    ilv_guard_a: The Bough-Hall. It is the hollow of the eldest oak. It was hollow when we came. Somebody was here before us, with better tools and worse luck.

[npc ilv_guard_b]
name = Hall-Guard
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  ilv_guard_b: I am to challenge all who come. "Who climbs to the Reeve?" Then you say your name, and I say "Be read and enter." I confess I am not sure what to say to you. "Be looked at and enter", perhaps.
