# Quire 2: What the Leaves Remember. The main quest of the Thornwald. Writer: thorn.

[quest mq02]
name = What the Leaves Remember
kind = main
region = The Thornwald
level = 10
stage 10 = The folk of Mosswater say the Thornwald has closed. Ask in the hamlet what that means, then try the Greenway, the forest path at the north end of Mosswater.
stage 20 = Elowen Ashbough, a Thornwarden, has brought you to Ilvanwy, the Bough-City. The Reeve of Leaves holds audience in the Bough-Hall, north across the bridges from the landing.
stage 40 = The wardens have forgotten the way to the Hollow King's Root, and the forgetting leads to a healer in the Weeping Glade. The Glade can only be reached now through the Moving Paths, south-west of Ilvanwy.
stage 50 = You have come through the Moving Paths to the Weeping Glade. The healer's cottage stands at its north end. Elowen's mother is inside.
stage 60 = Mother Lacuna has gone down into her larder under the cottage. Follow her by the cellar stair.
stage 70 = The way to the Hollow King's Root is remembered. The dead heart-oak stands in the deep wood north-west of Ilvanwy. Go down into it and ask for the Plume of Leaf.

[item plume_leaf_item]
name = The Plume of Leaf
kind = key
price = 0
desc = A feather of the First Pen, green as a new shoot and warm in the hand. Where it rests, things remember how to grow.

[item thw_jar_way]
name = Jar: "The way to the Root"
kind = key
price = 0
desc = A stoppered jar with a moth-glow in it. The label is in a round, kindly hand: "Faelar, Capt. The way to the Root. NOT ASKED FOR. For the gentleman."

[item thw_kingswood]
name = Kingswood Knot
kind = charm
res = 8
mag = 4
resist = leaf
price = 0
desc = A knot of heart-oak that fell from the Hollow King's crown when he laughed. Resistance +8, Magic +4, and it turns leaf magic.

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
    * Mosswater: forty roofs, one stream, and behind them the Thornwald, standing like a held breath.
    * The trade stalls on the green are laid out and empty. A cart stands loaded and unhitched. Everyone in the hamlet seems to be facing the trees without quite looking at them.
    if party corwin
      corwin: I've seen towns wait like this. Usually for an army. Never for a wood.
    if party saffi
      saffi: Two things. One: the Sylvar have traded here every market day for four hundred years. Two: there are no Sylvar. I don't have a third thing. I don't like not having a third thing.
    if party brakka
      brakka: A forest that shuts! HA. And my uncle thinks he had the idea first.
    quest mq02 10
    set msw_seen
  elif !msw_seen
    * Mosswater, at the eaves of the Thornwald. The stalls on the green are empty, and the forest behind them is very quiet.
    set msw_seen

[script msw_arrow_scene]
script:
  if !has_writ
    * Something hums past your ear and stands quivering in the path: a grey-fletched arrow, sunk to half its length in the packed earth one pace ahead of your boot.
    "A voice in the leaves": The Thornwald is closed. Go back to your stone houses.
    * Nothing else moves. The arrow, you notice, has gone in at exactly the angle of a full stop.
    * (The Greenway will not open to you without some warrant the Sylvar might honour.)
    end
  * Something hums past your ear and stands quivering in the path: a grey-fletched arrow, sunk to half its length in the packed earth one pace ahead of your boot.
  "A voice in the leaves": That is the border. You are standing on your side of it. I recommend the arrangement.
  if party corwin
    corwin: That's a warning shot. I know because we're discussing it.
  choice
    "We mean no harm. We carry a writ from the Princess of Caldermark."
      "A voice in the leaves": Then hold it up, and hold still. I read slowly at this distance and I shoot quickly.
    "You missed."
      "A voice in the leaves": I did not. I have been shooting that spot since before your grandmother was a rumour. Hold up whatever it is you are reaching for.
    "Come down and say that."
      "A voice in the leaves": I intend to. People are forever asking me to do what I was about to do.
  * A Sylvar woman steps out of a tree you would have sworn was only a tree. Tall, grey-cloaked, a recurve bow strung and easy in her hand. Her left sleeve is laced tight to the wrist.
  * She takes the Royal Writ, reads it once, and turns it over to see whether the back has anything more honest to say.
  thw_elowen: "Open every border." Your princess writes a firm hand. I am Elowen Ashbough, of the Thornwardens. This border is mine until the moon changes.
  thw_elowen: You will want to know why the wood is closed. It is closed because we are ashamed, and shame keeps a door better than soldiers do.
  if party saffi
    saffi: Ashamed of what? One: nobody tells us anything. Two: I am asking nicely. Three: there is no three, I am simply going to keep asking.
    thw_elowen: You are loud for someone so recently hatched. Very well.
  thw_elowen: We are forgetting. Not as you do, a little every day and all at the end. Our lives are written on us. You know this.
  * She unlaces the sleeve. Fine script, green-black and close as ivy, runs from her shoulder down the arm, line under line, two centuries of it. At the elbow it thins. Below the elbow the skin is bare.
  thw_elowen: A year ago it reached my wrist. I do not know what it said there. That is rather the point.
  thw_elowen: The elders have lost more. They stand in the market and cannot read their own arms. So the Reeve closed the wood, that the short-lived should not see us ask each other our names.
  choice
    "You don't have to carry that alone."
      thw_elowen: That is a kind thing to say to an armed stranger. I shall keep it. It may be all I keep.
    "Where I'm from it's the neighbours who vanish. You've found a way to do it one line at a time."
      thw_elowen: We are a thorough people.
    "It isn't shame doing this. Someone is erasing you. We came to stop them."
      thw_elowen: You say it as though it were a fence to mend. I find I would like to believe you.
  * She looks at you then, properly, the way her people look at one another: at the wrist, then up the arm. Her eyes stop. They go back to the wrist and start again.
  thw_elowen: You have no script.
  thw_elowen: I do not mean that you are human and bare. Humans have a kind of weather about them where the writing would be. You have not. There is nothing to read on you, and nothing to fade.
  if party corwin
    corwin: The Archmagister called it Unwritten. Took her a good deal longer to say.
  thw_elowen: {wren}. Then, {wren}, you had better see the Reeve, while the Reeve can still be seen. Walk where I walk. The Greenway is honest for a mile and after that it has opinions.
  * She pulls the arrow from the path, wipes it, and returns it to her quiver with the care of someone who has not many left.
  * You follow her in under the trees. The light goes amber. Behind you Mosswater's noise stops as if a door had been shut on it; ahead, lantern-moths lift from the bracken in ones and twos and go before you like link-boys.
  if party brakka
    brakka: Trees. More trees. A tree behind the trees. Somebody tell me when there is a WALL.
  * Half a day's walking, by paths that are sometimes not where they were when you looked. Then the trunks grow wide as mill-wheels, wide as mills, and Elowen puts her hand on a root and it becomes a stair.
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
    * Ilvanwy, the Bough-City. Nine heart-oaks hold it up between them: platforms of living wood, bridges of woven root, houses grown rather than built, and everywhere the soft gold traffic of the lantern-moths.
    * It should be the loveliest place you have ever stood in. It is also the quietest. Down every walkway the Sylvar stand in twos and threes with their sleeves rolled, reading their arms to each other in low voices, like people checking a list after a fire.
    if q.mq02 == 20
      thw_elowen: The Bough-Hall is north, over two bridges, where the roof is highest. The Reeve holds audience at her remembering, which lately is most of the day. I shall meet you at her chair.
      thw_elowen: Do not correct her. You will want to. Do not.
    if party saffi
      saffi: It's grown. The whole city is grown. The joinery alone is three papers and a fellowship. Nobody look at me, I'm having a moment.
    if party corwin
      corwin: No walls, no gate, one stair. You could hold this place with six archers. Or lose it by forgetting where you put them.

