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
desc = An archer's ring of heart-oak. Caer Ashbough carved it for his daughter. Attack +4, Speed +4.

[item thw_jar_verse]
name = Jar: "The night she forgot the words"
kind = key
price = 0
desc = A glowing jar with a memory in it. The label says: "Wenna, chorister. The night she forgot the words. ASKED FOR."

[item thw_jar_patrol]
name = Jar: "Where he left them"
kind = key
price = 0
desc = A glowing jar with a memory in it. The label says: "Tamsel, warden. Where he left them. ASKED FOR. Twice."

[item thw_patrol_tokens]
name = Three Leaf-Brooches
kind = key
price = 0
desc = The brooches of three Thornwardens from the autumn watch, pinned together.

[quest ilv_verse]
name = Nine for the Name
kind = side
region = The Thornwald
level = 14
stage 10 = Everyone has forgotten the ninth verse of "The Nine Oaks". Each singer of Ilvanwy's choir keeps one verse, and the ninth was Wenna's. She went to the healer in the Glade at midsummer. Look there for a jar with her memory in it.
stage 20 = You have the jar: "The night she forgot the words". Wenna is in the Choir-House. So is Ysane, the choir-mistress, who wants to open it with the whole choir.

[quest thw_patrol]
name = The Autumn Watch
kind = side
region = The Thornwald
level = 15
stage 10 = Four wardens went out on the autumn watch. Only Tamsel came back, and he cannot say where he left the others. He has been to the healer twice. Captain Faelar asks you to find the memory Tamsel gave her.
stage 20 = Tamsel has his memory back. A Briar Mother took the autumn watch in the thorn-nook, at the north-east corner of the Weeping Glade. Go there and look for them.
stage 30 = The Briar Mother is dead, and the three wardens are waking up. Bring their brooches to Captain Faelar at the Warden Post.

[quest ilv_arm]
name = Read Me My Arm
kind = side
region = The Thornwald
level = 12
stage 10 = Old Orrin's arm has faded and he cannot read his life there any more. But he once carved his three most important days into the city itself. Make rubbings of them: at the south end of the warden bough, behind the roof of the Bough-Hall, and at the edge of the moth garden.
stage 20 = You have found all three of Orrin's carvings. Go to his bower on the north-east bough and tell him what they say.

[quest ilv_ink]
name = Fair Copy
kind = side
region = The Thornwald
level = 12
stage 10 = Linnet the scribe is copying her neighbours' arms onto bark-paper before they fade. This is against the Reeve's law. She needs three ink vials. Bring them to her bower, or tell Corriel, the Clerk of Leaves, in the Bough-Hall.

# ----------------------------------------------------------------------
# The Bough-Hall
# ----------------------------------------------------------------------

[npc ilv_aelin]
name = Reeve Aelin
sprite = char.aelin
face = face.aelin
script:
  if q.mq02 < 40
    ilv_aelin: Welcome to Ilvanwy. Please forgive me, I need a moment. Come up the carpet when you are ready.
    end
  if plume_leaf and jars_smashed
    if !ilv_aelin_thanked
      set ilv_aelin_thanked
      * The Reeve sits up straight, with her sleeves rolled up. Her arm is still bare from wrist to elbow. But she looks at you and she knows who you are.
      ilv_aelin: {wren}, the lamplighter. I greeted you three times on the day you came. Corriel did not want to tell me, but I made him.
      ilv_aelin: The lines I lost will not come back. The Hollow King told you so, I hear. But when the Glade wept, I wept too, and it helped. I can remember a whole morning now. I can remember your face.
      ilv_aelin: Listen. When you call, the Thornwald will come and fight for you. The archers will come, and the walking oaks too. Corriel, write that down, in case I forget.
      ilv_corriel: It is written, Reeve.
      ilv_aelin: Good. Then welcome to Ilvanwy, {wren}. This time I will remember saying it.
      give sovereign_remedy 2
      rep wardens 10
    else
      ilv_aelin: {wren}! You see, I still know your name. I say it every morning, and Elowen's too. Her lines are growing back, one at a time. Go carefully.
  elif plume_leaf
    if !ilv_aelin_thanked
      set ilv_aelin_thanked
      ilv_aelin: Welcome to Ilvanwy, young human. It is a long time since a lamplighter came to us...
      ilv_corriel: Reeve, this is {wren}, who went down to the Root. The Plume is in safe hands.
      ilv_aelin: Is it? Then I am glad. You have a kind face. Have we met?
      choice
        "Once or twice. It was nice each time."
          ilv_aelin: Then I look forward to the next time. Corriel, give our guest something for the road.
        "Three times, Reeve. This makes four."
          ilv_aelin: Four! I am sure I enjoyed them all. Thank you for being patient with me. Corriel, give our guest something for the road.
      give sovereign_remedy 2
      rep wardens 5
    else
      ilv_aelin: Welcome to Ilvanwy, young human. It is a long time since a lamplighter came to us.
      * Behind her chair, the clerk looks at you and shakes his head a little. She has forgotten you again.
  else
    ilv_aelin: Welcome to Ilvanwy, young human. It is a long time since a lamplighter came to us.
    choice
      "Thank you, Reeve."
        ilv_aelin: What good manners. Corriel, has our guest had anything to eat?
      "Reeve, what do you remember of the Hollow King?"
        ilv_aelin: Aur? He is very old and very rude. He called me "sapling" in front of everyone on the day I became Reeve. I was four hundred! I remember that perfectly. Isn't it strange, what stays?

