# Mosswater: its people, shops and troubles. Writer: thorn.

[shop msw_general]
name = Alder's Trade Post
items = travel_bread tincture salve draught antidote eyewash lozenge ink_vial camp_kit smoke_bomb sword_3 knife_3 maul_3 heavy_3 light_3

[shop msw_sylvar_stall]
name = Thessaly's Stall
items = strong_tea well_water burn_balm bow_3 staff_3 robe_3 leaf_ward

[item thw_cocoon]
name = Lantern-Moth Cocoon
kind = key
price = 0
desc = A silk cocoon the size of a hen's egg, faintly warm. Hold it to your ear and something inside is humming one note.

[item msw_drawing]
name = Tansy's Drawing
kind = key
price = 0
desc = Oak-gall ink on a flour sack: two girls holding hands, one tall, one short. The tall one has vines drawn all up her arm. So, less skilfully, has the short one.

[item ilv_leaf_token]
name = Miri's Leaf
kind = key
price = 0
desc = A pressed oak leaf. On it, in a child's careful leaf-hand: "TANSY. I AM TOLD WE ARE FRIENDS. I SHALL COME AT THE NEXT MARKET AND FIND OUT."

[item msw_honey]
name = Twill's Honeycake
kind = use
use = heal 150
price = 60
desc = Thornwald heather honey, oats, and something Gammer Twill will not discuss. Restores 150 HP.

[item thw_jar_ferry]
name = Jar: "The day of the ferry"
kind = key
price = 0
desc = A glowing jar. The label, in a round hand: "Sedge, H., ferryman. The day of the ferry. ASKED FOR. He did cry so."

[item thw_jar_debt]
name = Jar: "What B.A. owes"
kind = key
price = 0
desc = A glowing jar. The label: "Marsh, wid. What Bryn Alder owes her. Asked for by B.A. and PAID FOR. (She was asleep, bless her.)"

[quest msw_ferry]
name = The Day of the Ferry
kind = side
region = The Thornwald
level = 13
stage 10 = Hob Sedge, ferryman of Mosswater, went to the Weeping Glade grieving and came back whistling. His wife Nell wants to know what the healer took. It will be in a jar somewhere in the healer's keeping.
stage 20 = You have the jar: "The day of the ferry". Open it for Hob in the ferryman's house, or leave it with Nell at the well to keep until he asks.

[quest msw_debt]
name = Paid For
kind = side
region = The Thornwald
level = 13
stage 10 = A jar from the larder holds Widow Marsh's memory of a debt, taken while she slept and paid for by the debtor: Bryn Alder of the Trade Post. Return it to the widow in her house, or hear what Bryn has to say.

[quest msw_moths]
name = Moth-Light
kind = side
region = The Thornwald
level = 11
stage 10 = Pim keeps Mosswater's lamps with lantern-moths, and with the wood closed her moths have died out. Three cocoons from the Moving Paths would start a new brood. (Ithil, the moth-ward on the landing at Ilvanwy, may also have a use for them.)

[quest msw_drawing]
name = A Human Arm
kind = side
region = The Thornwald
level = 10
stage 10 = Tansy of Mosswater has drawn vines on her arm to match her Sylvar friend Miri, who stopped coming to market. Carry Tansy's drawing to Miri in Ilvanwy.
stage 20 = Miri has forgotten Tansy; that summer has faded off her arm. She has sent a leaf. Bring it to Tansy in Mosswater and decide what to tell her.

[quest msw_bear]
name = The Bear Who Had Not Eaten
kind = bounty
region = The Thornwald
level = 14
stage 10 = A bear has raided Gammer Twill's hives eleven nights running. It is in the trees at the north-east corner of Mosswater. Kestrel of the Lodge will pay to have it driven off. Bears are said to be fond of travel bread.
stage 20 = The bear is dealt with. Tell Kestrel, by the bridge in Mosswater.

# ----------------------------------------------------------------------
# On the green
# ----------------------------------------------------------------------

[npc msw_dunstan]
name = Dunstan Pike
sprite = char.farmer
face = face.folk.farmer.1
script:
  if plume_leaf
    msw_dunstan: Sylvar at market again. Eleven of them Thursday. I counted, same as I count the geese. One of them asked my name and wrote it on a leaf, in case. I'd call that neighbourly, in a worrying sort of way.
  elif thw_path_open
    msw_dunstan: You went up the Greenway and you came back down it with your hat on. That's more than the tinker managed. Whatever you said to them, say it again on market day.
  else
    msw_dunstan: I'm hayward here. I mind hedges. That, there, is the biggest hedge in the world, and six weeks ago it grew shut.
    msw_dunstan: No quarrel. No message. Market day came and they didn't. Tinker went up the Greenway to ask and came back with an arrow through his hat and a very civil apology pinned to it.
    choice
      "What do you think happened?"
        msw_dunstan: I think when a neighbour stops calling, either he's cross or he's ill. And they didn't sound cross.
      "An apology. On an arrow."
        msw_dunstan: Lovely handwriting. That's the Sylvar. They'll shoot at you, but they'll never be rude.
      "I'm going up there."
        msw_dunstan: Then wear a hat you don't mind about.