[script ilv_audience]
script:
  * The Bough-Hall is the hollow of the eldest oak, roofed by its own crown. At the far end, in a chair that grew there, sits a Sylvar so old that the script has climbed past her shoulders and up her throat to the line of her jaw.
  * Elowen is already at the chair's left hand. At its right stands a broad warden with a captain's leaf at his collar, looking at the floor.
  ilv_aelin: Be welcome under the nine oaks, child of the short road. I am Aelin Thistledown, Reeve of Leaves. It is long since a lamplighter climbed to us. Come where I can read you.
  * You come forward. She looks at your wrist, and up your arm, and her old face does what Elowen's did on the Greenway, but more slowly, and ends in something like relief.
  ilv_aelin: Nothing. How restful. Do you know, everyone who comes before me now is a page with holes in it, and I must pretend not to see the holes. You have no page at all. I may simply look at your face.
  choice
    "I'm told it's a good face for lighting lamps by."
      ilv_aelin: It is a good face for telling the truth to. That is rarer.
    "Reeve, the Princess of Caldermark sends us. We seek the Plume of Leaf, before the Redactors find it."
      ilv_aelin: Straight to the root. You are a gardener's child, whoever raised you.
    "Your people are being erased. I've seen who does it."
      ilv_aelin: Then you have seen more than I, and I have eight hundred years' start.
  ilv_corriel: Reeve, this is the matter of the Plume. I spoke of it this morning.
  ilv_aelin: Did you? Yes. The Plume of Leaf. Ylfe's feather, that she set in our keeping when the Third Writing was wet. It lies in the Hollow King's Root, under the dreaming of the oak that was king before there were Reeves.
  ilv_aelin: I walked down to it at my Reeving. One does; one goes down and is looked at, and comes up Reeve or does not come up. It was... there was a turning by a stone, and the smell of...
  * She turns her forearm to the light to read it. From the wrist to above the elbow there is nothing to read. Her fingers move down the bare skin as if the lines might be felt where they cannot be seen.
  ilv_aelin: It was here. I was here.
  * Nobody in the hall breathes. Then her face clears, like water closing over a stone, and she looks up at you and smiles.
  ilv_aelin: Be welcome under the nine oaks, child of the short road. I am Aelin Thistledown, Reeve of Leaves. It is long since a lamplighter climbed to us.
  if party saffi
    saffi: She...
    thw_elowen: Yes.
    saffi: But she just...
    thw_elowen: Yes. We stopped correcting her in the autumn. It only meant she had to be told twice that she had forgotten.
  elif party corwin
    corwin: Lamplighter. Say good day to the lady. Again.
  choice
    "Thank you, Reeve. I'm glad to be here."
      ilv_aelin: And prettily said. Corriel, has this one been given anything to eat?
    "We've met. It went well. You liked my face."
      ilv_aelin: Did I? Then I have good judgement as well as good manners. Corriel, you might have told me.
      ilv_corriel: Yes, Reeve.
    "You've said that. Reeve, you are forgetting as you speak. Who knows the way to the Root?"
      * The clerk closes his eyes. Elowen does not. The Reeve looks at you for a long moment, and something very old and very sharp looks out through the fog.
      ilv_aelin: Ah. Am I. Thank you. No one else will say it; they are too fond of me. Ask Faelar. Faelar knows the way; I had him swear it.
  * The captain at her right hand has not moved. Now he does, as a man moves who is about to put his weight on a broken leg.
  ilv_faelar: Faelar, Warden-Captain. I knew the way. I know that I knew it. I have the oath on my arm, here: "to keep the way to the Root, and to keep it shut." The oath is there. The way is not.
  ilv_faelar: I am not faded there. Look. The script on either side is whole. It is one line, lifted out clean, like a splinter.
  if party saffi
    saffi: Then it isn't the Fading. One: the Fading takes from the wrist upward, evenly, like damp. Two: this is selective. Three: selective means somebody selected. Somebody took it.
  ilv_faelar: I went to the Glade in the spring. The Weeping Glade, where we mourn. There is a healer there now, a human woman, a Mother Lacuna. I had not been sleeping. Greywatch was calling for bows and I had none to send, and I...
  ilv_faelar: She gave me tea. She asked what hurt. I came home and slept like a sapling. I remember being grateful.
  if party corwin
    corwin: Greywatch. You weren't the only one who had nothing to send, Captain. If that's any use to you. It never was to me.
    ilv_faelar: It is not. But I thank you for the company.
  thw_elowen: Half the city has been to her. She takes away what hurts. That is what they say when they come back: "she took away what hurt." They come back lighter. Some of them come back and do not know their own doors.
  thw_elowen: My mother went at midsummer. She did not come back at all.
  ilv_aelin: Elowen, child. Is your mother unwell? You should have said.
  thw_elowen: I did say, Reeve. It does not matter.
  * It is said without heat. That is the worst of it.
  ilv_faelar: The road to the Glade used to run straight from our south stair. Since the healer came it will not hold still for a warden. It goes round by the Moving Paths now, and the Paths let through whom they please. Those who hurt, mostly.
  ilv_faelar: I have sent three patrols to bring our people home. Two came back having forgotten why they went. The third has not come back.
  ilv_aelin: Then it must be someone the wood cannot read, and the healer cannot empty. How fortunate that one has called. Elowen Ashbough.
  thw_elowen: Reeve.
  ilv_aelin: You will guide the lamplighter to the Glade and after to the Root. You know the Paths as well as any, and you have, forgive me, the least to lose.
  thw_elowen: That is accurate. I accept.
  choice
    "Glad to have you. Truly."
      thw_elowen: You may revise that when you have heard me on the subject of how you walk.
    "I light lamps. Dark woods are a little outside my duties. Lead on."
      thw_elowen: You will find the wood is not dark. It is only that it is not lit for you.
    "Can you fight?"
      thw_elowen: I have been a Thornwarden for a hundred and seventy years. I have fought things your language was not old enough to have a word for. Yes.
  join elowen
  set elowen_joined
  * Elowen Ashbough joins the company.
  thw_elowen: One thing, {wren}. On the Greenway, walking behind you, I looked at my arm, as one does. I look every hour. It is a bad habit.
  thw_elowen: The line at my elbow had not moved. It has moved every day for a year. I do not know what you are. I intend to stand near it.
  ilv_faelar: Come to the Warden Post before you go, west across the bridge. I cannot give you the way. I can give you arrows, and there is a thing I would ask.
  * You bow to the Reeve. She inclines her head, pleased; and as you turn to go, her voice follows you down the hall, warm and clear and exactly as it was.
  ilv_aelin: Be welcome under the nine oaks, child of the short road. It is long since a lamplighter climbed to us.
  quest mq02 40
  xp 300