[npc ilv_corriel]
name = Corriel, Clerk of Leaves
sprite = char.scholar
face = face.folk.scholar.2
script:
  if q.ilv_ink == 10 and !ilv_ink_official
    ilv_corriel: You look as if you want to tell me something.
    choice
      "Linnet the scribe is copying arms onto bark-paper. She says it's against the law."
        * Corriel says nothing at first. He looks at the Reeve, who is staring at her bare arm. Then he looks back at you.
        ilv_corriel: It is against the law. "A life is written once. Who copies a life may forge one." The Reeve made that law herself, six hundred years ago, when a man with a copied arm claimed to be someone's heir. It is a good law.
        ilv_corriel: But the Reeve does not remember making it. I am the only one left who does.
        ilv_corriel: Tell Linnet she can stop hiding. She is to come here tomorrow with her best pen. She will start with the Reeve's arm, while there is still something to copy. I will hold the lamp for her myself.
        ilv_corriel: Take her this ink from the Hall's store. And thank you. I have wanted to do this for a while, and I did not dare.
        set ilv_ink_official
        give ink_vial 3
        rep wardens 5
      "Nothing. This is a fine hall."
        ilv_corriel: Thank you. I try to keep it in order.
    end
  if q.mq02 < 40
    ilv_corriel: The Reeve will see you now. Walk up the carpet and speak clearly. She may say the same thing more than once. Please do not be alarmed.
  elif plume_leaf and jars_smashed
    ilv_corriel: She knew my name this morning, and nobody had to tell her. I have been her clerk for forty years and I have never cried in this hall. Today I had to go and stand behind a pillar.
  elif plume_leaf
    ilv_corriel: The Reeve is no worse than before. These days I call that good news.
  else
    ilv_corriel: I write down everything she says, and I read it to her in the evenings. She says, "What a sensible woman. Who was she?" I tell her, and she is always pleased.

[npc ilv_hall_warden]
name = Hall-Warden Brask
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.2
script:
  ilv_hall_warden: I am the Reeve's guard. I have stood here for ninety years. It is written on my arm, here: "took the Hall-watch". Below that the lines are fading, and I do not like to look at them.
  if party corwin
    corwin: Eyes front, back straight, and don't think about the rest. I know how that is.
    ilv_hall_warden: Yes. It helps to have something to do.

[npc ilv_petitioner]
name = Petitioner Alder
sprite = char.sylvar_m
face = face.folk.sylvar_m.2
script:
  if plume_leaf
    ilv_petitioner: The Reeve heard my case. It was about the border between two boughs, and I lost. But she still remembered it the next morning, so I do not mind much.
  else
    ilv_petitioner: I have come here with the same request four days running. Each day the Reeve says yes. Each morning she has forgotten it, and I have to ask again.

[npc ilv_elder_thorn]
name = Elder Thorn
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if jars_smashed
    ilv_elder_thorn: Last winter my wife died, and I let the healer in the Glade take the memory. Three days ago it all came back to me. I was standing at the well.
    ilv_elder_thorn: They tell me that you broke the jars. I think I will thank you for it one day. I am not ready yet.
  elif jars_kept
    ilv_elder_thorn: I was at the Glade in the summer. I let the healer take something of mine, and I do not know what it was. They tell me you could have broken the jars, and you left them alone.
    ilv_elder_thorn: Thank you. I must have wanted very much to be rid of it. I am old, and I would like to be left in peace.
  else
    ilv_elder_thorn: I am six hundred and forty years old, and I used to remember every one of those years. Now I come and sit in the Hall. At least I am not the only one here who forgets.

# ----------------------------------------------------------------------
# The landing and the market
# ----------------------------------------------------------------------

[npc ilv_sorrel]
name = Warden Sorrel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  if plume_leaf
    ilv_sorrel: The Reeve has opened the stair to Mosswater again. I have been told to smile at humans. I am practising. How is this?
  elif elowen_joined
    ilv_sorrel: Ashbough says you can be trusted, so you may use the stair as you like. The Moving Paths are a day south-west, where the ground drops. When a tree there seems to know you, keep left.
  else
    ilv_sorrel: You are the Reeve's guests. I was told this morning, and I wrote it on my hand in ink, as humans do. I am a little ashamed of that, but it works.
  if party saffi
    saffi: Nothing wrong with ink on your hand. I sat my second-year exams with the Seven Solvents on my wrist.
    ilv_sorrel: Did you pass?
    saffi: I came *top of the year*.
    ilv_sorrel: Then I feel better about it.

[npc ilv_ithil]
name = Ithil, Moth-Ward
sprite = char.sylvar_f
face = face.folk.sylvar_f.4
script:
  if q.msw_moths == 100
    if msw_moths_pim
      ilv_ithil: I hear the lamp-keeper in Mosswater has her young moths. Good. I shall ask her for a few grubs in the spring. It will do us good to help each other.
    else
      ilv_ithil: Your three cocoons have hatched. I have forty grubs, and they eat all day. I have sent a dozen down to Pim at Mosswater, as I promised.
    end
  ilv_ithil: Do you see how weak the light is? There should be ten thousand moths in these trees at dusk. I have about six hundred. The old ones are dying. There is a song that calls new ones out of the Moving Paths, and I have forgotten it. I still knew it in the spring.
  if q.msw_moths == 10 and has thw_cocoon 3
    ilv_ithil: You have three moth cocoons with you. I can hear them. Lamplighter, I would very much like to have them.
    choice
      "They're promised to Pim, at Mosswater."
        ilv_ithil: Then keep your promise. She needs them too.
      "Take them. But send some of the brood down to Mosswater."
        take thw_cocoon 3
        ilv_ithil: That is fair. I should have offered it myself. Take these from my store, with my thanks.
        give leaf_ward
        give ink_flask
        rep wardens 5
        xp 400
        quest msw_moths 100
      "Not yet."
        ilv_ithil: As you wish. Keep them warm.
  elif q.msw_moths == 0
    ilv_ithil: Pim, the lamp-keeper at Mosswater, used to get her cocoons from me each spring. This year I forgot to send any. I am ashamed of that.

[npc ilv_runner]
name = Lodge-Runner Pip
sprite = char.child_m
face = face.folk.child_m.0
script:
  ilv_runner: Wayfarers' Lodge! West bough, by the landing, under the sign of the boot! Work for good fighters, fair pay, and nobody asks about your arm!
  ilv_runner: I'm the only human boy in Ilvanwy. I came up with a pedlar, and then the wood closed and we got shut in. The Sylvar keep saying how fast I'm growing. I've only been here six weeks!