[npc msw_thessaly]
name = Thessaly
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  if plume_leaf
    msw_thessaly: I have been home. I climbed the stair and my sister knew me, the second time. I came back down. Somebody should keep the stall, and I find I have grown used to a horizon.
  elif thw_path_open
    msw_thessaly: You have been in. I can smell heart-oak on your coats. Tell me one thing and I shall not ask another: is the choir still singing at dusk? ... You hesitate. Thank you. That is an answer.
  else
    msw_thessaly: I came out to sell bowstaves on a Tuesday. On Wednesday the wood was closed, with me on this side of it. I have tried the Greenway four times. The path brings me back to this table. It is very polite about it.
    msw_thessaly: So I keep a stall. I have nine bows, some tea, and a view of my own country that I am not permitted to walk into.
  if party elowen
    elowen: Thessaly of the Rowan-stair. Your sister asks after you each morning. She has to be told each morning where you are.
    msw_thessaly: Then tell her tomorrow that I am well. And the day after. Thank you, warden.
  choice
    "Let me see what you have."
      shop msw_sylvar_stall
    "Why did the wood close?"
      msw_thessaly: When I left, my uncle could not read the top of his own arm. He laughed about it. A week later he was not laughing. I do not know what a month has done.
      msw_thessaly: We write our lives on our skin so that they cannot be taken from us. It did not occur to anyone that the skin might be the thing that was taken.
    "Another time."

[npc msw_orla]
name = Orla Fenn
sprite = char.merchant
face = face.folk.merchant.7
script:
  if plume_leaf
    msw_orla: Bowstaves, leaf-lacquer, moth-silk, as of Thursday. And do you know, I didn't haggle? First time in my life. Paid what she asked and said thank you. I must be sickening for something.
  else
    msw_orla: I buy from the Sylvar and sell to Highcalder. That is the whole of my trade, and at present I've got half of it. Would you like to buy a table? It's a very good table. It has nothing on it.
    if party saffi
      saffi: You could diversify. One: local honey. Two: river clay. Three...
      msw_orla: Three, I could sit here and be lectured by a schoolgirl. Go on, I'm not busy.

[npc msw_jory]
name = Jory
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if thw_path_open
    msw_jory: Still loaded. Still here. The horse has got used to the view. I think he'd take it badly now if we went anywhere.
  else
    msw_jory: That cart's been loaded for Highcalder six weeks. Cheese, mostly. I can't leave till the Sylvar goods come to go on top, and the Sylvar goods aren't coming, and the cheese is developing a personality.
    if party corwin
      corwin: I've served under worse. What rank's the cheese?
      msw_jory: Sergeant, I'd say. Another week and it'll be giving orders.

[npc msw_tansy]
name = Tansy
sprite = char.child_f
face = face.folk.child_f.3
script:
  if q.msw_drawing == 100
    if msw_tansy_truth
      msw_tansy: I'm drawing it all down. Everything we did. The frog. The day we fell in. So when Miri comes I can read it to her and she'll have it again. It's not the same as remembering. But it's not nothing, is it?
    else
      msw_tansy: Market day's Thursday. I've washed my arm and done the vines again, neater. She'll laugh. She always laughs at my vines.
    end
  if q.msw_drawing == 20
    * Tansy sees the leaf in your hand before you have said a word, and is on her feet.
    msw_tansy: That's from Miri! That's her writing, she does her Ts like little trees! What does she say? Is she cross with me? Why didn't she come?
    choice
      "She isn't cross. She's forgotten, Tansy. Not just you. That whole summer came off her arm. She wants to learn you again."
        set msw_tansy_truth
        * Tansy reads the leaf. Her lip goes; she bites it still. She reads the leaf again.
        msw_tansy: "I am told we are friends." She had to be *told*.
        msw_tansy: ... All right. All right. I learned her once, I can do it twice. I know all her jokes now. I'll be ever so quick.
        rep wardens 3
      "She's been kept busy up there. She says she'll come at the next market."
        * Tansy reads the leaf, frowning over one line of it, and decides not to understand that line.
        msw_tansy: I knew it. I knew she wouldn't just stop. People don't just stop.
    take ilv_leaf_token
    quest msw_drawing 100
    xp 300
    give seed_luck
    end
  if q.msw_drawing == 10
    msw_tansy: Have you found her yet? She's about my size but taller. She's ninety. She says that's the same as nine.
    end
  * A girl of nine or so is sitting on the bank with her left sleeve pushed up. She has drawn vines up her arm in oak-gall ink, wrist to elbow, with her tongue between her teeth. Some of the vines have faces.
  msw_tansy: Don't tell my mam. It's so I match. My friend Miri's got real ones; hers say things. Mine just say "Tansy" a lot, I only know the one word.
  msw_tansy: She comes every market with her da and we go and look for frogs. Only she hasn't come for six markets. I think I did something. I don't know what I did.
  choice
    "I may be going into the wood. I could carry her a message."
      msw_tansy: Would you? Wait. Wait! Don't go!
      * She tears a square from a flour sack, draws on it furiously for some time, blows on the ink, and holds it out with both hands.
      msw_tansy: That's us. That's me, I'm the short one. Tell her I'll say sorry for whatever it was.
      give msw_drawing
      quest msw_drawing 10
    "The vines suit you. Especially the ones with faces."
      msw_tansy: That one's a frog. That one's also a frog. I'm good at frogs.
    "It won't wash off, you know."
      msw_tansy: Good.