# ----------------------------------------------------------------------
# The Moving Paths
# ----------------------------------------------------------------------

[script thw_paths_rub_1]
script:
  * Under your palm the bark gives up pale letters, older than the tree that wears them:
  * "...AND THE GARDENERS OF ASTERANE TAUGHT THE PATHS TO WALK, THAT NO GUEST SHOULD BE LATE AND NO ENEMY ARRIVE. THE PATHS LEARNED THE SECOND LESSON BETTER."
  if party saffi
    saffi: Asteranean. Garden-script. They trained a forest the way you'd train a rose up a wall. And then nobody was left to prune it.
  if !thw_paths_rub_1_done
    set thw_paths_rub_1_done
    xp 150

[script thw_paths_rub_2]
script:
  * Ghost-text in the moss of a fallen trunk, in a small careful hand, like a child's lesson:
  * "LEFT AT THE TREE THAT KNOWS YOU. RIGHT AT THE TREE THAT DOES NOT. IF NONE KNOW YOU, YOU ARE EITHER LOST OR VERY FORTUNATE."
  if party elowen
    elowen: Every warden learns that rhyme at forty. I had not thought to ask who wrote it. It seems the answer is: someone two thousand years gone, for a child.
  if !thw_paths_rub_2_done
    set thw_paths_rub_2_done
    give seed_wit

[script thw_paths_faded]
script:
  * Two grey shapes stand across the path with bows half drawn: Thornwardens, or the stutter of them. Their sleeves hang open. There is nothing on their arms at all.
  if party elowen
    elowen: Second patrol. Ilse, and the other is... I knew his name this morning. Ilse! It is Elowen. Lower your bow.
    * The grey warden's mouth moves. No sound. The bow comes up.
    elowen: She does not know me. She does not know herself. {wren}, be quick. It is the only kindness left in my quiver.
  else
    * Their mouths move without sound. The bows come up.
  battle faded_warden faded_warden noflee
  * The grey shapes come apart like breath on glass. Where one stood, a warden's leaf-brooch lies in the path, bright and particular.
  if party elowen
    elowen: I shall carry that to the Glade and say her name at the stones. Somebody must, while somebody can.
  if party corwin
    corwin: We met a garrison of those at Greywatch. You don't get used to it. I'd distrust anyone who did.
  xp 200

[script thw_paths_stag]
script:
  * The path ahead forks, and forks, and comes back to your own footprints. In the middle of the knot stands a stag as tall as a hay-wain, its antlers two briar bushes in full white flower, and at its flanks two women of bark.
  if party elowen
    elowen: The Paths have a keeper. I had hoped it was asleep. Old one, we are wardens and friends. Let us by.
    * The stag lowers its head. Petals fall. It is not letting anyone by.
    elowen: It does not know my arm. Of course. There is less of my arm to know. Very well. We shall be introduced the other way.
  else
    * The stag lowers its head. Petals fall. It is not letting anyone by.
  if party saffi
    saffi: One: that's a briar stag. Two: they're territorial. Three: I've only ever seen a drawing and the drawing was smaller!
  battle briar_stag dryad dryad noflee
  * The great stag kneels, shakes its flowering head once, and walks into the trees as though it had simply remembered an appointment. The knot in the path comes undone behind it.
  * Beyond, through the thinning trunks: sunlight on standing stones, and the sound of someone humming.
  xp 350