[npc ilv_quill]
name = Quill
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  if plume_leaf
    ilv_quill: Acorn-bread, heather mead, smoked chestnuts. And I have prices again! My daughter wrote them on a board for me. Humans do that. It is a very good idea.
  else
    ilv_quill: Acorn-bread, heather mead, smoked chestnuts. Take what you like. I have been selling here for three hundred years, and this month I cannot remember what anything costs. So I let people pay what they want.
    if party saffi
      saffi: You let customers choose the price? You'll be broke in a week! ... How much is the mead?
      ilv_quill: What do you think it is worth?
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
    ilv_pell: The stair is open and I can go home. But do you know, I've rented this corner instead. These people need notebooks, and I've sold them four hundred already. I'm going to be rich!
  else
    ilv_pell: I'm Pell, a pedlar from Brindleford. I came up six weeks ago with needles and ribbon, and then they shut the wood behind me. They say sorry every morning, because every morning they've forgotten I'm here.
    ilv_pell: The boy who came with me runs messages for the Lodge now. He loves it here. I don't know what I'll tell his mother.
    if party corwin
      corwin: I've been shut up in worse places. The food's good and nobody's shooting.
      ilv_pell: They *did* shoot! It was a warning shot. It went through my hat. They said sorry for that as well.

[npc ilv_sisters]
name = Senna and Sive
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
script:
  if jars_smashed
    "Senna": It is settled. I am the elder. Sive went to the Glade in the summer to forget a quarrel. Now she remembers it, and it was about this very thing.
    "Sive": And I had already lost it. I went all that way to forget that I was wrong, and now I know it again.
  else
    "Senna": I am the elder. It is on my arm: "a sister was born to me." Here.
    "Sive": My arm says "a sister was born to me" too, in the same year! One of us has the wrong line, and we cannot tell which.
    "Senna": The elder gets the big room. We went to the Clerk, and he says to share it until we remember.
    "Sive": We are four hundred years old! We have not shared a room since we were children.

[npc ilv_singer]
name = Bridge-Singer Lir
sprite = char.bard
face = face.folk.bard.0
script:
  if q.ilv_verse == 100
    ilv_singer: "Nine for the name that the leaves will keep." There! Did you hear the bridge hum? It has not done that since midsummer. The roots hold better when someone sings to them.
  else
    ilv_singer: I sing to the bridges. Each one has its own verse of "The Nine Oaks", and the song keeps the roots woven tight. Eight bridges are well. But the long one, east of the market, needs the ninth verse, and nobody remembers it.
    ilv_singer: Walk carefully on that one.

# ----------------------------------------------------------------------
# The home boughs
# ----------------------------------------------------------------------

[npc ilv_miri]
name = Miri
sprite = char.child_f
face = face.folk.child_f.2
script:
  if q.msw_drawing >= 20
    ilv_miri: I copied Tansy's drawing onto my arm in ink. The vines, and the frog too. My father says it will wash off. I told him that I will just draw it again.
    end
  if q.msw_drawing == 10
    * The Sylvar girl takes the drawing and turns it to the light. It shows a tall girl and a short one among the vines.
    ilv_miri: This is me. I know my own arm. And this short one is holding my hand. I am smiling. Who is she?
    choice
      "Her name's Tansy. You hunted frogs together every market day last summer."
        ilv_miri: Last summer...
      "Your friend. She thinks she did something wrong, because you stopped coming."
        ilv_miri: I stopped because the wood was shut. And because... last summer...
    * Miri pushes up her sleeve. She is ninety, still a child for a Sylvar, and only a few inches of her arm have writing on them. The lowest inch is gone.
    ilv_miri: Last summer was written there. I asked my mother what it said, and she told me, "Nothing much, you were small." But it was my friend!
    ilv_miri: I do not remember her. I am sorry, but it is true. But she drew me smiling, so I think I liked her. Wait.
    * She takes a pressed oak leaf from her belt and scratches some words on it with a thorn. She writes slowly and carefully.
    ilv_miri: Give her this. And tell her she must show me where the frogs are, because I have forgotten.
    take msw_drawing
    give ilv_leaf_token
    quest msw_drawing 20
    xp 200
    end
  ilv_miri: I am practising my letters. When the writing goes from your arm, you can write it back in ink until it regrows. My father says so. He says it very cheerfully, and then he goes into the other room.
  if party elowen
    elowen: Your father is right, Miri. I write mine back every night. It does not stay, but I do it anyway.

[npc ilv_bracken]
name = Bracken
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  * A Sylvar man stands at the edge of a white, empty patch of the platform. He has a door key in his hand.
  ilv_bracken: I live here. It says so on my arm: "raised my bower on the south-east bough, between Ashbough and the choir." I have come home to it every evening for two hundred years.
  ilv_bracken: But there is no house here. My neighbours say there never was one. They are sure of it. But I trust my arm.
  choice
    "Your arm's right. The house was erased. They've forgotten it, but you've got it written down."
      ilv_bracken: Then I am not mad. I have only lost my house. That is much better. Thank you.
    "Maybe hang on to the key."
      ilv_bracken: I will. I still hope I shall need it one day.
    "Where do you sleep?"
      ilv_bracken: At the Hanging Rest. The innkeeper forgets each morning that I have not paid her, so I remind her.