[npc msw_nell]
name = Nell Sedge
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if q.msw_ferry == 100
    if msw_ferry_opened
      msw_nell: He was up at the grave before light. He's there now, I expect, telling the boy about the eels. He came in last night and cried on my apron for an hour and I thought: there you are. There's my husband. I'd forgotten his nose goes red.
    else
      msw_nell: It's on the dresser, behind the good plates. He asked me this morning what the light was. I said a jar of glow-worms. He said "that's nice" and went off whistling. One day he'll ask properly. I'll know the day.
    end
  if has thw_jar_ferry
    if q.msw_ferry < 20
      quest msw_ferry 20
    * Nell Sedge looks at the jar in your hands for a long time before she will read the label. Then she reads it, and puts the back of her wrist against her mouth.
    msw_nell: "The day of the ferry." Yes. That'd be it. That'd be all of it, in there, no bigger than a pot of dripping.
    msw_nell: Our Wat was on the rope that day. Eleven years old. The spring flood took the ferry sidelong and Hob got four passengers out and went back in for the fifth, and it wasn't the fifth he should have gone for. He'd no way to know. He's known it every day since.
    msw_nell: And now he doesn't. He whistles. He asked me last week why we keep a child's boots by the door.
    choice
      "He should have it back. I'll take it in to him."
        msw_nell: He's in the house. Do it quick and I'll have the kettle on after. And thank you. I'd not have had the nerve.
      "Keep it, Nell. On a shelf. For the day he asks for it himself."
        * She takes the jar in her apron as if it were an egg, or a coal.
        msw_nell: I can do that. I can mind it. I've minded the rest of it eleven years; one more jar's no weight.
        msw_nell: He'll ask. He's not a man who can leave a pair of boots unexplained. Here. It's not much. It was Wat's; he won it at the cattle fair.
        take thw_jar_ferry
        add thw_jars_returned 1
        quest msw_ferry 100
        give lucky_coin
        xp 500
      "I need to think about it."
        msw_nell: Think, then. But not long. I keep catching myself liking him cheerful, and I don't care for what that makes me.
    end
  if q.msw_ferry == 10
    msw_nell: It'll be in a jar. Everybody says she keeps them in jars. Like plums.
    end
  msw_nell: You're for the wood, they say. If you get as far as the Weeping Glade, there's a healer there. Human woman. Tell me if she's what they say she is.
  msw_nell: My Hob walked up there in the spring, before the wood shut. Went up grey as a ghost; eleven years he'd been grey. Came back whistling. Whistling! I've been married to that man thirty years and he can't whistle.
  msw_nell: He doesn't go up to the grave any more. He doesn't seem to know there's a grave. I ought to be glad. Everyone says I ought.
  choice
    "If I find what she took from him, I'll bring it to you."
      msw_nell: Would you. I don't know that I'd know what to do with it. But I'd rather have the choosing than not.
      quest msw_ferry 10
    "Thirty years and he's finally learned to whistle. Some would call that progress."
      msw_nell: Some didn't bury our boy with him. But I take your meaning, and it's the same thing I tell myself at night.
      quest msw_ferry 10
    "It's not my business."
      msw_nell: No. Nor anyone's, seemingly.