# ----------------------------------------------------------------------
# The Weeping Glade and the cottage
# ----------------------------------------------------------------------

[script thw_glade_enter]
script:
  if !thw_glade_found
    set thw_glade_found
    * The Weeping Glade. A ring of old grey stones, a dark pool, grass kept short by nothing you can see. The Sylvar come here to say the names of their dead aloud, so that the wood will hold what the arm no longer can.
    * No one is saying names today. On benches by the pool sit a dozen people, Sylvar and human, with their hands in their laps, smiling at the water.
    * At the north end, a cottage with a blue door and smoke in the chimney. Jars stand along its wall in the sun. Something in each of them glows, faintly, like a moth in a lantern.
    if party elowen
      elowen: We wept here for my grandmother for eleven days. It was the proper length. Look at them. Nobody here is weeping for anybody.
    if party brakka
      brakka: I don't like it. Everybody is happy and nobody is LOUD. Where I come from that means the ale is poisoned.
  if q.mq02 == 40
    quest mq02 50

[npc thw_lacuna_home]
name = Mother Lacuna
sprite = char.lacuna
face = face.lacuna
script:
  thw_lacuna_home: Mind the rug, duck, it's only just down. I'll be with you directly.

[npc thw_maelis]
name = Maelis Ashbough
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    thw_maelis: I asked her to take it. You should know that. I sat in this chair and I asked.
    thw_maelis: I watched it climb my daughter's arm for a year. Every morning a little more of her gone, and she so calm about it, pouring my tea. I thought: if I cannot stop it I can at least stop watching.
    thw_maelis: And the woman took the watching, and the daughter went with it, because you cannot lift one thread. I know that now. I know everything now. It is all back, and it is all exactly as heavy as it was.
    choice
      "She came for you. Through the Paths, through all of it."
        thw_maelis: I know. I shall have that written on me until I die, and I am glad of it, and it hurts like a tooth. Both. Tell her I am coming home when my legs remember how.
      "For what it's worth, her fading has slowed."
        thw_maelis: Near you. She told me. Then I have a request, lamplighter, and I make it as a mother and not politely: stay near her.
      "You left her to face it alone."
        thw_maelis: Yes. Say it again, if you like; I have earned it, and at least now I can hear it.
  elif jars_kept
    thw_maelis: Good day! Have you come for the healer? She has stepped out, I think. She will be back. She is always back.
    thw_maelis: That tall girl who was with you, the grave one with the bow. She has such a sorrowful way of looking at a person. I hope someone is kind to her.
    if party elowen
      elowen: Someone is trying. Good day to you, mistress.
      * Elowen says nothing else until you are out of doors, and not much then.
  else
    thw_maelis: Good day! Isn't the light lovely in here? I have been watching it go across the floor.

[npc thw_patient_bed]
name = Sleeping Warden
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  if jars_smashed
    * The bed is made, hard and square, the way a soldier makes one. A warden's leaf-brooch has been left on the pillow, and a note: "Gone back to my post. I remember why I left it. I am going anyway."
  else
    * A Thornwarden asleep with his boots on, smiling. His bow is under the bed with a jar of jam standing on it.

