# Quire 2: What the Leaves Remember. The main quest of the Thornwald. Writer: thorn.

[quest mq02]
name = What the Leaves Remember
past = In the Thornwald you met Elowen. You stopped Mother Lacuna, who was taking people's memories, and won the Plume of Leaf.
kind = main
region = The Thornwald
level = 10
stage 10 = The people of Mosswater say the Thornwald has closed. Ask in the hamlet what that means. Then take the Greenway, the forest path at the north end of Mosswater.
stage 20 = Elowen Ashbough, a Thornwarden, has brought you to Ilvanwy, the Bough-City. Go and see the Reeve of Leaves in the Bough-Hall, north across the bridges from the landing.
stage 40 = The wardens have forgotten the way to the Hollow King's Root. A healer in the Weeping Glade took it from them. The only way to the Glade now is through the Moving Paths, south-west of Ilvanwy.
stage 50 = You have come through the Moving Paths to the Weeping Glade. The healer's cottage is at the north end. Elowen's mother is inside.
stage 60 = Mother Lacuna has gone down to the cellar under her cottage. Follow her down the cellar stair.
stage 70 = You know the way to the Hollow King's Root again. The dead heart-oak stands in the deep wood north-west of Ilvanwy. Go down into it and ask for the Plume of Leaf.

[item plume_leaf_item]
name = The Plume of Leaf
kind = key
price = 0
desc = A green feather from the First Pen, warm in the hand. It makes things grow again.

[item thw_jar_way]
name = Jar: "The way to the Root"
kind = key
price = 0
desc = A closed jar with a small light in it. The label says: "Faelar, Capt. The way to the Root. NOT ASKED FOR. For the gentleman."

[item thw_kingswood]
name = Kingswood Knot
kind = charm
res = 8
mag = 4
resist = leaf
price = 0
desc = A piece of heart-oak from the Hollow King's crown. Resistance +8, Magic +4, and it protects against leaf magic.