[npc ilv_caer]
name = Caer Ashbough
sprite = char.sylvar_m
face = face.folk.sylvar_m.0
script:
  if !elowen_joined
    ilv_caer: So my daughter brought you up the stair. She never brings people home. She brought a wounded owl once, when she was eighty, and it bit everyone. I hope you are less trouble.
    end
  if jars_smashed and !plume_leaf
    ilv_caer: Maelis is coming home. She sent word from the Glade that she remembers me, and that I am to clear the chairs. I have a great many spoons on the chairs.
  elif jars_smashed
    ilv_caer: My wife Maelis is home. She sits there by the window, and she is angry, and she cries. Every time Elowen comes in, she reads her arm. It is the best week I have had all year.
    ilv_caer: I am a carver. I made a hundred spoons this summer. Would you like a spoon?
  elif jars_kept
    ilv_caer: I walked to the Glade yesterday. Maelis wished me good day and asked if I had come far. She did not know me. I sat with her for an hour, and it was pleasant. I shall go again tomorrow.
    ilv_caer: Do not tell Elowen that I am happy with that. I am not. But it is better than nothing.
  else
    ilv_caer: My wife is at the Glade, and my daughter's arm is fading. There is nothing wrong with me at all. I wish it were the other way round.
  if party elowen and !ilv_caer_ring
    set ilv_caer_ring
    ilv_caer: Elowen. Hold out your hand. No, the one you draw the bow with.
    elowen: Father, I have a thumb-ring.
    ilv_caer: You have the one I made when you were a hundred and forty. It is too small, and you were too proud to tell me. I measured your glove while you slept. Take this one.
    give thw_ashbough_ring
    elowen: ... It fits. You measured my glove.
    ilv_caer: I cannot mend your arm, Elowen. The ring is heart-oak. Do not get it wet.

[npc ilv_maelis_home]
name = Maelis Ashbough
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  ilv_maelis_home: Lamplighter! Sit down, if you can find a chair. Caer has carved most of them into spoons.
  ilv_maelis_home: I remember everything now. Every morning of that year, when I watched her arm fade. I have been shouting since the day I came home.
  if party elowen
    ilv_maelis_home: Elowen. Show me your arm.
    elowen: Mother, you read it at breakfast.
    ilv_maelis_home: And now it is past noon. Show me.
    * Elowen is two hundred and ten years old. She rolls up her sleeve for her mother.
    ilv_maelis_home: There is one new line. "Went down to the Root." Hm. You might have written to tell us.

[npc ilv_ysane]
name = Choir-Mistress Ysane
sprite = char.sylvar_f
face = face.folk.sylvar_f.0
script:
  if q.ilv_verse == 100
    if ilv_verse_wenna
      ilv_ysane: Wenna stood up in front of the whole choir, bright red, and sang it. She was flat on the second line, and nobody laughed. I am very proud of her.
    else
      ilv_ysane: All of us opened the jar together, with Wenna in the middle. Each of us felt a little of the shame, so it was not so bad for her. And now all nine of us know the verse. We should have done it that way from the start.
    end
  if has thw_jar_verse
    if q.ilv_verse < 20
      quest ilv_verse 20
    ilv_ysane: That is the healer's writing on the label. So this is Wenna's jar. Let me tell you what is in it before you take it to her.
    ilv_ysane: At midsummer Wenna sang the ninth verse in front of the whole city for the first time. She is sixty, which is very young. She forgot the words, just for a moment. Then she found them again and finished. Nobody minded except Wenna.
    ilv_ysane: But she minded so much that she walked to the Glade and had the memory of that night taken out. The verse was part of that memory. She was its only keeper, so when she lost it, everyone who ever sang it lost it too.
    ilv_ysane: If you give it back to her alone, she gets the verse and the worst night of her life with it. And she will know that the song was lost because of her. Give the jar to me instead. I will open it with the whole choir around her, and we will all share it.
    choice
      "Share it. Nobody should carry that alone."
        take thw_jar_verse
        add thw_jars_returned 1
        set ilv_verse_sung
        scene walk ilv_wenna 8,2
        scene stand ilv_singer_a 6,2
        scene stand ilv_singer_b 10,2
        scene stand ilv_singer_c 8,3
        * Ysane calls the choir in, and they stand round Wenna.
        scene lights 6,2 5x1
        * When the jar is opened, the light spreads out and goes into all of them.
        * Wenna turns red, and so does everyone else, a little. Then somebody starts to sing, and they all know it: "Nine for the name that the leaves will keep, / written in waking and read in sleep."
        ilv_ysane: There. That was not so bad, shared between nine. Take this, from the choir. And if you pass through Mosswater, tell their pennywhistle player that the ninth verse is back.
        give ring_wit
        rep wardens 5
        xp 600
        quest ilv_verse 100
        scene leave ilv_singer_a ilv_singer_b ilv_singer_c
      "It's hers. She should decide. I'll take it to her."
        ilv_ysane: Hm. Perhaps I fuss over her too much. Go on, then. She is by the wall, pretending to sweep.
    end
  ilv_ysane: You came to hear the choir, but I must send you away. We are not singing "The Nine Oaks" at present. A verse is missing.
  ilv_ysane: Each singer in the choir is the keeper of one verse. The ninth was Wenna's. She went to the healer in the Glade at midsummer and came back quite calm. Since then nobody anywhere can remember the ninth verse.
  if q.ilv_verse == 0
    choice
      "If the healer has it, it's in a jar. I'll look."
        ilv_ysane: Thank you. Look for a small jar with Wenna's name on it. She did a small thing wrong, and she was far too ashamed of it.
        quest ilv_verse 10
      "Everyone's forgetting things this year. Even songs."
        ilv_ysane: Yes, and I am tired of it. Will you look for the verse?
        quest ilv_verse 10
      "I can't help with that."
        ilv_ysane: No. Well. I do not know how to help either, and I am the choir-mistress.

[npc ilv_singer_a]
name = Chorister
sprite = char.sylvar_m
face = face.folk.sylvar_m.1
script:
  * He is humming.

[npc ilv_singer_b]
name = Chorister
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  * She is humming.

[npc ilv_singer_c]
name = Chorister
sprite = char.sylvar_m
face = face.folk.sylvar_m.4
script:
  * He is humming.