[script thw_cottage_scene]
script:
  * Inside it smells of bread and beeswax. Shelves of jars climb every wall, each with a soft light turning in it, each labelled in a round hand. A kettle is coming to the boil.
  * A stout woman in a shawl hung with more jars turns from the hearth, wiping her hands. She has the face of everyone's favourite aunt. Behind her on the floorboards, where her shadow ought to lie, there is a hole.
  thw_lacuna_home: There now! Visitors, and me with flour to the elbows. Come in, come in, wipe your feet, mind the rug. I'm Mother Lacuna. You'll have walked the Paths, poor lambs; nobody comes by the Paths that isn't carrying something. Sit. I'll pour.
  * In the chair by the window sits a Sylvar woman with Elowen's cheekbones and Elowen's hands. Her sleeves are rolled. From the wrist to the shoulder her arm is closely written, every line whole. She is watching the light move on the floor.
  thw_elowen: Mother.
  * The woman looks up, pleasantly, as one looks up at a stranger in a shop.
  thw_maelis: Good day! Have you come for the healer? She is very good. I had something dreadful, I believe, and now I can't think what it was.
  thw_elowen: Mother, it is Elowen.
  thw_maelis: What a pretty name. Is it yours?
  * Elowen does not move. You have seen her loose three arrows in a breath; you have not until now seen her hold perfectly still.
  thw_elowen: Her script is whole. Every line. Her birth, her wedding, the oak she planted. It is all there. Where am I? I should be there, at the hundred and tenth ring, I should be...
  * She takes her mother's arm and turns it, gently, to the light. A hand's width above the elbow there is a place where the lines part and close again around nothing, neat as a healed cut.
  thw_lacuna_home: Oh, don't look at me like that, duck. She *asked*. They all ask. It's only the sore ones I take. Look at her. When did you last see a Sylvar smile?
  thw_elowen: That is not my mother smiling. That is a house with the lamps lit and no one home.
  thw_lacuna_home: Well, that's a hard thing to say in front of her, and she can't even take offence, bless her. Do you know what she asked me to lift? I'll tell you, since you're family. She asked me to lift *watching you go*.
  thw_lacuna_home: A year of it. A line a day off her own girl's arm, and nothing to be done. So I took the watching. And you can't take the watching and leave the watched, lovey, it's all the one thread. I did explain. She said: take it.
  if party corwin
    corwin: I've known surgeons like you. Cheerful. Tidy. Bucket of legs behind the tent.
    thw_lacuna_home: And did the men live, Ser? I expect they did. I expect they cursed the surgeon and lived forty years.
  if party saffi
    saffi: Memory isn't a splinter! One: it's structural. Two: you pull one out and everything leaning on it comes down. Three: you know that. You know that and you do it anyway, which makes you not a healer, it makes you a...
    thw_lacuna_home: A what, clever-boots? Say it. No? There's a memory behind that pause. A great big house and nobody in it who ever said no to you. I could have that out in a twinkling. You'd never miss it.
    saffi: Don't. Don't you dare.
  if party brakka
    brakka: Put a memory in a JAR! You don't jar a thing like that, you CARVE it! On something heavy! So it can't be picked up by the first biddy with a tea-tray!
    thw_lacuna_home: Aren't you a noisy one. There's a quiet little girl in there somewhere who got shouted over at table. I can hear her from here.
  choice
    "Give them back. All of them. Please."
      thw_lacuna_home: "Please." There's manners. No, duck. They're not mine to give; they're mine to *keep*. That was the bargain. I keep them safe and dusted and nobody has to carry them. Look how they shine.
    "You jar them and label them. What do you do in winter? Spread them on toast?"
      thw_lacuna_home: Ooh, there's a tongue. I *love* them, cheeky. Every one. Somebody's worst day, and I give it a shelf and a bit of sun. Who else ever loved a worst day?
    "You took a line off Captain Faelar that he never asked you to take. Who told you to?"
      thw_lacuna_home: Now who's been reading my labels? That one was for the gentleman. The Archivist. He has such lovely manners, and he never once flinched at my shadow.
  thw_lacuna_home: But here's me rattling on, and you standing there sore as a boil. Let's see to *you*, shall we? Everyone has one. Hold still for Mother.
  * She reaches toward you, toward a point a little above your heart, the way a person reaches into a cupboard they know. Her fingers close. Open. Close.
  fx dark
  * The hole on the floor behind her leans forward to look.
  fx light
  thw_lacuna_home: Oh.
  thw_lacuna_home: Oh, there's nothing to get hold of. You're not empty, are you, duck? Empty I'd know. Empty I'm fond of. You were never *filled in*.
  thw_lacuna_home: He'll want to hear about you. He's been looking for a gap like you for nine years.
  * Elowen's bow is in her hand. You did not see it get there.
  thw_elowen: You will give me my mother's memory. Then you will give back every jar in this house. Then you will leave my wood.
  thw_lacuna_home: Not in front of my patients, you won't. I've only just got them settled. If you must make a fuss, make it downstairs.
  * She picks up the kettle, steps backward into her own shadow as into a doorway, and is gone. Somewhere under the floor a latch lifts. In the corner, what you had taken for a cupboard stands open on a cellar stair, and a draught comes up it smelling of pickling-spice and other people's summers.
  thw_maelis: Has she gone for more tea? She is so good.
  thw_elowen: {wren}. I am going down. I should like it if you came, but I am going down.
  quest mq02 60

[script thw_larder_rub]
script:
  * Ghost-text on the cellar wall, under the limewash. Not Asteranean. Recent, in a round kindly hand gone ragged:
  * "MY NAME IS HANNAH LACE. I WAS MIDWIFE AT THORNE BY THE PALE. THERE WERE SIXTY-ONE OF THEM AND I CAUGHT EVERY ONE. I AM WRITING THIS DOWN BECAUSE HE SAYS IT WILL STOP HURTING SOON AND I WANT"
  * It stops there. Below, in the same hand, tidier: "Jam: 12 jars. Remember string."
  if party saffi
    saffi: Thorne. There's no Thorne on any map I ever... oh. Oh, no.
  if !thw_larder_rub_done
    set thw_larder_rub_done
    xp 200

[npc thw_lacuna]
name = Mother Lacuna
sprite = char.lacuna
face = face.lacuna
script:
  * The deepest room of the larder. Shelves to the roof, and on them jars beyond counting, each with its small turning light: a wedding, a drowning, a first frost, a slammed door. Mother Lacuna is going along a row with a duster, humming.
  thw_lacuna: I knew you'd come down. The cross ones always do. Mind where you put your elbows.
  thw_lacuna: This is the good shelf. That's a boy's dog, there. That's a burned loaf, would you believe; she carried on about that loaf for thirty years. That blue one is a whole war. I had to use the big jar.
  thw_lacuna: And every one of them *asked*, except the Captain's, and I've said sorry about that in my heart. Do you know what they looked like when it came out? Like someone had opened a window.
  thw_elowen: And afterward? Did you look at them afterward? Did you look at my mother, sitting in the sun, unable to say what she was happy about?
  thw_lacuna: I looked at her *before*, lovey. You didn't. You were busy being brave about your arm.
  * Elowen takes that like an arrow: without a sound, and without stepping back.
  choice
    "You were a midwife once. Hannah. I read the wall."
      * The duster stops.
      thw_lacuna: Hannah's on the shelf, duck. Top row, back. I can't reach her and I don't try. She was ever so sad. I'm not sad at all. That's the *proof* of it, don't you see? I'm the proof it works.
    "Last chance, Mother. Open the jars and walk away."
      thw_lacuna: Oh, bless. And have every one of those poor lambs upstairs wake up screaming? No. I'm a healer. I'll thank you to let me heal.
    "Enough talk."
      thw_lacuna: Well, that's rude, but it's honest. I do like an honest patient.
  thw_lacuna: You I can't empty, little gap. But your friends are full to the brim. Let's see who they are without the sore bits. Come to Mother.
  * The shawl of jars lifts around her like a hen's feathers. Behind her the hole stands up.
  battle mother_lacuna jar_thing jar_thing noflee
  run thw_lacuna_after