[npc msw_ambrose]
name = Old Ambrose
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if plume_leaf
    msw_ambrose: The gilded vein on the statue's leaf. Go and look. It's been dull as a spoon since before I was born, and this morning it's bright. I didn't polish it. I'm eighty-one; I don't polish.
  else
    msw_ambrose: That's Ylfe's shrine. The Illuminator. Humans made the statue and the Sylvar corrected the leaf. Took them forty years to mention it was wrong.
    msw_ambrose: I've left a honeycake every evening since the wood shut. Every morning it's still there. That's how I know it's serious. Something in that wood has always taken the honeycake.
    if party elowen
      elowen: It was the squirrels, grandfather. But they were *our* squirrels.
      msw_ambrose: I know it was the squirrels, miss. A man can know a thing and still leave a cake.

[script msw_shrine_rub]
script:
  * You rub the plinth beside the statue. Pale letters come up through the stone, in two hands: one square and human, one flowing.
  * "RAISED BY THE FOLK OF MOSSWATER IN THANKS FOR THE HARD WINTER'S BREAD." And under it, smaller: "The leaf is a beech. We are oak people. But it was kindly meant and we have grown fond of it. A."
  if party elowen
    elowen: "A." That is the Reeve's hand. Four centuries ago. She wrote a joke on a human shrine and has, I expect, forgotten it. I shall remember it for her.
  if !msw_shrine_done
    set msw_shrine_done
    xp 120
    give well_water 2

[npc msw_dog]
name = A Brown Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * The dog is lying with its chin on its paws at the edge of a patch of white ground, the size and shape of a cottage. It looks up when you come near, thumps its tail twice, and looks back at the white.
  if party corwin
    corwin: Waiting on someone. Dogs don't forget; nobody told them they were supposed to.
  if !msw_dog_fed
    choice
      "Share a bit of travel bread." if has travel_bread
        take travel_bread
        set msw_dog_fed
        * The dog eats politely, licks your hand once, and goes back to its watch. You have the feeling you have been thanked and dismissed.
      "Leave it be."

[npc msw_wick]
name = Wick
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  msw_wick: Whose dog is that?
  msw_wick: I've lived next door to that bit of ground all my life. Never been anything on it. Chalk, I suppose. But I've got a spare key on my nail by the door that doesn't fit my door, and I keep cutting two slices of pie on a Sunday and carrying one out here.
  choice
    "Somebody lived there. They were erased. You were their friend."
      msw_wick: ... That's a cruel thing to say to a man. That's a cruel thing, and I'm going to go indoors, and I'm going to hang that key back up where it was. Just in case you're right.
    "What sort of pie?"
      msw_wick: Mutton. I don't even like mutton. Somebody must.
    "Whose dog indeed."

[npc msw_twill]
name = Gammer Twill
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.msw_bear == 100
    if msw_bear_fed
      msw_twill: Fed it! Fed the brute and sent it off with a pat! Well. I've done the same with three husbands. Here, there's always more cake.
    else
      msw_twill: You thumped it. Good. I'd have thumped it myself but I've a hip.
  elif q.msw_bear >= 10
    msw_twill: North-east corner, behind the shrine, with its head in my best skep. You'll hear it. It hums while it eats.
  else
    msw_twill: Eleven nights! Eleven nights that bear's been in my hives, and every night it looks at me as if it's never seen a hive before in its life. It isn't stealing. It's *discovering*. I could forgive stealing.
    msw_twill: Talk to the Lodge girl by the bridge. She's got a notice out. I've put up half the bounty in cake.

[npc msw_chicken]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
script:
  * The hen regards you with one eye, then the other, and finds no improvement.

[npc msw_kestrel]
name = Kestrel
sprite = char.knight
face = face.folk.knight.7
script:
  if q.msw_bear == 100
    msw_kestrel: Bear's gone, hives are standing, Gammer Twill has stopped shouting at me in particular. I'd call that a job. The Lodge at Ilvanwy keeps a better board than I do, if you get up there.
    end
  if q.msw_bear == 20
    if msw_bear_fed
      msw_kestrel: You *fed* it. You led a Forgetful Bear out of the parish with a trail of bread, like a child in a tale. That's not in the manual. I'm putting it in the manual.
    else
      msw_kestrel: Drove it off? Good. It'll have forgotten why its head hurts by supper, and with luck it'll have forgotten the hives as well.
    gold 260
    rep lodge 3
    xp 450
    give msw_honey 2
    quest msw_bear 100
    end
  if q.msw_bear == 10
    msw_kestrel: North-east corner, past the shrine. It's a Forgetful Bear, so don't expect it to learn from experience. It hasn't so far.
    end
  msw_kestrel: Kestrel. Wayfarers' Lodge, Mosswater chapter. I am the Mosswater chapter. I was posted here to keep the Greenway safe for traders, and then the Greenway resigned.
  msw_kestrel: A word, since you look set on going in. The things under those trees want a party that's seen ten or a dozen real fights. If you're greener than that, turn round, walk the High Road a week and come back.
  msw_kestrel: And if you want work in the meantime: there's a bear. It's a big one, with a lost look, and it raids the hives because it cannot remember having eaten. Two hundred and sixty gold from the Lodge and the gratitude of a very angry old woman.
  choice
    "I'll deal with the bear."
      msw_kestrel: It's stronger than it looks, and it looks like a barn. But it isn't wicked. If you find a way that doesn't need a sword, the Lodge pays the same.
      quest msw_bear 10
    "A bear that forgets it's eaten. I know men like that."
      msw_kestrel: So do I. I arm-wrestle most of them. Do you want the job?
      choice
        "Go on, then."
          quest msw_bear 10
        "Not today."
    "Not now."