[npc ilv_wenna]
name = Wenna
sprite = char.sylvar_f
face = face.folk.sylvar_f.3
script:
  if q.ilv_verse == 100
    if ilv_verse_wenna
      ilv_wenna: I have it back! The verse, and the night I forgot it too. I sang it for the choir, and I went flat, and it was *all right*. I wish someone had told me that at midsummer.
    else
      ilv_wenna: They all took a share of it. Even Ysane went pink! I did not know she could. I am so glad I did not have to do it alone.
    end
  if has thw_jar_verse
    if q.ilv_verse < 20
      quest ilv_verse 20
    * The young singer sees the jar and stops sweeping. She takes one step toward it, and then two steps back.
    ilv_wenna: That is mine. I do not know what is in it. I only know that I walked a day to be rid of it. Since I came home there is a verse missing from the song, and everybody is being very careful not to look at me.
    choice
      "It's the verse, and the night you lost it. You can't have one without the other. Your choice."
        ilv_wenna: Then I want it. Give it to me quickly, please, before I think.
        scene fly light hero ilv_wenna
        * She pulls out the stopper before she can change her mind. The light goes into her. She shuts her eyes tight and says "oh no, oh *no*," very quietly.
        * Then she opens her eyes and sings, alone and a little flat: "Nine for the name that the leaves will keep, / written in waking and read in sleep."
        ilv_wenna: There. It is back. And I remember that night again, too. It was awful! But thank you. Please take this. It was my grandmother's, and she never forgot a word, so perhaps it is lucky.
        take thw_jar_verse
        add thw_jars_returned 1
        set ilv_verse_sung
        set ilv_verse_wenna
        give ring_wit
        give seed_will
        xp 600
        quest ilv_verse 100
      "Not yet. Let me speak to Ysane."
        ilv_wenna: She will want to make it easy for me. She always does. I am not sure I deserve it.
    end
  ilv_wenna: I am just sweeping. I sweep a lot now. Nobody asks me questions while I am sweeping.

[npc ilv_crow]
name = A Crow
sprite = char.crow
face = face.folk.crow.0
script:
  * The crow has a silver letter in its beak, torn from a sign. It looks at you, swallows the letter, and says quite clearly: "Aur."

# ----------------------------------------------------------------------
# The Warden Post
# ----------------------------------------------------------------------

[npc ilv_faelar]
name = Warden-Captain Faelar
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.3
script:
  if q.mq02 < 40
    ilv_faelar: I am Warden-Captain Faelar. If you have business with the wardens, see the Reeve first.
    end
  if q.thw_patrol == 30
    scene put brooch 5,3
    * You put the three leaf-brooches on the captain's table. He looks at them for a while and does not touch them.
    ilv_faelar: Bren. Oriel. Hask. These are theirs. And you say they are alive.
    ilv_faelar: It is called briar-sleep. A man in my grandmother's patrol slept like that for sixty years, and then he woke and asked for his supper. I will go to the Glade tonight with stretchers and bring them home.
    if thw_tamsel_chose
      ilv_faelar: Tamsel came and told me everything. I have taken his brooch away for a season, and I have asked him to lead the stretcher party. He will help to carry them home. I think that is what he wants.
    else
      ilv_faelar: I made Tamsel tell me, and he has not spoken to me since. I do not blame him. But three wardens I thought were dead are alive. I would do it again.
    ilv_faelar: This is from the Post's armoury, and this is from me.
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
    ilv_faelar: "Tamsel, warden. Where he left them. Asked for. Twice." So that is what he went to the healer for.
    ilv_faelar: He is over there, by the arms-rack. It would be best if he chose to open it himself. But he is a warden, and he owes me a report. I can order him to. I do not want to shame him, but if you tell me to, I will.
    choice
      "Order him. Three wardens may be alive out there."
        ilv_faelar: Tamsel. Come here.
        scene walk ilv_tamsel hero
        scene face ilv_tamsel ilv_faelar
        * The young warden sees the jar and goes pale.
        ilv_faelar: I need your report on the autumn watch, and I need it now. That is an order. I am sorry.
        scene fly light ilv_faelar ilv_tamsel
        * Tamsel's hand shakes so much that the captain has to hold the jar while he opens it. The light goes into him. He stands at attention, with tears running down his face.
        ilv_tamsel: The thorn-nook, sir. North-east corner of the Weeping Glade. It was a Briar Mother. She had Bren before we saw her. Oriel told us to hold. I did not hold, sir. I ran. I heard them calling my name as far as the pool.
        ilv_faelar: Thank you, warden. You may go. ... Lamplighter, you heard him. I cannot leave the city. Will you go?
        take thw_jar_patrol
        add thw_jars_returned 1
        set thw_patrol_known
        quest thw_patrol 20
      "No. I'll give it to him and let him choose."
        ilv_faelar: That is kinder. But please be quick.
    end
  if q.thw_patrol == 20
    ilv_faelar: They are in the thorn-nook, at the north-east corner of the Glade. A Briar Mother is dangerous. Take good weapons, and rest first.
    end
  if q.thw_patrol == 10
    ilv_faelar: The healer will have Tamsel's memory in a jar. If you find it, bring it here, to him or to me.
    end
  if q.thw_patrol == 100
    if plume_leaf
      ilv_faelar: The Plume is out of the Root, and you have it. I slept well last night, without any tea.
    else
      ilv_faelar: Bren woke this morning. She asked if it was still autumn. Three of my wardens are home, thanks to you.
    end
  if q.mq02 >= 70
    ilv_faelar: I know the way to the Root again. It came back to me on the stair, with my hands full. I dropped the soup.
  else
    ilv_faelar: You came. Good. The Moving Paths are south-west of here. Most of the creatures there are not evil, but they no longer know who is a friend.
  if !ilv_faelar_gift
    ilv_faelar: Take these. It is not much.
    set ilv_faelar_gift
    give draught 3
    give antidote 2
    give smelling_salts
  ilv_faelar: Now, I have something to ask. Last autumn I sent out four wardens. Only Tamsel came back, half mad with fear, and he could not say where the others were. Then he went to the healer, twice. Now he is calm. He still cannot say, and he does not mind.
  ilv_faelar: If the healer has his memory, I want it back. There are three wardens missing. You do not have to search for it. But if you see it, please bring it to me.
  choice
    "If it's there, I'll bring it."
      ilv_faelar: Thank you. I will owe you for that, and I will not forget it. I have written it down.
      quest thw_patrol 10
    "She stole your memory. Tamsel gave his away. That's not the same, Captain."
      ilv_faelar: No. But I cannot be angry with him. I went to her too, and I know how well I slept afterwards. Please look for it.
      quest thw_patrol 10
    "I've enough to carry."
      ilv_faelar: I understand. If you change your mind, come back.