[script thw_lacuna_after]
script:
  * The jars on her shawl crack, one by one, and what is in them goes back to wherever such things go. Mother Lacuna sits down on an upturned crock, breathing hard, and for a moment she is only a tired woman in a cellar.
  thw_lacuna: There. There now. You've made me spill. He said you might come, the gentleman. He said, "Mother, if the gap comes, don't be brave." I never listen.
  thw_lacuna: I'll be off. I've a long walk and my feet aren't what they were. But you look at these shelves first, the pair of you, before you do anything grand. Every jar's a person who came to my door *crying* and went away *not*.
  thw_lacuna: Break them, and you'll hear it. All of it, all at once, the whole Glade. And then you'll know what I spared them, and you'll wonder if you were kind. You'll wonder for years. That's my present to you, duck.
  * She tips backward off the crock, into the hole that was her shadow, neatly, like a woman sitting down in a familiar chair. The hole closes after her. On the flagstones, where she sat, one small jar has rolled out of her shawl.
  give thw_jar_hers
  quest thw_hers 10
  * And on the nearest shelf, set apart from the others, a jar with a different label.
  give thw_jar_way
  thw_elowen: "Faelar, Captain. The way to the Root. Not asked for." This one she stole. There is no question to be had about this one.
  * She draws the stopper. The light comes out like breath on a cold day and hangs between you, and for a moment the cellar smells of leaf-mould and deep stone, and you both know a turning by a grey rock, and a hollow under a dead oak, and the long stair down.
  thw_elowen: It has gone home to him. But it passed through us on the way; I have it too, now, and so have you. North-west of the city, where the old king-oak stands dead. I could walk it blind.
  take thw_jar_way
  set thw_root_known
  * That leaves the shelves. Hundreds of small lights, each one somebody's worst day, asked for and given. Upstairs a dozen people are smiling at a pool.
  thw_elowen: My mother is on these shelves. I could find her jar. I know my own name when I see it written.
  thw_elowen: {wren}. I am a party to this. I cannot judge it. You are the only one in the wood with nothing in a jar. Say what is to be done, and I shall do it, and I shall hold you to it for the rest of my life.
  if party corwin
    corwin: I'd give a great deal not to remember Greywatch. I'd be a worse man without it. Both of those are true, lamplighter, and I'm no help to you at all.
  if party saffi
    saffi: One: they consented. Two: consent given to a predator in pain is not, strictly, consent. Three: I don't know. I don't know! Stop looking at me, I'm seventeen!
  if party brakka
    brakka: A debt you've forgotten is still a debt! Somebody still holds the other tag! Break the crockery, I say. But I'm not the one who'll have to hear them cry.
  choice
    "Break them. A grief is part of who they are. They get it back."
      run thw_smash
    "Leave them. They chose. It isn't ours to un-choose it."
      run thw_keep
  quest mq02 70
  xp 900
  rep wardens 5
  * The cellar is very quiet. The stair is where it was.
  warp thw_cottage K
  run thw_cottage_after

[script thw_smash]
script:
  set jars_smashed
  thw_elowen: Yes. Stand back from the shelves.
  * She does not use the bow. She walks along the rows with her arm out, as one walks along a fence with a stick, and sweeps them to the flags: a shelf, and a shelf, and a shelf.
  fx shake
  * The lights go up through the ceiling like sparks up a chimney.
  fx flash
  * For a moment there is no sound at all. Then, from the Glade overhead, it begins: one voice, and another, and then all of them. It is not screaming. It is worse and better than screaming. It is the sound of a great many people remembering how to weep.
  thw_elowen: That is my mother. The third voice. I would know it anywhere.
  thw_elowen: I have not heard her cry since I was ninety. I had forgotten that she does it angrily.
  rep wardens 10

[script thw_keep]
script:
  set jars_kept
  * Elowen is silent for the space of ten breaths. You count them.
  thw_elowen: You are saying that she asked, and that the asking was hers. You are saying that I do not own my mother's grief only because I am what it is about.
  thw_elowen: That is a defensible position. I shall try to forgive you for how defensible it is.
  * She goes along the shelves alone, reading labels, until she finds one. She takes it down, wraps it in her cloak, and puts it in her pack without showing it to you.
  thw_elowen: This one comes with me. I shall not open it. But I shall not leave it in a cellar, to be dusted.
  * She walks out of the deep room without looking back. Behind you both, the lights go on turning, on their shelves, in the dark.
  rep wardens -3

[script thw_cottage_after]
script:
  if jars_smashed
    * The cottage is full of noise. The warden on the bed is sitting up with his face in his hands. In the chair by the window, Maelis Ashbough is on her feet, both fists pressed to her mouth, staring at her daughter.
    thw_maelis: Elowen. Elowen. Your arm. Show me your arm.
    thw_elowen: It is no worse, Mother. It has not been worse for nine days.
    thw_maelis: Show me!
    * Elowen unlaces her sleeve. Her mother takes the bare forearm in both hands, turns it, reads what is not there, and makes a sound like something tearing.
    thw_maelis: I left you. I sat in that chair and I asked her to make me leave you. What kind of...
    thw_elowen: The kind who watched for a year first. I know what you asked. I was told. Sit down. You are shaking.
    thw_maelis: I am *angry*. I am so angry. I had forgotten how much room it takes.
    thw_elowen: Yes. That is you. Welcome home.
    * Outside, by the pool, people are holding on to each other. Some are holding on to the stones. Nobody is smiling, and for the first time since you came into the Thornwald, nobody looks lost.
  else
    * Upstairs, nothing has changed. The kettle has boiled dry. Maelis Ashbough looks round from the window as you come up the stair.
    thw_maelis: Oh! You startled me. Has the healer gone out? She will be back. Would you like to sit? The light is lovely just now.
    thw_elowen: No. Thank you. We cannot stay.
    thw_maelis: What a pity. You have such a look of someone I... no. It's gone. Safe road, dear.
    * Elowen stops in the doorway with her back to the room. Her hand is flat against the frame.
    thw_elowen: Safe road.
    * By the pool the patients are still smiling at the water. One of them waves.
  thw_elowen: The Root, {wren}. North-west, past the city. Before I have time to think about any of this.