[npc msw_bear]
name = A Very Large Bear
sprite = char.dog
face = face.folk.dog.3
script:
  * A bear the size of a hay-cart is sitting among the wreck of a hive with a skep on its head like a hat. It is humming. It looks at you with an expression of mild, total surprise, as if you, the hive and the morning had all just been invented.
  if party saffi
    saffi: Ursus immemor. They lose everything older than an hour. One: it genuinely believes it has never eaten. Two: it will believe that again tomorrow. Three: please do not make me set fire to it, it has a hat.
  if party brakka
    brakka: Now THAT is a bear! Look at the arms on it! Let me wrestle it. Go on. Best of three!
  choice
    "Lay a trail of travel bread away into the wood (3)." if has travel_bread 3
      take travel_bread 3
      * You break the bread and lay it, piece by piece, off between the trees. The bear watches the first piece. It discovers the first piece. It is delighted. It discovers the second.
      * By the tenth it is out of sight, still humming. With luck, by the time it forgets the bread it will also have forgotten the way back.
      set msw_bear_fed
      quest msw_bear 20
    "Drive it off."
      battle forgetful_bear noflee nolose
      if won
        * The bear sits down hard, looks at its paws, looks at you, and visibly decides that this is a bad place where bad things happen. It lumbers off north. The skep is still on its head.
        quest msw_bear 20
      else
        * You wake in the bracken with a headache and honey in your hair. The bear has gone back to the hive. It does not appear to remember you.
        heal
    "Back away slowly."

[npc msw_odo]
name = Odo
sprite = char.child_m
face = face.folk.child_m.1
script:
  msw_odo: Shh. I'm fishing. There's a pike in this pond called the Duke and he's a hundred years old and he's never been caught.
  if party brakka
    brakka: Fishing! That's not a sport, boy, that's WAITING. With a stick!
    msw_odo: It's a rod.
    brakka: It's a stick with ambitions. ... What's he weigh, this Duke?
    msw_odo: Twenty pound.
    brakka: Hm. Move over.
  elif party elowen
    elowen: There is no pike in this pond. There has not been since the frost of my hundred-and-fortieth year. There is, however, a very old newt. You may call him the Duke if you wish.
    msw_odo: ... I'm still fishing.
  else
    msw_odo: You have to be patient. My da says I'm the most patient boy in Mosswater. He says it through the door, mostly.

[npc msw_hale_wife]
name = Sib Hale
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if jars_smashed
    msw_hale_wife: I heard it. All the way down here, on the wind, the evening you were in the wood. Like geese, but it was people. My Hale put down his cup and said "that's the Glade, that's proper mourning, I've not heard that in a year". And then he cried himself, the great lump, and couldn't say why.
  elif thw_path_open
    msw_hale_wife: My husband's cutting again, as far as the first mile-stone. Says the trees up there watch him do it. I said: good, somebody should.
  else
    msw_hale_wife: I stand here of an evening and look at the wood. It used to have lights in it. Moths, lanterns, the Sylvar going to and fro with their little lamps. Now it's just dark with trees in.
    msw_hale_wife: You notice a neighbour most when the window's unlit.

# ----------------------------------------------------------------------
# Indoors
# ----------------------------------------------------------------------

[npc msw_innkeeper]
name = Marigold Fenn
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if plume_leaf
    msw_innkeeper: Sylvar in the taproom last night. Three of them, drinking my worst cider with every sign of scholarship. One asked could she write my name on her arm, as I'd been kind. I said I charge extra for that. I didn't. I cried in the pantry.
  else
    msw_innkeeper: The Wet Boot. Named for the ford, before the bridge. Mind your head on the beam; the Sylvar always did, and they were the only ones tall enough to need to.
  choice
    "A room for the night."
      inn 15
    "What's the talk?"
      if jars_smashed
        msw_innkeeper: That the healer's gone from the Glade and took her comfort with her. Half the room says good riddance. The other half had been meaning to go up and see her. Nobody's saying which half they're in.
      elif jars_kept
        msw_innkeeper: That the healer's gone from the Glade, but her patients are sat there yet, smiling. Hob Sedge says they looked peaceful. Nell Sedge left the room when he said it.
      elif thw_path_open
        msw_innkeeper: That a lamplighter talked a Thornwarden out of a tree. I said I'd believe it when the lamplighter paid for a drink. Well?
      else
        msw_innkeeper: The wood. It's only ever the wood. Six weeks shut. My sister Orla's got a stall with nothing on it and my best room's had no one in it since a Sylvar gentleman left without his change. He's never done that. They *count*.
    "Nothing, thanks."