[npc ilv_tamsel]
name = Warden Tamsel
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.4
script:
  if q.thw_patrol == 100
    if thw_tamsel_chose
      ilv_tamsel: I helped to carry Oriel up the stair. She woke at the top and said, "You are late, Tamsel. But you came." I do not think she has forgiven me yet.
    else
      ilv_tamsel: They are alive, and I am glad. I think I would have opened the jar myself, if anyone had asked me. Now I will never know.
    end
  if q.thw_patrol >= 20
    if thw_tamsel_chose
      ilv_tamsel: They are at the north-east corner of the Glade. I want to come with you, but the captain has forbidden it. He is right. I would only do something stupid. Please hurry.
    else
      ilv_tamsel: I made my report. I have nothing to add.
    end
  if has thw_jar_patrol
    if q.thw_patrol == 0
      quest thw_patrol 10
    * The young warden looks at the jar. He knows his own name on the label, but he does not know what is inside.
    ilv_tamsel: "Where he left them." The label says I went twice. I must have wanted very much to be rid of it. Did the captain tell you that I am brave now? I volunteer for everything. It does not feel right. It does not feel like me.
    if party corwin
      corwin: Lad, I left a village once when I should have stayed. I was under orders, but that doesn't help. Open the jar. I'll sit with you.
    choice
      "Three wardens might still be alive. Only you know where."
        ilv_tamsel: Then I must know it. Stand back, please. I think I am going to be sick.
        scene fly light hero ilv_tamsel
        * He opens the jar. The light goes into him. He bends over and holds on to the arms-rack with both hands, breathing hard.
        ilv_tamsel: The thorn-nook. It is at the north-east corner of the Weeping Glade. There was a Briar Mother. Oriel told us to hold, and I ran. I heard them calling my name as far as the pool.
        ilv_tamsel: I must tell the captain. No, do not come with me. I have to do this by myself.
        scene walk ilv_tamsel ilv_faelar
        scene face ilv_tamsel ilv_faelar
        take thw_jar_patrol
        add thw_jars_returned 1
        set thw_patrol_known
        set thw_tamsel_chose
        quest thw_patrol 20
        xp 300
      "It's yours to open or not. I won't push."
        ilv_tamsel: Thank you. Part of me wishes you had pushed. Let me think about it, and ask me again.
    end
  ilv_tamsel: I am Warden Tamsel. I have the south watch tonight and the north watch tomorrow. I asked for both. I am not afraid of anything these days.

[npc ilv_ash]
name = Ash, Warden-Novice
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  ilv_ash: I have shot forty arrows at that post this morning and hit it twice. Last year I could hit a hazelnut at sixty paces. My arm says "learned the long draw", here. So I know that I learned it, but I have forgotten *how*.
  if party elowen
    elowen: Put your feet apart. Further. You are leaning back, so lean forward a little. Now breathe out, and let go.
    scene face ilv_ash 7,10
    scene fly arrow ilv_ash 7,10 stays
    * It hits the middle of the post.
    ilv_ash: ... Would you write that down for me?
    elowen: I will carve it on the post. Guests are asked not to carve, but I live here.
  elif party corwin
    corwin: Your elbow's sticking out. I don't know bows, but that can't be right.

# ----------------------------------------------------------------------
# The scribes' bough
# ----------------------------------------------------------------------

[npc ilv_fennel]
name = Fennel
sprite = char.sylvar_m
face = face.folk.sylvar_m.4
script:
  ilv_fennel: This is the moth garden. We grow night-phlox, honeywort and pale stock. The flowers open at dusk, and they smell of whatever you loved most when you were small. I smell my mother's bread. I cannot remember her face any more, but I still have that.
  if party brakka
    brakka: Smells of hot iron and my gran's pipe! ... Don't look at me. There's something in my eye. It's the pollen!

[npc ilv_rowan]
name = Elder Rowan
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  * An old Sylvar woman sits with her sleeve rolled up to the shoulder, reading her arm aloud: "...in my three hundred and sixth year the frost took the south orchard, and I was secretly glad, because I never liked plums..."
  ilv_rowan: Do not mind me. I am reading my life while it is still there. I start at the shoulder and go down, and each day there is a little less. A scribe comes and sits behind me and writes it down. She thinks I cannot hear her pen.
  if q.ilv_ink == 100
    ilv_rowan: She has copied all of me now, even the plums. I asked to see it. It is only bark-paper, but it is much better than nothing.