# ----------------------------------------------------------------------
# The Hollow King's Root
# ----------------------------------------------------------------------

[script thw_root_rub_1]
script:
  * The root-wall takes your rubbing like paper. Row on row of names come up, cut small and deep, some in Sylvar leaf-hand and some in a script far older:
  * "THESE WENT DOWN TO BE READ AND CAME UP REEVE." Forty names. The last is AELIN THISTLEDOWN. Below it, space has been left.
  if party elowen
    elowen: She came this way with all her arm still on her. I wish that I had known her then. I wish that she had.
  if !thw_root_rub_1_done
    set thw_root_rub_1_done
    xp 250

[script thw_root_rub_2]
script:
  * Ghost-text in the heartwood, the letters running with the grain:
  * "HERE ROOTED AUR, WHO WAS KING OF THE WOOD IN THE FIRST WRITING AND WAS NOT SCRAPED, FOR THE KNIFE TURNED IN THE GRAIN. HE WAS LET TO DIE INSTEAD. HE HAS NOT FINISHED."
  if party saffi
    saffi: First Writing. He's older than Asterane. He's older than *death*, strictly; they hadn't written it in yet. No wonder he's taking his time over it.
  if party brakka
    brakka: "The knife turned in the grain." HA! Good timber. I take back a third of what I said about trees.
  if !thw_root_rub_2_done
    set thw_root_rub_2_done
    give seed_will

[script thw_root_wardens]
script:
  * Three grey wardens stand in the passage with their backs to you, facing a blank wall of root, as sentries face a gate. Their quivers are empty. They have been standing here a long time.
  if party elowen
    elowen: Third patrol. They did not lose their way. They found it. They walked down here by the one line the witch could not reach, the oath under the oath: keep the Root.
    elowen: Wardens! You are relieved. Stand down.
    * One grey head turns. There is nothing in the face, and then, for an instant, there is a soldier in it, very tired.
    elowen: I see. You cannot stand down. You have forgotten how it is done. Then I must relieve you as I can.
  else
    * One grey head turns. There is nothing in the face at all.
  battle faded_warden faded_warden faded_warden noflee
  * They go quietly. Three leaf-brooches ring on the root floor, one after another, like a small bell struck three times.
  if party corwin
    corwin: Held a post nobody remembered giving them, against nothing, till they wore through. I'd have liked to buy those three a drink. I'd have liked to be those three, once.
  xp 400

[script thw_root_knight]
script:
  * The passage opens on a hall of roots where white flowers grow without light. Among them move the King's gardeners: armour grown rather than forged, thorn-shears for hands, and behind them a crowned dryad who tends the flowers and is not pleased to see boots among them.
  if party elowen
    elowen: These are not Faded. These are simply doing their work. I have some sympathy. I have also an appointment.
  if party saffi
    saffi: For the record, I walked AROUND the flowers. I want that noted. I want that in the minutes.
  battle thorn_knight thorn_knight briar_mother noflee
  * The thornwood armour roots itself where it falls and at once begins, patiently, to bud. Past the hall the stair goes down once more, and the air that comes up it is warm, and smells of rain on bark.
  xp 600