[npc msw_bard]
name = Lark Pennywhistle
sprite = char.bard
face = face.folk.bard.2
script:
  msw_bard: Do you know "The Nine Oaks"? Everyone knows "The Nine Oaks". It's the song the Sylvar taught us; we sing it at every wedding from here to Brindleford.
  msw_bard: "One for the root and two for the rain, three for the road that comes home again..." And so on up to nine. Only I got to eight last night, with the whole room singing, and there wasn't a ninth.
  msw_bard: Not forgotten. I've forgotten verses; you feel the hole. This was smooth. Eight oaks, the end, as if it had always been eight. It took the room a full minute to notice the song was called something else.
  if q.ilv_verse == 100 and ilv_verse_sung
    msw_bard: ... And this morning I woke up with it in my mouth. "Nine for the name that the leaves will keep." There it was, like a coin in an old coat. Don't ask me how. I'm singing it every hour till I'm sure it's stopped moving.
  elif party saffi
    saffi: That's not forgetting, that's redaction. Somebody struck the verse at the source. Songs have sources. Who taught it to you?
    msw_bard: The choir at Ilvanwy teaches it to everyone. If it's gone anywhere, miss, it's gone from there first.

[npc msw_woodcutter]
name = Hale
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if thw_path_open
    msw_woodcutter: I took the axe up as far as the first stone. A Sylvar girl came out of nowhere and marked me three trees. "These have agreed," she says. Agreed! I've been felling thirty years and never once asked.
    msw_woodcutter: Wood splits clean as butter, mind. I may start asking.
  else
    msw_woodcutter: Woodcutter. In a town with a wood. That I can't cut. I've started on the furniture.
    if party corwin
      corwin: There's a seat here with three legs.
      msw_woodcutter: Used to have four. I got restless on Sunday.

[npc msw_bryn]
name = Bryn Alder
sprite = char.merchant
face = face.folk.merchant.1
script:
  if has thw_jar_debt and q.msw_debt < 100
    if q.msw_debt == 0
      quest msw_debt 10
    * Bryn Alder sees the jar on his counter and goes the colour of his own tallow candles.
    msw_bryn: Where did you... no. Don't say. Put it under the counter. Lower your voice.
    msw_bryn: All right. All *right*. I owe the widow Marsh three hundred. I borrowed it four winters back when my Jenny was sick, for the physician from Highcalder, who was no use, and then for the stone, which at least stays where it's put.
    msw_bryn: Then the wood shuts and the trade stops, and Marsh starts mentioning it. Kindly. Over the fence. And there's this healer who takes away what hurts. So I asked could she take away what hurts *me* out of somebody else. She laughed like a kettle and said for forty gold she could.
    if party saffi
      saffi: You had a memory removed from your *creditor*. That's fraud. That's fraud by, by neurological embezzlement! I don't think there's even a statute!
      msw_bryn: There you are, then. If there's no statute.
    if party brakka
      brakka: You WIPED a DEBT? Out of the lender's HEAD? In Gravenhold we'd braid your beard to a cart and send the cart downhill!
      msw_bryn: I haven't got a beard.
      brakka: We'd WAIT.
    msw_bryn: I'll give you two hundred and fifty for that jar, now, and it goes on my top shelf and nobody's the worse. She doesn't miss it. She's been sweet as a nut to me since. That's the cruel part. I liked it better when she nagged.
    choice
      "Take the gold. Hand Bryn the jar."
        take thw_jar_debt
        gold 250
        add thw_jars_returned 1
        set msw_debt_sold
        msw_bryn: You're a sensible sort. I'll sleep tonight. I'll sleep, and I'll see her over the fence tomorrow being pleasant at me, and I'll want to crawl under the step. Good day to you.
        quest msw_debt 100
        xp 250
      "No. It goes back to her. You can come with it or not."
        msw_bryn: Then I'm ruined, and I'll thank you to watch it happen. No. No, I won't come. I'll stand here and stock shelves and listen for the door.
      "Two hundred and fifty to hide a three-hundred debt. You're not even good at this."
        msw_bryn: I'm a shopkeeper in a town with no trade! If I were good at it I'd be somewhere else!
    end
  if q.msw_debt == 100 and !msw_debt_sold
    msw_bryn: She came in. Marsh. Stood right there. I thought she'd have the law on me. She said, "Bryn, you fool, half of that was a present for Jenny and you never let me say so." Then she bought a pound of candles and overpaid.
    msw_bryn: I owe her a hundred and fifty and an apology. The gold I can find. What'll you have? It's on... no, it isn't on the house, I've debts. But I'll serve you civilly.
  elif thw_path_open
    msw_bryn: Greenway's open to you, I hear. If you're coming back down it, I buy Sylvar goods at a fair price, and by fair I mean I'll weep while I pay it.
  else
    msw_bryn: Alder's Trade Post. Sylvar goods a speciality, which is why the shelves have that airy look. I've still got the human half of the stock. Rope, bread, iron, remedies.
  choice
    "Show me your stock."
      shop msw_general
    "How's trade?"
      msw_bryn: I had forty-one Sylvar customers and I knew every one by the left arm. Now I have a carter with a cheese. Ask me again when you want to see a grown man bite a ledger.
    "Nothing today."