[npc ilv_linnet]
name = Linnet
sprite = char.scholar
face = face.folk.scholar.5
script:
  if q.ilv_ink == 100
    if ilv_ink_official
      ilv_linnet: I have copied the Reeve's arm, from shoulder to elbow. It took nine days, and the Clerk held the lamp. At the end she read it and said, "What a sensible woman. I should like to have met her." I had to go outside.
    else
      ilv_linnet: I have finished Elder Rowan, and Bracken, and the two sisters. I keep the copies under the floor. If the Clerk asks, I am writing a book about herbs.
    end
  if q.ilv_ink == 10
    if has ink_vial 3
      ilv_linnet: Three! That will last me a month. Give them here, before I get scared and change my mind.
      take ink_vial 3
      if ilv_ink_official
        ilv_linnet: And the Clerk says... he says I am to bring my best pen to the Hall and copy *the Reeve's* arm. I thought he would put me in prison!
        ilv_linnet: I have been hiding for six weeks, and all the time he wanted to help. Take this. I was saving it to pay the fine.
        give seed_ink
        gold 300
        rep wardens 5
      else
        ilv_linnet: And you said nothing to the Hall? Good. Then I can go on working. Take this. I find all sorts of things in old bark.
        give seed_ink
        give ink_flask
      xp 450
      quest ilv_ink 100
    else
      ilv_linnet: I need three vials of ink. The Simple-House sells it, but Yarrow has begun to notice how much I buy.
    end
  ilv_linnet: Shut the door. Did the Clerk send you? No. You are the one nobody can read. Good. Then I can tell you, and nobody will read it on you later.
  ilv_linnet: I am copying people's arms onto bark-paper, every line, before they fade. I sit behind Elder Rowan in the moth garden while she reads hers aloud. It is forbidden. The law says "A life is written once."
  ilv_linnet: But when they made that law, nobody's arm ever faded. And now I am out of ink.
  if party saffi
    saffi: You're making copies and keeping them somewhere safe! That's what *libraries* are for. I'm helping. Only, leave wider margins, you'll want room for corrections.
    ilv_linnet: I like her. Is she always like this?
  choice
    "I'll find you ink. Three vials?"
      ilv_linnet: Yes, three. And do not tell Corriel. He is a kind man, but he would have to stop me.
      quest ilv_ink 10
    "Shouldn't the Clerk know? He might surprise you."
      ilv_linnet: He might. Or he might lock me up. Bring me the ink, or tell him. I cannot stop you.
      quest ilv_ink 10
    "This isn't my affair."
      ilv_linnet: That is what everyone says. So nobody else is doing it.

[npc ilv_orrin]
name = Old Orrin
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if q.ilv_arm == 100
    if ilv_arm_truth
      ilv_orrin: Edric. I say his name every day now. I had a brother, and I sent him away. I was right, and I am still sorry. Thank you for telling me the truth.
    else
      ilv_orrin: I had two great days: my oath, and my Liriel. It was a good life. I feel sure there were three, though. Never mind. I am old, and I must have counted wrong.
    end
  if q.ilv_arm == 20
    ilv_orrin: You found them. I can see it in your face. Sit down and tell me what they say. I am ready.
    * You tell him about the first one, under the warden bough. It was the day he swore to be a warden. He was two hundred and twelve, and so proud that he cut the letters crooked.
    ilv_orrin: Yes. Yes! My hand shook. Faelar's grandfather said, "Steady, Orrin."
    * You tell him about the second one, behind the roof of the Bough-Hall: "Liriel said yes."
    ilv_orrin: She did! She said, "Yes, and get down from there before you fall." Ha! I can hear her voice again. Go on. There was a third.
    * The third carving is in the moth garden. It is small and cut deep: "THIS DAY I CAST OUT MY BROTHER EDRIC, WHO SOLD HEART-OAK TO THE AXE-MEN. I WAS RIGHT. I HAVE NOT FORGIVEN MYSELF."
    if party elowen
      elowen: {wren}. We Sylvar cannot lie about what is written on our arms. But his arm is bare, and he is asking *you*. Think about what you want to tell him.
    choice
      "Tell him all of it."
        set ilv_arm_truth
        * You read him the third. He listens with his head down, turning a ring round and round on his finger.
        ilv_orrin: Edric. I had a brother. I had forgotten him, and I had forgotten that I sent him away. I thought I had always been a gentle man.
        ilv_orrin: He must be dead by now. We do not live long away from the oaks. No, do not be sorry. It is my life, and I want all of it. Here, take this ring. It was his. I had kept it, and I did not know whose it was.
        give ring_guard
      "Leave out the third. Tell him there were only two, and a gentle life."
        * You tell him there were only two. It is a lie, and he believes you.
        ilv_orrin: Only two? I had thought... well. Two good days. Many people have fewer. Thank you. Take this ring for your trouble. I cannot remember where I got it.
        give ring_guard
    xp 500
    rep wardens 3
    quest ilv_arm 100
    end
  if q.ilv_arm == 10
    ilv_orrin: One is at the south end of the warden bough. One is behind the high roof of the Hall. One is in the moth garden, by the great trunk. Make a rubbing of the wood, and the letters will come up. I cut deep.
    end
  ilv_orrin: Come in, come in. Forgive me if I do not get up. I am six hundred and ninety, and I have forgotten most of it.
  * He holds out his arm. It is bare from wrist to shoulder.
  ilv_orrin: It is all gone. I was one of the first. But I will tell you a secret. I never quite trusted my arm, because an arm can be cut off. So I carved the three most important days of my life into the city. It is strictly forbidden!
  ilv_orrin: I cannot walk so far now, and my eyes are poor. Please find my three days, and come and tell me what they say.
  choice
    "I'll find them."
      ilv_orrin: Bless you! Tell me everything, whatever it is. I do not remember what they say.
      quest ilv_arm 10
      run ilv_rub_check
    "You carved up a heart-oak? At your age?"
      ilv_orrin: I was much younger, and I enjoyed it very much. Will you look for them?
      quest ilv_arm 10
      run ilv_rub_check
    "Perhaps later."
      ilv_orrin: Later. Yes. But do not wait too long. I am old.

[script ilv_rub_vow]
script:
  * You make a rubbing of the old wood at the end of the bough. Crooked letters come up:
  * "THIS DAY I, ORRIN, SWORE THE WATCH. I AM TWO HUNDRED AND TWELVE. I SHALL NEVER BE AFRAID AGAIN." Below, someone else has written neatly: "Steady, Orrin."
  set ilv_rub_1
  run ilv_rub_check

[script ilv_rub_wedding]
script:
  * You make a rubbing behind the roof of the Hall, where nobody on the platform can see. The letters were cut in a hurry:
  * "LIRIEL SAID YES." Below it is a small heart-shaped leaf, and below that: "GET DOWN."
  set ilv_rub_2
  run ilv_rub_check