[npc thw_hollow_king]
name = The Hollow King
sprite = char.ghost
face = face.folk.ghost.3
script:
  if thw_king_done
    * The dead oak dreams on. Somewhere far above, a single green bud has opened on a branch that has been bare for two thousand years.
    "The Hollow King": YOU AGAIN, LITTLE UNWRITTEN. I HAVE NOTHING ELSE. GO AND BE ILLEGIBLE SOMEWHERE THAT NEEDS IT.
    choice
      "Set us at the door of Ilvanwy, if you would."
        "The Hollow King": HM. THE STAIRS ARE HARD ON SHORT LEGS. VERY WELL.
        fx dark
        warp ilv_city A
      "Dream well, old king."
        "The Hollow King": I DREAM OF LEAVES. IT IS ALL I EVER WANTED TO DREAM OF.
    end
  * The bottom of the Root. A chamber the size of a cathedral, and it is all one thing: the inside of a dead oak's heart. In the far wall the grain gathers into a face, vast, crowned with broken boughs, its eyes two knots that have been closed since before the moon had a name.
  * In the hollow of the crown, where a jewel would be, something small and green is shining.
  * The eyes open. It takes some time. Dust comes down.
  "The Hollow King": WARDEN. I KNOW YOUR TREAD. YOU COME DOWN LIGHTER THAN YOU OUGHT. SOMEONE HAS BEEN AT YOUR ARM.
  thw_elowen: Someone is at all our arms, King Aur. I am Elowen Ashbough. I bring one to be read.
  "The Hollow King": THEN STAND IT IN THE LIGHT.
  * There is no light. Nevertheless you step forward, and the great knots turn upon you, and you feel it: the attention of something that has read every root and every ring of a forest for longer than there have been words.
  * It goes over you once. It stops. It goes over you again, slowly, like a man patting his pockets.
  "The Hollow King": HM.
  "The Hollow King": I HAVE READ FORTY REEVES. I READ THE FIRST AXE THAT EVER CAME INTO MY WOOD, AND THE MAN BEHIND IT, AND HIS CHILDREN TO THE NINTH DEGREE. I READ YLFE HERSELF WHEN SHE HID HER FEATHER IN MY CROWN, AND SHE BLUSHED.
  "The Hollow King": YOU I CANNOT READ. THERE IS A PLACE WHERE YOU STAND, AND IT IS WARM, AND IT HAS NO NAME ON IT.
  choice
    "I'm sorry. I'd be read if I could."
      "The Hollow King": DO NOT APOLOGISE. IT IS THE FIRST NEW THING THAT HAS HAPPENED TO ME SINCE I DIED.
    "People keep telling me that. I'm beginning to take it personally."
      "The Hollow King": HRRM. HRRM. HRRM. THAT WAS LAUGHING. I AM OUT OF PRACTICE. MIND THE DUST.
    "Then you can't refuse me the way you'd refuse a Reeve. Give me the Plume."
      "The Hollow King": THAT IS EITHER LAW OR IMPUDENCE. IN MY DAY THERE WAS NO DIFFERENCE.
  "The Hollow King": HEAR ME. THE FEATHER WAS LEFT WITH ME BECAUSE I AM HARD TO SCRAPE. THE KNIFE TURNED IN MY GRAIN ONCE. BUT THE ONE WHO COMES NOW DOES NOT CUT. HE UNWRITES. I HAVE FELT MY WARDENS GO OUT ABOVE ME LIKE CANDLES, AND I COULD NOT SO MUCH AS DROP A BRANCH ON HIM.
  "The Hollow King": WHAT CAN BE READ CAN BE STRUCK OUT. SO I SHALL GIVE THE FEATHER TO WHAT CANNOT BE READ. IT IS NOT WISDOM. IT IS ONLY THE LAST MOVE I HAVE.
  "The Hollow King": BUT I WAS A KING, AND KINGS LIKE TO KNOW WHAT THEY ARE BUYING. WILL YOU BE TRIED, LITTLE NAMELESS? NOT TO THE DEATH. I HAVE HAD ENOUGH OF THAT TO KNOW IT IS OVERRATED.
  choice
    "Try me."
      "The Hollow King": GOOD. COME AND SHOW AN OLD STUMP WHAT GROWS WHERE NOTHING WAS PLANTED.
      battle hollow_king_shade noflee nolose
      if won
        "The Hollow King": ENOUGH! ENOUGH. HRRM. HRRM. YOU HAVE KNOCKED A KNOT OUT OF MY CROWN. KEEP IT. I HAVE NOT BEEN SO WELL BEATEN SINCE THE WORLD BEFORE LAST.
        give thw_kingswood
        xp 1500
      else
        * You come to yourself on the root floor. Nothing is broken. The great face is regarding you with something like fondness.
        "The Hollow King": SAP AND STUBBORNNESS. YOU FELL DOWN FOUR TIMES AND GOT UP FIVE. I DO NOT KNOW HOW THAT IS DONE. IT WILL SERVE.
        heal
        xp 500
    "I'd rather not fight a tree in its own house. Will you take my word instead?"
      "The Hollow King": YOUR WORD. FROM ONE WITH NO NAME TO SWEAR BY. THAT IS A VERY SMALL COIN.
      "The Hollow King": ... I FIND I WILL TAKE IT. THE LARGE COINS HAVE ALL PROVED FALSE.
      xp 500
  * Far overhead something creaks, like a ship turning at anchor. The broken crown bows. The small green light drifts down out of it, slowly, as a leaf falls on a day without wind, and comes to rest in your open hand.
  * It is a feather. It is the green of the first shoot after a fire. It is warm, and where its tip brushes the dead root at your feet, the root puts out one white thread of new growth.
  give plume_leaf_item
  set plume_leaf
  set thw_king_done
  fx flash
  if jars_smashed
    "The Hollow King": WARDEN. I HEARD MY GLADE WEEP TODAY. IT HAS NOT WEPT PROPERLY IN A YEAR. A WOOD THAT CANNOT GRIEVE CANNOT GROW; ASK ANY GARDENER. TELL YOUR REEVE THE OAKS WILL MARCH WHEN THE NAMELESS ONE CALLS.
  else
    "The Hollow King": WARDEN. MY GLADE IS QUIET. TOO QUIET; IT SITS ON MY ROOTS LIKE SNOW. THAT WAS A MERCY OR A COWARDICE AND I AM TOO DEAD TO SAY WHICH. CARRY IT CAREFULLY.
  thw_elowen: King Aur. One question, and I shall go. My script. Will it come back?
  "The Hollow King": NO.
  "The Hollow King": WHAT IS UNWRITTEN IS UNWRITTEN. BUT LOOK AT YOUR ARM, CHILD, AND TELL ME WHERE THE EDGE IS.
  * Elowen unlaces her sleeve. The bare skin runs from wrist to elbow, as it did on the Greenway. At the elbow, where the last line thins to nothing, there is a new stroke: one, short, very black.
  thw_elowen: That was not there this morning. That is today. That is... "went down to the Root with one who could not be read."
  thw_elowen: It is writing again. Slowly. Near you, it is writing again.
  if jars_kept
    thw_elowen: I am still angry with you, {wren}. I wish that to be understood. I am going to be angry with you from close by, for as long as it takes.
  else
    thw_elowen: {wren}. I have been a warden of this wood for a hundred and seventy years. I should like, if the company will have me, to be a warden of something that walks.
  choice
    "Then walk with us. As long as you like."
      thw_elowen: That may be three hundred years. I shall try to be worth the provisions.
    "You're already eating our bread. It'd be awkward to stop now."
      thw_elowen: It is very poor bread. I stay in spite of it.
    "We need your bow. Come."
      thw_elowen: That is honest. I have had enough of kindly people for one season.
  if party corwin
    corwin: One down. Hesper named three within reach. I'd say well done, lamplighter, but I've been a soldier too long. I'll say: next.
  if party saffi
    saffi: It's a primary feather. Left wing. I'm fairly sure. Can I hold it? I won't hold it. I'm going to hold it.
  quest mq02 100
  xp 1200
  rep wardens 10
  gold 800
  run plume_check
  "The Hollow King": NOW GO UP, BEFORE I GROW SENTIMENTAL AND SPROUT. I CAN SET YOU AT THE DOOR OF THE BOUGH-CITY, IF YOU HAVE NO LOVE OF STAIRS.
  choice
    "Set us at the door, and thank you."
      fx dark
      warp ilv_city A
    "We'll walk. There's a wood up there worth looking at."
      "The Hollow King": THERE IS. I GREW IT.