[npc msw_marsh]
name = Widow Marsh
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.msw_debt == 100
    if msw_debt_sold
      msw_marsh: That Bryn Alder brought me round a basket of eggs this morning, red as a beet, and wouldn't say why. Poor man. He's never been right since Jenny. I do wish I could do something for him.
    else
      msw_marsh: A hundred and fifty he owes me, and he'll pay it at a crown a week and feel every one, which is as it should be. And on Sundays he'll come to dinner, which is also as it should be. I had forgotten I was owed a friend as well as a sum.
    end
  if has thw_jar_debt
    if q.msw_debt == 0
      quest msw_debt 10
    msw_marsh: What's this? "Marsh, wid." That's me, I'm a wid. "What Bryn Alder owes her." Bryn doesn't owe me anything. Does he? There's a blank in my account book I took for damp.
    choice
      "It's yours. It was taken while you slept. Open it."
        * Widow Marsh draws the stopper with the briskness of a woman who has opened a great many jars. The light goes up her sleeve like a mouse.
        * She sits very still. Then she says a word that makes the cat leave the room.
        msw_marsh: Three hundred gold! Four winters! And that... he had it lifted out of my head like a splinter out of a thumb! *While I slept!*
        msw_marsh: ... For Jenny. Oh, I remember now. I pressed it on him. He didn't want to take it. And half of it I never meant to see again; I told my late husband's portrait so that very night. I'd have told Bryn, if he'd ever once let me finish a sentence about it.
        msw_marsh: I am going down to that shop. I am going to frighten him out of ten years' growth, and then I am going to forgive him half. In that order. Here, child. That's for bringing an old woman her own mind back.
        take thw_jar_debt
        add thw_jars_returned 1
        quest msw_debt 100
        gold 150
        give ring_will
        xp 500
      "Not yet. I want a word with Bryn first."
        msw_marsh: Then have it, and come back. I don't like a thing with my name on it going about in strange pockets.
    end
  msw_marsh: Sit, if you're stopping. Mind the cat; he bites the unrighteous, and he's a broad view of who that is.
  if thw_path_open
    msw_marsh: You've been up to the tree-folk. Are they keeping well? ... No. I thought not. They'd have sent word. They always sent word, with a pot of something.
  else
    msw_marsh: I lent a Sylvar girl a thimble in the year my husband died. She brought it back forty years on with a note saying sorry for the delay. *That* is a people you can do business with. I don't like this silence. It isn't like them.

[npc msw_cat]
name = Bishop
sprite = char.cat
face = face.folk.cat.2
script:
  * The cat looks at you, then at your boots, then away, having formed a broad view.