[script ilv_rub_brother]
script:
  * You make a rubbing low on the great trunk at the edge of the garden. The letters are small and cut very deep:
  * "THIS DAY I CAST OUT MY BROTHER EDRIC, WHO SOLD HEART-OAK TO THE AXE-MEN. I WAS RIGHT. I HAVE NOT FORGIVEN MYSELF."
  if party corwin
    corwin: Hm. He cut that deep.
  set ilv_rub_3
  run ilv_rub_check

[script ilv_rub_check]
script:
  if ilv_rub_1 and ilv_rub_2 and ilv_rub_3 and q.ilv_arm == 10
    * That was the last of Orrin's three days.
    quest ilv_arm 20
  elif q.ilv_arm == 0
    * Someone carved this long ago, where the Reeve would not see it.

# ----------------------------------------------------------------------
# Shops and the inn
# ----------------------------------------------------------------------

[npc ilv_innkeeper]
name = Bramwen
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  ilv_innkeeper: Welcome to the Hanging Rest. The beds hang from the bough, so they swing when it is windy. Humans get sick. I keep a bucket ready.
  choice
    "A bed for the night."
      inn 25
    "What are people talking about?"
      if jars_smashed
        ilv_innkeeper: Sad things. Everyone has their bad memories back, and the whole city is in mourning. But my neighbours are more like themselves than they have been all year. I have run out of the strong mead twice.
      elif jars_kept
        ilv_innkeeper: The healer is gone, and her jars are shut in a cellar. The people she helped have not got their memories back. Half my regulars just sit and smile. They tip well.
      elif elowen_joined
        ilv_innkeeper: Ashbough's daughter has gone with a lamplighter to see the healer. People hope you can bring the others home. They do not like to say it out loud.
      else
        ilv_innkeeper: Bracken, who sleeps in the end bed, says he has not paid me. I do not remember that he owes me anything. But he insists, so I take his money to keep him happy.
    "Nothing, thank you."

[npc ilv_korrik]
name = Korrik Tallystone
sprite = char.dvarrin_m
face = face.folk.dvarrin_m.4
script:
  ilv_korrik: Korrik Tallystone, Graven Guild, hinges and fittings. I came to get paid for nine hundred bronze hinges. The buyer had the order written on his arm, and now there's nothing there. He's not cheating me. He's really *sorry*. He just doesn't know he bought them.
  ilv_korrik: How do I make a man pay a debt he can't remember? I've got my half on a stone tag. His half was on his skin. At home we say ink runs and stone stays. It looks like skin runs too.
  if party brakka
    brakka: Tallystone! You pebble-counter! Does my uncle know you're trading outside the mountain?
    ilv_korrik: Brakka Ironvow. Does your uncle know you're *out* of the mountain?
    brakka: HA! He does now! I told him by catapult! Listen. Is your tag stamped and witnessed? Then he still owes you. Carve it on his front door. He'll remember that!
    ilv_korrik: ... That's good law. I hate it when you're right.
  elif plume_leaf
    ilv_korrik: The Clerk paid me out of the Hall's money. All he had to go on was my tag. He said, "We trust you more than our own memory." That's a decent man.

[npc ilv_old_warden]
name = Old Warden Gorse
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  ilv_old_warden: I was at the Root once. I did not go down. Only captains and Reeves may do that. I guarded the entrance while Aelin went in. She came up three days later with white in her hair, and said the King had called her "sapling".
  ilv_old_warden: They say the Hollow King is dead. His oak is dead, that is true. It has had no leaves for two thousand years. But he is still down there, and he still talks. So be polite.
  if thw_king_done
    ilv_old_warden: You have been down there. I can tell. And he could not read you! Ha! I should have liked to see his face.

[npc ilv_hazel]
name = Hazel
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  ilv_hazel: I sell bows, and what goes with them. I ask the tree before I cut a branch, and I give every bow a name. I write the names on tags now, so I do not forget them. The Dvarrin do that too. Do not tell them.
  if party elowen
    ilv_hazel: Ashbough, your bow needs new writing on its limbs. It is fading, like your arm. Bring it to me when this is over. I made it, so I will mend it for nothing.
    elowen: Thank you, Hazel. When this is over, I will.
  choice
    "Let me see your bows."
      shop ilv_bows
    "Do you sell to humans?"
      ilv_hazel: I sell to anyone who will look after a bow. Ours may shoot a little to the left for you. You will get used to it.
    "Another time."

[npc ilv_yarrow]
name = Yarrow
sprite = char.sylvar_f
face = face.folk.sylvar_f.4
script:
  if jars_smashed
    ilv_yarrow: I am selling a lot of willow-bark and sleeping-draught. People have their memories back, and it hurts. My remedies make it hurt a little less. They do not take it away, and I tell people so.
  elif q.mq02 >= 40
    ilv_yarrow: Half my customers go to the healer in the Glade now. Mine used to come back a week later with the same pain. Hers never come back at all. That worries me.
  else
    ilv_yarrow: I have herbs, salves, and ink for the scribes. I have nothing for the Fading. I tell everyone that first, so that they do not get their hopes up.
  choice
    "Show me your remedies."
      shop ilv_simples
    "What should a healer do for people?"
      ilv_yarrow: Set the bone, and tell them to rest it. They never rest it. I have set bones for four hundred years, and I never cured a broken arm by cutting it off.
    "Nothing today."

[npc ilv_guard_a]
name = Hall-Guard
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  if q.mq02 == 20
    ilv_guard_a: The Reeve is receiving visitors. Go in and walk up the carpet, and she will see you.
  else
    ilv_guard_a: This is the Bough-Hall. It is inside the oldest oak. The tree was already hollow when we came here. Someone else lived here before us, long ago.

[npc ilv_guard_b]
name = Hall-Guard
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.1
script:
  ilv_guard_b: I ask every visitor, "Who climbs to the Reeve?" You say your name, and I say, "Be read and enter." But nobody can read you. So, just enter, I suppose.