[npc thw_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  thw_elowen: I am here. Walk on.

# ----------------------------------------------------------------------
# Mosswater: the Quire opens
# ----------------------------------------------------------------------

[script msw_arrive]
script:
  if has_writ and q.mq02 == 0
    title "Chapter Two" "What the Leaves Remember"
    if chapter < 2
      set chapter 2
    * Mosswater is a hamlet of forty houses by a stream. Behind it stands the Thornwald, dark and very quiet.
    * The market stalls on the green are empty. A loaded cart stands there with no horse. The people keep looking at the forest.
    if party corwin
      corwin: I've seen towns wait like this. Usually there's an army coming.
    if party saffi
      saffi: That's odd. The Sylvar have come to trade here every market day for four hundred years. Today there isn't a single one. I don't like it.
    if party brakka
      brakka: A forest that shuts its doors! HA! My uncle did that with a whole mountain!
    quest mq02 10
    set msw_seen
  elif !msw_seen
    * This is Mosswater, at the edge of the Thornwald. The market stalls are empty, and the forest is very quiet.
    set msw_seen

[script msw_arrow_scene]
script:
  if !has_writ
    * An arrow flies past your ear and hits the path one step in front of you. It has grey feathers.
    "A voice in the leaves": The Thornwald is closed. Go home, humans.
    * You look for the archer, but you see only trees.
    "A voice in the leaves": We open to a royal writ, and to nothing else. Have you one? No. Then go home.
    end
  * An arrow flies past your ear and hits the path one step in front of you. It has grey feathers.
  "A voice in the leaves": That is the border. Stay on your side of it.
  if party corwin
    corwin: That's a warning shot. If they'd wanted to hit us, they would have.
  choice
    "We mean no harm. We carry a writ from the Princess of Caldermark."
      "A voice in the leaves": Then hold it up, and stand still. I am reading it from here, and my bow is ready.
    "You missed."
      "A voice in the leaves": I did not. I hit exactly what I aimed at. Now show me what you have in your bag. Slowly.
    "Come down and say that."
      "A voice in the leaves": I am coming. Keep your hands where I can see them.
  * A Sylvar woman steps out from between the trees. She is tall, in a grey cloak, with a bow in her hand. Her left sleeve is laced tight down to the wrist.
  * She takes the Royal Writ, reads it, and turns it over to check the back.
  thw_elowen: "Open every border." Your princess is very sure of herself. I am Elowen Ashbough, of the Thornwardens. I guard this border.
  thw_elowen: You will want to know why the wood is closed. It is because we are ashamed.
  if party saffi
    saffi: Ashamed of what? Nobody tells us anything! Please. I'll just keep asking until you do.
    thw_elowen: You are very loud, and very young. Very well.
  thw_elowen: We are forgetting things. The lives of the Sylvar are written on our skin. Now the lines are fading, and when a line goes, we forget what it said.
  * She unlaces her sleeve. Fine green-black writing runs down her arm from the shoulder, two hundred years of it. At the elbow it gets thin. Below the elbow the skin is bare.
  thw_elowen: A year ago the writing reached my wrist. I do not know what it said there. I have forgotten that part of my life.
  thw_elowen: The elders have lost much more. They stand in the market and cannot read their own arms. So the Reeve, who rules us, closed the wood. She did not want humans to see us like this.
  choice
    "You don't have to carry that alone."
      thw_elowen: That is kind. Thank you. I will try to remember that you said it.
    "Where I'm from, whole people vanish. With you, it's one line at a time."
      thw_elowen: Then it is happening to all of us. I did not know that.
    "It isn't your fault. Someone is erasing you. We came to stop them."
      thw_elowen: You make it sound easy. I would like to believe you.
  * Now she looks at you properly. The Sylvar can read people, and she starts at your wrist and goes up your arm. Then she stops and starts again.
  thw_elowen: There is no writing on you.
  thw_elowen: I can always read something on humans too, only faintly. On you there is nothing at all. Nothing to read, and nothing that could fade.
  if party corwin
    corwin: The Archmagister called it Unwritten. Her explanation took a lot longer.
  thw_elowen: {wren}, you had better see the Reeve, while she is still well enough. Walk exactly where I walk. After the first mile, the paths here move.
  * She pulls the arrow out of the path, wipes it, and puts it back. She does not have many left.
  * You follow her in under the trees. Behind you, the sounds of Mosswater stop. Ahead, glowing lantern-moths fly up and light the way.
  if party brakka
    brakka: Trees. More trees. Another tree behind the trees. Somebody tell me when there's a WALL!
  * You walk for half a day, and some of the paths change behind you. At last the trees are as wide as houses. Elowen puts her hand on a root, and it turns into a stair.
  set thw_path_open
  quest mq02 20
  time 300
  warp ilv_city A

# ----------------------------------------------------------------------
# Ilvanwy
# ----------------------------------------------------------------------

[script ilv_arrive]
script:
  if !ilv_seen
    set ilv_seen
    * Ilvanwy, the Bough-City. It is built high up in nine giant heart-oaks, with bridges of woven roots between them. The houses grow out of the branches. Lantern-moths fly everywhere.
    * It is beautiful, and much too quiet. Everywhere the Sylvar stand together with their sleeves rolled up, reading their arms to each other in low voices.
    if q.mq02 == 20
      thw_elowen: The Bough-Hall is north, over two bridges, where the roof is highest. The Reeve is there most of the day. I will meet you beside her chair.
      thw_elowen: If she says something wrong, do not correct her. Please.
    if party saffi
      saffi: They didn't build it, they grew it! The whole city! I could write three books about this place. Give me a moment, please.
    if party corwin
      corwin: No walls, no gate, and only one stair. You could defend this place with six archers.

[script ilv_audience]
script:
  * The Bough-Hall is inside the oldest oak. At the far end sits a very old Sylvar woman. The writing on her skin goes past her shoulders and up her neck to her chin.
  * Elowen stands on the left of the chair. On the right is a broad warden with a captain's badge. He is looking at the floor.
  ilv_aelin: Welcome to Ilvanwy, young human. I am Aelin Thistledown, Reeve of Leaves. It is a long time since a lamplighter came to us. Come closer, so that I can read you.
  * You step forward. She looks at your wrist and up your arm. Like Elowen, she finds nothing. She looks almost glad.
  ilv_aelin: Nothing at all. How restful. Everyone who comes to me now has lines missing, and I have to pretend I do not see it. With you, I can just look at your face.
  choice
    "I'm told it's a good face for lighting lamps by."
      ilv_aelin: It is an honest face. I like it.
    "Reeve, the Princess of Caldermark sent us. We need the Plume of Leaf, before the Redactors find it."
      ilv_aelin: You come straight to the point. Good.
    "Your people are being erased. I've seen who does it."
      ilv_aelin: Then you know more than I do, and I am eight hundred years old.
  ilv_corriel: Reeve, this is about the Plume. I told you this morning.
  ilv_aelin: Did you? Yes. The Plume of Leaf. It is a magic feather. The goddess Ylfe gave it to us to guard when the world was new. It lies in the Hollow King's Root, deep under the oldest oak in the wood.
  ilv_aelin: I went down there on the day I became Reeve. Every Reeve must do it. The King looks at you, and he decides. It was... there was a turning by a stone, and the smell of...
  * She turns her arm to the light to read it. From her wrist to above her elbow there is nothing. She feels along the bare skin with her fingers.
  ilv_aelin: It was here. It was written here.
  * Nobody says anything. Then her face clears. She looks up at you and smiles.
  ilv_aelin: Welcome to Ilvanwy, young human. I am Aelin Thistledown, Reeve of Leaves. It is a long time since a lamplighter came to us.
  if party saffi
    saffi: She...
    thw_elowen: Yes.
    saffi: But she just...
    thw_elowen: Yes. We stopped correcting her in the autumn. It only made her sad, and then she forgot again.
  elif party corwin
    corwin: Say hello to the lady, lamplighter. Again.
  choice
    "Thank you, Reeve. I'm glad to be here."
      ilv_aelin: What good manners. Corriel, has this child had anything to eat?
    "We've met. It went well. You liked my face."
      ilv_aelin: Did I? Well, I still do. Corriel, you might have told me.
      ilv_corriel: Yes, Reeve.
    "You've said that. Reeve, you're forgetting as you speak. Who knows the way to the Root?"
      * The clerk closes his eyes. The Reeve looks at you for a long moment. For now, her eyes are quite clear.
      ilv_aelin: Ah. Am I? Thank you. Nobody else will tell me, because they are too fond of me. Ask Faelar. He knows the way. I made him swear to keep it.
  * The captain on her right has not moved until now. He steps forward slowly.
  ilv_faelar: I am Faelar, Warden-Captain. I used to know the way. My oath is still on my arm, here: "to keep the way to the Root, and to keep it shut." But the way itself is gone.
  ilv_faelar: And my arm is not fading there. Look. The writing above it and below it is whole. Only that one line has been taken out.
  if party saffi
    saffi: Then it isn't the Fading! The Fading starts at the wrist and goes up. This is one line from the middle. Somebody picked it. Somebody stole it!
  ilv_faelar: In the spring I went to the Weeping Glade, where we mourn our dead. There is a healer there now, a human woman called Mother Lacuna. I could not sleep. Greywatch had asked us for archers, and I had none to send, and I...
  ilv_faelar: She gave me tea and asked me what hurt. I went home and slept well. I remember that I was grateful.
  if party corwin
    corwin: I was at Greywatch, Captain. You weren't the only one who couldn't send help. I don't know if that makes it any better.
    ilv_faelar: It does not. But thank you for telling me.
  thw_elowen: Half the city has been to her. They all say the same thing: "She took away what hurt." They come back happy. Some of them come back and do not know their own houses.
  thw_elowen: My mother went at midsummer. She did not come back at all.
  ilv_aelin: Elowen, child. Is your mother unwell? You should have told me.
  thw_elowen: I did tell you, Reeve. It does not matter.
  * She does not sound angry. She must have had this talk many times.
  ilv_faelar: The road to the Glade used to go straight from our south stair. Since the healer came, no warden can find it. The only way now is through the Moving Paths, and they do not let everyone pass. Mostly they let in people who are hurt.
  ilv_faelar: I have sent three patrols to bring our people home. Two came back and had forgotten why they went. The third has not come back.
  ilv_aelin: Then we need someone the wood cannot read, and the healer cannot rob. And here you are. Elowen Ashbough.
  thw_elowen: Reeve.
  ilv_aelin: Take the lamplighter to the Glade, and after that to the Root. You know the Paths as well as anyone. And, forgive me, you have already lost so much.
  thw_elowen: That is true. I will go.
  choice
    "Glad to have you. Truly."
      thw_elowen: Thank you. We will have to talk about how you walk. You are very noisy.
    "I light lamps. I'm not used to dark woods. Lead on."
      thw_elowen: Stay close to me. You will get used to it.
    "Can you fight?"
      thw_elowen: I have been a Thornwarden for a hundred and seventy years. Yes.
  join elowen
  set elowen_joined
  * Elowen Ashbough joins the party.
  thw_elowen: One thing, {wren}. When I walked behind you on the Greenway, I looked at my arm. I look at it every hour.
  thw_elowen: The writing had not faded any further. It has faded a little every day for a year, and today it stopped. I do not know what you are, but I want to stay near you.
  ilv_faelar: Before you go, come to the Warden Post, west across the bridge. I cannot tell you the way, but I can give you supplies. And I have something to ask you.
  * You bow to the Reeve, and she nods. As you walk away, you hear her voice behind you.
  ilv_aelin: Welcome to Ilvanwy, young human. It is a long time since a lamplighter came to us.
  quest mq02 40
  xp 300

# ----------------------------------------------------------------------
# The Moving Paths
# ----------------------------------------------------------------------

[script thw_paths_rub_1]
script:
  * You make a rubbing of the bark. Very old letters come up:
  * "THE GARDENERS OF ASTERANE TAUGHT THESE PATHS TO MOVE, SO THAT GUESTS SHOULD ARRIVE SOONER AND ENEMIES SHOULD NEVER ARRIVE."
  if party saffi
    saffi: That's Asteranean, from the old empire. They trained a whole forest to move! And then the gardeners were gone, and nobody looked after it.
  if !thw_paths_rub_1_done
    set thw_paths_rub_1_done
    xp 150

[script thw_paths_rub_2]
script:
  * There is ghost-text in the moss of a fallen trunk, faint writing from long ago. It is small and careful, like a child's lesson:
  * "LEFT AT THE TREE THAT KNOWS YOU. RIGHT AT THE TREE THAT DOES NOT. IF NONE KNOW YOU, YOU ARE EITHER LOST OR VERY LUCKY."
  if party elowen
    elowen: Every warden learns that rhyme. I never knew who wrote it. It must be two thousand years old.
  if !thw_paths_rub_2_done
    set thw_paths_rub_2_done
    give seed_wit

[script thw_paths_faded]
script:
  * Two grey figures stand on the path with their bows half drawn. They were Thornwardens once. Now they are Faded: their memories are all gone, and there is no writing left on their arms.
  if party elowen
    elowen: It is the second patrol. That is Ilse, and the other is... I knew his name this morning. Ilse! It is Elowen. Lower your bow.
    * The grey warden moves her mouth, but no sound comes out. She raises her bow.
    elowen: She does not know me. {wren}, we have to fight them. Make it quick, please.
  else
    * Their mouths move, but no sound comes out. They raise their bows.
  battle faded_warden faded_warden noflee
  * The grey figures fade away. A warden's leaf-brooch is left lying on the path.
  if party elowen
    elowen: I will take this to the Glade and say her name there. That is how we say goodbye to our dead.
  if party corwin
    corwin: We met soldiers like that at Greywatch. You don't get used to it.
  xp 200

[script thw_paths_stag]
script:
  * The path splits again and again, and leads you back to your own footprints. In the middle stands a huge stag. Its antlers are two briar bushes full of white flowers. Two women made of bark stand beside it.
  if party elowen
    elowen: This is the keeper of the Paths. I had hoped it was asleep. Old one, we are wardens and friends. Let us by.
    * The stag lowers its head to charge.
    elowen: It cannot read my arm, so it does not know me. Then we have to fight. Be ready!
  else
    * The stag lowers its head to charge.
  if party saffi
    saffi: That's a briar stag! They attack anyone who comes too close! I've only seen a drawing, and the drawing was much smaller!
  battle briar_stag dryad dryad noflee
  * The great stag kneels, shakes its head, and walks away into the trees. Behind it there is only one path now.
  * Ahead the trees are thinner. You see sunlight on standing stones, and you hear someone humming.
  xp 350

# ----------------------------------------------------------------------
# The Weeping Glade and the cottage
# ----------------------------------------------------------------------

[script thw_glade_enter]
script:
  if !thw_glade_found
    set thw_glade_found
    * The Weeping Glade. There is a ring of old grey stones and a dark pool. The Sylvar come here to say the names of their dead aloud, so that they are not forgotten.
    * Today nobody is saying names. A dozen people, Sylvar and human, sit on benches by the pool. They are all smiling at the water.
    * At the north end is a cottage with a blue door and smoke in the chimney. Jars stand in the sun along its wall. In each jar there is a small light.
    if party elowen
      elowen: When my grandmother died, we wept here for eleven days. Now look at them. Nobody here remembers anything to weep about.
    if party brakka
      brakka: I don't like it. Everybody's happy and nobody's LOUD. That's not right!
  if q.mq02 == 40
    quest mq02 50

[npc thw_lacuna_home]
name = Mother Lacuna
sprite = char.lacuna
face = face.lacuna
script:
  thw_lacuna_home: Mind the rug, duck, I've only just put it down. I'll be with you in a moment.

[npc thw_maelis]
name = Maelis Ashbough
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    thw_maelis: I asked her to take it. You should know that. I sat in this chair and I asked her.
    thw_maelis: For a year I watched the writing fade from my daughter's arm. Every morning there was a little less, and she was so calm about it. I could not stop it, and I could not bear to watch it any more.
    thw_maelis: So the healer took those mornings away. But then I did not know my daughter at all. Now I remember everything, and it hurts as much as it did before.
    choice
      "She came for you. Through the Paths, through all of it."
        thw_maelis: I know. I am so glad, and it hurts so much. Tell her I am coming home, as soon as I can walk that far.
      "For what it's worth, her fading has slowed."
        thw_maelis: Yes, when she is near you. She told me. Then I ask you, as her mother: please stay near her.
      "You left her to face it alone."
        thw_maelis: Yes, I did. You are right to say it. I will not leave her again.
  elif jars_kept
    thw_maelis: Good day! Have you come for the healer? She has gone out, I think. I am sure she will be back soon.
    thw_maelis: That tall girl who was with you, the serious one with the bow. She looks at me so sadly. I hope someone is kind to her.
    if party elowen
      elowen: Someone is trying to be. Good day to you, mistress.
      * Elowen does not say anything else until you are outside.
  else
    thw_maelis: Good day! Isn't the light lovely in here? I have been watching it on the floor.

[npc thw_patient_bed]
name = Sleeping Warden
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  if jars_smashed
    * The bed is neatly made. On the pillow lie a warden's leaf-brooch and a note: "Gone back to my post. I remember why I left it. I am going anyway."
  else
    * A Thornwarden is asleep with his boots on, smiling. His bow is under the bed, with a jar of jam on top of it.

[script thw_cottage_scene]
script:
  * The cottage smells of bread and beeswax. There are shelves of jars on every wall. Each jar has a soft light in it and a neat label. A kettle is on the fire.
  * A stout woman turns round and wipes her hands. She wears a shawl hung with more jars, and she has a kind face. But she has no shadow. On the floor behind her, where it should be, there is a black hole.
  thw_lacuna_home: Visitors! And me all over flour. Come in, come in, wipe your feet, mind the rug. I'm Mother Lacuna. You came by the Paths, so something must be hurting you, poor lambs. Sit down. I'll pour the tea.
  * A Sylvar woman sits in the chair by the window. She looks very like Elowen. Her sleeves are rolled up, and her whole arm is covered in writing, down to the wrist. She is watching the light on the floor.
  thw_elowen: Mother.
  * The woman looks up and smiles politely, as if she had never seen Elowen before.
  thw_maelis: Good day! Have you come for the healer? She is very good. Something dreadful was upsetting me, I believe, and now I can't think what it was.
  thw_elowen: Mother, it is Elowen.
  thw_maelis: What a pretty name. Is it yours?
  * Elowen stands quite still.
  thw_elowen: Her writing is all there. When she was born, her wedding, the oak she planted. But where am I? She was a hundred and ten when I was born. I should be here, I should be...
  * She gently turns her mother's arm to the light. A little above the elbow some lines are missing, and the skin there is smooth.
  thw_lacuna_home: Oh, don't look at me like that, duck. She *asked* me to. They all ask. I only take the memories that hurt. Look at her! When did you last see a Sylvar smile?
  thw_elowen: That is not my mother smiling. She does not even know who she is.
  thw_lacuna_home: Well, that's a hard thing to say in front of her. Do you know what she wanted me to take? I'll tell you, since you're family. She couldn't bear to *watch you fade*.
  thw_lacuna_home: A whole year of it, a line a day off her own girl's arm. So I took that year away. But I can't take it without taking you too, lovey. It's all joined together. I told her that, and she said: take it.
  if party corwin
    corwin: I've known army surgeons like you. Always cheerful, and a bucket of legs behind the tent.
    thw_lacuna_home: And did the men live, Ser? I expect they did. I expect they hated the surgeon, and lived another forty years.
  if party saffi
    saffi: You can't just pull out a memory! Everything else hangs on it! You know that. You know it and you do it anyway, so you're not a healer at all, you're a...
    thw_lacuna_home: A what, clever-boots? There's something sore in you too, isn't there? A great big house, and nobody at home with you. I could take that away. You'd never miss it.
    saffi: Don't. Don't you dare.
  if party brakka
    brakka: You put memories in JARS? You don't do that! You CARVE them, on something heavy! So nobody can come along with a tea-tray and steal them!
    thw_lacuna_home: Aren't you a noisy one. I expect you were a quiet little girl once, and everybody shouted over you at table.
  choice
    "Give them back. All of them. Please."
      thw_lacuna_home: "Please." What nice manners. No, duck. I promised to *keep* them. I dust them and look after them, and nobody has to feel them any more. Look how they shine.
    "You put them in jars with labels? What do you do with them, spread them on toast?"
      thw_lacuna_home: Ooh, cheeky! No, I *love* them. Every one. Each one is somebody's worst day, and I give it a shelf and a bit of sun.
    "You took a line off Captain Faelar, and he never asked you to. Who told you to?"
      thw_lacuna_home: Now who's been reading my labels? That one was for the gentleman. The Archivist. He has such lovely manners, and my shadow never scared him.
  thw_lacuna_home: But here I am chatting, and you're hurting too, I'm sure. Everyone is. Let me have a look at *you*. Hold still for Mother.
  * She reaches out to your chest, as if to take something out of it. Her fingers close on nothing. She tries again.
  fx dark
  * Behind her, the hole on the floor moves toward you.
  fx light
  thw_lacuna_home: Oh.
  thw_lacuna_home: Oh, there's nothing here to take hold of. You're not empty, duck. I know what empty feels like. It's as if nobody ever wrote you at all.
  thw_lacuna_home: The Archivist will want to hear about you. He's been looking for someone like you for nine years.
  * Elowen has her bow in her hand.
  thw_elowen: You will give me my mother's memory. Then you will give back every jar in this house. Then you will leave my wood.
  thw_lacuna_home: Not in front of my patients, you won't. I've only just got them settled. If you want a fight, come downstairs.
  * She picks up the kettle, steps back into her own shadow, and is gone. Something clicks under the floor. In the corner, a door you took for a cupboard stands open. Behind it a stair goes down to the cellar.
  thw_maelis: Has she gone for more tea? She is so good.
  thw_elowen: {wren}. I am going down there. Please come with me.
  quest mq02 60

[script thw_larder_rub]
script:
  * There is ghost-text on the cellar wall, under the white paint. This writing is not old. It is in the same hand as the labels, but shaky:
  * "MY NAME IS HANNAH LACE. I WAS MIDWIFE AT THORNE BY THE PALE. SIXTY-ONE CHILDREN WERE BORN THERE AND I HELPED WITH EVERY ONE. I AM WRITING THIS DOWN BECAUSE HE SAYS IT WILL STOP HURTING SOON AND I WANT"
  * It stops there. Below, in the same hand, but neat: "Jam: 12 jars. Remember string."
  if party saffi
    saffi: Thorne. There's no Thorne on any map I ever... oh. Oh, no. The whole village must have been erased.
  if !thw_larder_rub_done
    set thw_larder_rub_done
    xp 200

[npc thw_lacuna]
name = Mother Lacuna
sprite = char.lacuna
face = face.lacuna
script:
  * This is the deepest room of the cellar. There are hundreds of jars here, and in each one is somebody's memory: a wedding, a drowning, a slammed door. Mother Lacuna is dusting them and humming.
  thw_lacuna: I knew you'd come down. The cross ones always do. Mind your elbows.
  thw_lacuna: This is the good shelf. That one's about a boy's dog. That one's a burned loaf, would you believe. She was upset about that loaf for thirty years. And that blue one is a whole war. I had to use the big jar.
  thw_lacuna: And every one of them *asked*, except the Captain, and I'm sorry about him. You should have seen their faces when it came out. They were so happy.
  thw_elowen: And afterwards? Did you look at my mother, sitting in the sun? She cannot even say what she is happy about.
  thw_lacuna: I looked at her *before*, lovey, when she was crying. You didn't. You were too busy being brave about your arm.
  * That hurts Elowen. She says nothing, but she does not step back.
  choice
    "You were a midwife once. Hannah. I read the wall."
      * Mother Lacuna stops dusting.
      thw_lacuna: Hannah's in a jar too, duck. Top shelf, at the back. She was ever so sad. I'm not sad at all. So it *works*, don't you see?
    "Last chance, Mother. Open the jars and walk away."
      thw_lacuna: And have all those poor lambs upstairs wake up screaming? No. I'm a healer. Let me do my work.
    "Enough talk."
      thw_lacuna: Well, that's rude, but at least it's honest.
  thw_lacuna: I can't take anything from you, duck. But your friends are full of memories. Let's see what they're like without the sore bits. Come to Mother.
  * The jars on her shawl begin to shake. Behind her, the hole gets up from the floor.
  battle mother_lacuna jar_thing jar_thing noflee
  run thw_lacuna_after

[script thw_lacuna_after]
script:
  * The jars on her shawl crack, one by one, and the lights fly away. Mother Lacuna sits down on a box and breathes hard. For a moment she is only a tired old woman.
  thw_lacuna: There. Now you've made me spill. The gentleman said you might come. He told me not to be brave. I never listen.
  thw_lacuna: I'll be off. It's a long walk and my feet hurt. But look at these shelves first, before you do anything. Every one of these people came to my door *crying*, and went away *happy*.
  thw_lacuna: If you break the jars, they'll get it all back at once, and you'll hear them cry. Then you'll wonder if you did the right thing. You'll wonder for years, duck.
  * She lets herself fall backward into her shadow, and the hole closes over her. One small jar has rolled out of her shawl and lies on the floor.
  give thw_jar_hers
  quest thw_hers 10
  * On the nearest shelf stands another jar, apart from the rest, with a different label.
  give thw_jar_way
  thw_elowen: "Faelar, Captain. The way to the Root. Not asked for." She stole this one. We can open it at once.
  * She pulls out the stopper, and the light comes out and passes through you both. For a moment you see the way: a turning by a grey rock, a hollow under a dead oak, and a long stair down.
  thw_elowen: It has gone home to Faelar. But we saw it too, so now we know the way. The Root is north-west of the city, where the old king-oak stands dead.
  take thw_jar_way
  set thw_root_known
  * That leaves the other jars. There are hundreds, and every one is a memory that someone asked her to take. Upstairs, a dozen people are still smiling at a pool.
  thw_elowen: My mother's memory of me is on one of these shelves.
  thw_elowen: {wren}. I cannot decide this. I want her back too much to be fair. You have nothing in any of these jars. Tell me what to do, and I will do it. But I will never forget what you chose.
  if party corwin
    corwin: I'd give a lot to forget Greywatch. But I'd be a worse man without it. I can't tell you what's right, lamplighter.
  if party saffi
    saffi: They did ask her to do it. But they were hurting, and she tricked them. Does that count? I don't know. I don't know! Don't look at me, I'm seventeen!
  if party brakka
    brakka: If you forget a debt, you still owe it! Break the crockery, I say. But it's you who'll have to hear them cry.
  choice
    "Break them. A grief is part of who they are. They get it back."
      run thw_smash
    "Leave them. They chose this. We shouldn't undo it for them."
      run thw_keep
  quest mq02 70
  xp 900
  rep wardens 5
  * The cellar is quiet now. You go back up the stair.
  warp thw_cottage K
  run thw_cottage_after

[script thw_smash]
script:
  set jars_smashed
  thw_elowen: Yes. Stand back from the shelves.
  * She walks along the rows with her arm out and sweeps the jars onto the stone floor, one shelf after another.
  fx shake
  * Hundreds of lights fly up through the ceiling.
  fx flash
  * For a moment it is silent. Then you hear someone in the Glade above you start to cry. Another joins in, and then all of them. They remember.
  thw_elowen: That is my mother. The third voice. I would know it anywhere.
  thw_elowen: I have not heard her cry since I was ninety. I had forgotten how angry she sounds.
  rep wardens 10

[script thw_keep]
script:
  set jars_kept
  * Elowen does not speak for a long time.
  thw_elowen: You mean that my mother asked for this, and it was her choice. Even though it was me she wanted to forget.
  thw_elowen: Perhaps you are right. I will try to forgive you for it.
  * She goes along the shelves alone and reads the labels until she finds one. She wraps the jar in her cloak and puts it in her pack. She does not show it to you.
  thw_elowen: This one comes with me. I will not open it. But I will not leave it in a cellar.
  * She walks out and does not look back. Behind you the lights still glow in their jars.
  rep wardens -3

[script thw_cottage_after]
script:
  if jars_smashed
    * The cottage is full of noise. The warden on the bed is sitting up with his face in his hands. Maelis Ashbough has got up from her chair. She is staring at her daughter.
    thw_maelis: Elowen. Elowen. Your arm. Show me your arm.
    thw_elowen: It is no worse, Mother. It has not got worse for nine days.
    thw_maelis: Show me!
    * Elowen unlaces her sleeve. Her mother takes the bare arm in both hands and looks at it. She starts to cry.
    thw_maelis: I left you. I sat in that chair and I asked her to make me forget you. What kind of...
    thw_elowen: You watched for a whole year first. I know what you asked for, and I know why. Sit down. You are shaking.
    thw_maelis: I am *angry*. I am so angry. I had forgotten what it feels like.
    thw_elowen: Yes. That is you. Welcome home.
    * Outside, by the pool, people are holding on to each other and crying. Nobody is smiling any more. But they know who they are again.
  else
    * Upstairs, nothing has changed. The kettle has boiled dry. Maelis Ashbough looks round from the window when you come up.
    thw_maelis: Oh! You startled me. Has the healer gone out? She will be back. Would you like to sit? The light is lovely just now.
    thw_elowen: No. Thank you. We cannot stay.
    thw_maelis: What a pity. You look so much like someone I... no. It's gone. Have a safe journey, dear.
    * Elowen stops in the doorway with her back to the room.
    thw_elowen: Goodbye.
    * By the pool, the patients are still smiling at the water. One of them waves.
  thw_elowen: We go to the Root now, {wren}. North-west, past the city. Please, let us go quickly. I do not want to think about this.

# ----------------------------------------------------------------------
# The Hollow King's Root
# ----------------------------------------------------------------------

[script thw_root_rub_1]
script:
  * You make a rubbing of the root wall. Rows of names come up, cut small and deep. The oldest are in a script nobody uses any more:
  * "THESE WENT DOWN TO BE READ AND CAME UP REEVE." There are forty names. The last one is AELIN THISTLEDOWN. Below it there is space for more.
  if party elowen
    elowen: When she came here, all the writing was still on her arm. I wish I had known her then.
  if !thw_root_rub_1_done
    set thw_root_rub_1_done
    xp 250

[script thw_root_rub_2]
script:
  * There is ghost-text in the old wood:
  * "HERE STANDS AUR, WHO WAS KING OF THE WOOD IN THE FIRST WORLD. WHEN THAT WORLD WAS ERASED, THE KNIFE COULD NOT CUT HIM. SO HE WAS LEFT TO DIE INSTEAD. HE HAS NOT FINISHED."
  if party saffi
    saffi: The first world! He's older than Asterane. He's older than *everything*. No wonder he's taking his time over dying.
  if party brakka
    brakka: "The knife could not cut him." HA! Now that's good wood. I take back some of what I said about trees.
  if !thw_root_rub_2_done
    set thw_root_rub_2_done
    give seed_will

[script thw_root_wardens]
script:
  * Three grey wardens stand in the passage with their backs to you, guarding an empty wall. They have no arrows left. They have been here a long time.
  if party elowen
    elowen: It is the third patrol. So they did not get lost. They forgot everything else, but they remembered their oath to guard the Root, and they came here.
    elowen: Wardens! Your watch is over. Stand down.
    * One of them turns his head. For a moment he looks like a tired soldier who has understood her. Then his face is empty again.
    elowen: They have forgotten how to stop. Then we must end it for them.
  else
    * One of them turns his head. His face is empty.
  battle faded_warden faded_warden faded_warden noflee
  * They make no sound as they fade away. Three leaf-brooches fall to the floor.
  if party corwin
    corwin: They stood guard here to the very end, and nobody knew. They were good soldiers. I'd have liked to buy those three a drink.
  xp 400

[script thw_root_knight]
script:
  * You come to a hall of roots where white flowers grow in the dark. The King's gardeners work here. They wear armour of living thorns and have shears for hands. A dryad with a crown looks up. She does not want you near her flowers.
  if party elowen
    elowen: These are not Faded. They are only doing their work. I am sorry, but we have to get past them.
  if party saffi
    saffi: I walked AROUND the flowers! I didn't step on a single one!
  battle thorn_knight thorn_knight briar_mother noflee
  * The thorn armour takes root where it fell and begins to grow buds. Behind the hall the stair goes further down. Warm air comes up, and it smells of rain.
  xp 600

[npc thw_hollow_king]
name = The Hollow King
sprite = char.ghost
face = face.folk.ghost.3
script:
  if thw_king_done
    * The dead oak is dreaming again. High up, one green bud has opened on a branch that was bare for two thousand years.
    "The Hollow King": YOU AGAIN, LITTLE UNWRITTEN. I HAVE NOTHING MORE TO GIVE YOU. GO WHERE YOU ARE NEEDED.
    choice
      "Could you set us at the door of Ilvanwy?"
        "The Hollow King": HM. SO MANY STAIRS, AND SUCH SHORT LEGS. VERY WELL.
        fx dark
        warp ilv_city A
      "Dream well, old king."
        "The Hollow King": I DREAM OF LEAVES. THEY ARE GOOD DREAMS.
    end
  * This is the bottom of the Root, a huge room inside the heart of the dead oak. There is a giant face in the far wall, made of wood, with a crown of broken branches. Its eyes are closed.
  * In the middle of the crown, something small and green is shining.
  * Slowly, the eyes open. Dust falls down.
  "The Hollow King": WARDEN. I KNOW YOUR STEP. BUT SOMETHING IS WRONG WITH YOU. SOMEONE HAS TAKEN WRITING FROM YOUR ARM.
  thw_elowen: It is happening to all of us, King Aur. I am Elowen Ashbough. I have brought someone for you to read.
  "The Hollow King": THEN LET ME SEE.
  * You step forward. The great eyes turn to you. This is a king who has read every living thing in the forest for thousands of years.
  * He looks you over once. He stops. He looks you over again, slowly.
  "The Hollow King": HM.
  "The Hollow King": I HAVE READ FORTY REEVES. I READ THE FIRST MAN WHO BROUGHT AN AXE INTO MY WOOD, AND ALL HIS CHILDREN. I READ THE GODDESS YLFE HERSELF WHEN SHE HID HER FEATHER IN MY CROWN, AND SHE BLUSHED.
  "The Hollow King": YOU I CANNOT READ. I CAN FEEL THAT SOMEONE IS THERE. BUT NOTHING IS WRITTEN ON YOU.
  choice
    "I'm sorry. You could read me if I knew how."
      "The Hollow King": DO NOT BE SORRY. IT IS THE FIRST NEW THING THAT HAS HAPPENED TO ME SINCE I DIED.
    "People keep telling me that. It's getting annoying."
      "The Hollow King": HRRM. HRRM. HRRM. THAT WAS LAUGHING. I HAVE NOT DONE IT FOR A WHILE. MIND THE DUST.
    "Then you can't find anything against me. Give me the Plume."
      "The Hollow King": YOU ARE EITHER VERY CLEVER OR VERY RUDE. I LIKE IT.
  "The Hollow King": LISTEN. THE FEATHER WAS LEFT WITH ME BECAUSE I AM HARD TO ERASE. A KNIFE ONCE TRIED TO CUT ME OUT OF THE WORLD, AND IT FAILED. BUT THE MAN WHO COMES NOW DOES NOT CUT. HE UNWRITES. I FELT MY WARDENS FADE, ONE BY ONE, AND I COULD NOT HELP THEM.
  "The Hollow King": WHAT CAN BE READ, HE CAN ERASE. SO I WILL GIVE THE FEATHER TO SOMEONE WHO CANNOT BE READ. IT IS THE LAST THING I CAN DO.
  "The Hollow King": BUT I WAS A KING, AND I WANT TO KNOW WHO I AM GIVING IT TO. WILL YOU FIGHT ME, LITTLE NAMELESS? NOT TO THE DEATH. ONLY SO THAT I CAN SEE WHAT YOU ARE MADE OF.
  choice
    "Try me."
      "The Hollow King": GOOD. SHOW ME WHAT YOU CAN DO.
      battle hollow_king_shade noflee nolose
      if won
        "The Hollow King": ENOUGH! ENOUGH. HRRM. HRRM. YOU HAVE KNOCKED A PIECE OUT OF MY CROWN. KEEP IT. NOBODY HAS BEATEN ME SO WELL IN THOUSANDS OF YEARS.
        give thw_kingswood
        xp 1500
      else
        * You wake up on the floor. Nothing is broken. The great face is looking at you in a friendly way.
        "The Hollow King": YOU FELL DOWN FOUR TIMES, AND EACH TIME YOU GOT UP AGAIN. THAT IS GOOD ENOUGH FOR ME.
        heal
        xp 500
    "I'd rather not fight you in your own house. Will you take my word instead?"
      "The Hollow King": YOUR WORD. HM. I DO NOT KNOW YOU, AND I CANNOT READ YOU. YOU ASK ME TO TRUST YOU.
      "The Hollow King": ... VERY WELL. I WILL.
      xp 500
  * High above you something creaks. The broken crown bends down. The small green light floats out of it like a falling leaf and lands in your open hand.
  * It is a green feather, and it is warm. Its tip touches the dead root at your feet, and one white shoot starts to grow there.
  give plume_leaf_item
  set plume_leaf
  set thw_king_done
  fx flash
  if jars_smashed
    "The Hollow King": WARDEN. TODAY I HEARD MY GLADE WEEP. IT HAS NOT WEPT PROPERLY FOR A YEAR. THAT IS GOOD. TELL YOUR REEVE THAT THE OAKS WILL MARCH WHEN THE NAMELESS ONE CALLS.
  else
    "The Hollow King": WARDEN. MY GLADE IS QUIET. IT IS TOO QUIET. PERHAPS IT WAS KIND TO LEAVE THEM SO, AND PERHAPS IT WAS NOT. I CANNOT TELL.
  thw_elowen: King Aur, may I ask one question? The writing on my arm. Will it come back?
  "The Hollow King": NO.
  "The Hollow King": WHAT IS LOST IS LOST. BUT LOOK AT YOUR ARM, CHILD. LOOK AT THE LAST LINE.
  * Elowen unlaces her sleeve. From wrist to elbow her arm is still bare. But at the elbow, below the last faint line, there is a new one. It is short and very black.
  thw_elowen: That was not there this morning. It is from today. It says... "went down to the Root with one who could not be read."
  thw_elowen: My arm is writing again. Slowly. When I am near you, it writes again.
  if jars_kept
    thw_elowen: I am still angry with you, {wren}. I want you to know that. But I am coming with you.
  else
    thw_elowen: {wren}. I have guarded this wood for a hundred and seventy years. Now I would like to come with you, if you all will have me.
  choice
    "Then walk with us. As long as you like."
      thw_elowen: That may be three hundred years. Thank you.
    "You're already eating our bread. You might as well stay."
      thw_elowen: It is very bad bread. I will stay anyway.
    "We need your bow. Come."
      thw_elowen: That is honest. I like that. I will come.
  if party corwin
    corwin: That's the first Plume. Hesper named three that we can reach. Well done, lamplighter. Now for the next one.
  if party saffi
    saffi: It's a wing feather. From the left wing, I'm fairly sure. Can I hold it? I won't hold it. I'm going to hold it.
  quest mq02 100
  xp 1200
  rep wardens 10
  gold 800
  run plume_check
  "The Hollow King": NOW GO, BEFORE I START TO LIKE YOU. IF YOU ARE TIRED OF STAIRS, I CAN SET YOU AT THE DOOR OF THE BOUGH-CITY.
  choice
    "Set us at the door, and thank you."
      fx dark
      warp ilv_city A
    "We'll walk. We'd like to see the forest."
      "The Hollow King": GOOD. I GREW IT MYSELF.