[npc msw_hob]
name = Hob Sedge
sprite = char.sailor
face = face.folk.sailor.1
script:
  if q.msw_ferry == 100
    if msw_ferry_opened
      msw_hob: Don't say you're sorry. I had it out, like a tooth, and you've put it back, and it aches, and it's *mine*. His name was Wat. He was eleven. He'd a laugh like a gate. I've said that out loud every morning since, and I'll say it every morning till I can't.
      msw_hob: I'm building the ferry again. Wider in the beam. He always said she wanted to be wider in the beam.
    else
      msw_hob: Morning! Nell's got a jar of glow-worms on the dresser, have you seen? Pretty thing. I keep looking at it. Can't think why it bothers me. Can't think why anything would.
    end
  if has thw_jar_ferry
    if q.msw_ferry < 20
      quest msw_ferry 20
    msw_hob: Hallo! What's that you've got? Glows, doesn't it. "Sedge, H., ferryman." Well, that's me! "The day of the ferry." What ferry? There's no ferry here. There's a bridge.
    * He says it cheerfully. On the wall behind him hangs a coil of ferry rope, tarred and neatly whipped, with a child's wooden boat tucked into it.
    if party corwin
      corwin: Lamplighter. I'd give my sword arm for what that man's got. And I'm telling you: give him the jar.
    choice
      "It's yours, Hob. It's the worst day of your life. I think you need it."
        * Hob Sedge laughs, uncertain, and takes the jar, and because he is an obliging man he pulls the stopper.
        * The light goes into him. He sets the jar down on the table very carefully. He looks at the rope on the wall. He looks at the small boots by the door.
        msw_hob: Wat.
        * It is some time before he can say anything else, and you do not try to make him.
        msw_hob: I went back for the wrong one. I went back for the miller's wife because she was shouting and he wasn't. He never shouted. He'd have been holding the rope and waiting for his da, quiet, the way I taught him.
        msw_hob: And I paid a woman to take that off me. I paid her so I could *whistle*. Get out. No. No, stop. Thank you. Get out. Tell Nell I'm... tell her to come in.
        take thw_jar_ferry
        add thw_jars_returned 1
        set msw_ferry_opened
        quest msw_ferry 100
        xp 600
        give boots_swift
      "Never mind. Wrong house."
        msw_hob: Right you are! Mind how you go. Lovely day for it, whatever it is.
    end
  msw_hob: Morning! Or is it afternoon? Lovely, either way. I'm Hob. I'm the ferryman. Well, I'm *a* man, and people say ferryman, I suppose there was a ferry. There's a bridge now. Marvellous thing, a bridge.
  msw_hob: I'd a bad year or ten, they tell me, and then I went up and saw the healer in the Glade and she sorted me out a treat. Couldn't tell you what was wrong. That's how good she is!
  if party elowen
    elowen: Ferryman. Whose are the small boots by your door?
    msw_hob: Those? Do you know, I haven't the least idea. Nell won't have them moved. Women are funny.
    * Elowen looks at him as she looked at the arrow in the path: measuring exactly how deep it has gone.

[npc msw_pim]
name = Pim
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.msw_moths == 100
    if msw_moths_pim
      msw_pim: Go out at dusk and look. Seven lamps on the green, and every one of them alive. They hatched the night you brought them; I sat up. You can't hurry a moth, but you can keep it company.
    else
      msw_pim: The Ilvanwy moth-ward sent me down a dozen grubs on a leaf, with a note. "From the lamplighter's cocoons, with interest." I didn't know Sylvar paid interest. I'd have banked with them years ago.
    end
  if q.msw_moths == 10
    if has thw_cocoon 3
      msw_pim: Is that... let me hear. Oh, they're humming. All three. Oh, you clever thing, you've kept them warm.
      choice
        "They're yours. Light the green again."
          take thw_cocoon 3
          set msw_moths_pim
          msw_pim: I will. Seven lamps by the new moon, you see if I don't. Here. That's my trimming money, and that's a thing my gran kept moths in; it's lucky, or anyhow she lived to ninety.
          gold 300
          give dusk_ward
          xp 400
          quest msw_moths 100
        "Not yet. I want to ask at Ilvanwy first."
          msw_pim: The moth-ward? Ithil? She'll want them, right enough. Her brood's been failing too. Well. They're your cocoons. I only ask you think of the green.
    else
      msw_pim: Three cocoons. They spin on the undersides of the path-markers in the Moving Paths, where the wood's warm. Keep them inside your coat. A cold moth is a cross moth.
    end
  msw_pim: Careful of the door, you'll let the draught at them. Oh. No. There's nothing to let it at. I keep forgetting.
  msw_pim: I'm lamp-keeper here. Not oil; moths. Lantern-moths from the wood, seven to a lamp, and they'd glow all night for a saucer of sugar-water. The Sylvar brought me fresh cocoons every spring. This spring, nothing. The last of the old brood went out a week Tuesday.
  msw_pim: You've the look of the trade. That's a wick-trimmer's callus on your thumb.
  choice
    "Apprentice lamplighter. Hollowmere. Oil, though."
      msw_pim: Oil! Well, somebody has to. No, I'm teasing. A lamp's a lamp. It's only a way of saying to the dark: not yet.
      msw_pim: If you get into the wood, bring me three cocoons. From one keeper to another. A green with no lamps on it isn't a green, it's a field with ideas.
      quest msw_moths 10
    "Moths. For light. Do they not just fly at each other?"
      msw_pim: Constantly. It's called courtship. Will you bring me three cocoons out of the wood, or will you stand there being clever in my shed?
      quest msw_moths 10
    "I've enough errands."
      msw_pim: So had I, once. Now I've a shed full of empty lanterns and all the time in the world.
