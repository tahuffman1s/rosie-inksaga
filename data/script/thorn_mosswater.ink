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
desc = A silk cocoon the size of a hen's egg. It is a little warm. If you hold it to your ear, you can hear something humming inside.

[item msw_drawing]
name = Tansy's Drawing
kind = key
price = 0
desc = Ink on a piece of flour sack. It shows two girls holding hands, one tall and one short. Both have vines drawn up one arm.

[item ilv_leaf_token]
name = Miri's Leaf
kind = key
price = 0
desc = A pressed oak leaf. A child has written on it: "TANSY. I AM TOLD WE ARE FRIENDS. I SHALL COME AT THE NEXT MARKET AND FIND OUT."

[item msw_honey]
name = Twill's Honeycake
kind = use
use = heal 150
price = 60
desc = Made with Thornwald heather honey, oats, and a secret of Gammer Twill's. Restores 150 HP.

[item thw_jar_ferry]
name = Jar: "The day of the ferry"
kind = key
price = 0
desc = A glowing jar with a memory in it. The label says: "Sedge, H., ferryman. The day of the ferry. ASKED FOR. He did cry so."

[item thw_jar_debt]
name = Jar: "What B.A. owes"
kind = key
price = 0
desc = A glowing jar with a memory in it. The label says: "Marsh, wid. What Bryn Alder owes her. Asked for by B.A. and PAID FOR. (She was asleep, bless her.)"

[quest msw_ferry]
name = The Day of the Ferry
kind = side
region = The Thornwald
level = 13
stage 10 = Hob Sedge, ferryman of Mosswater, went to the Weeping Glade in grief and came back whistling. His wife Nell wants to know what the healer took from him. It will be in a jar somewhere in the healer's house.
stage 20 = You have the jar: "The day of the ferry". Open it for Hob in the ferryman's house, or leave it with Nell at the well to keep until he asks.

[quest msw_debt]
name = Paid For
kind = side
region = The Thornwald
level = 13
stage 10 = A jar from the healer's larder holds Widow Marsh's memory of a debt. It was taken while she slept. Bryn Alder of the Trade Post owed her the money, and he paid for it to be taken. Return the jar to the widow in her house, or hear what Bryn has to say.

[quest msw_moths]
name = Moth-Light
kind = side
region = The Thornwald
level = 11
stage 10 = Pim lights Mosswater's lamps with lantern-moths. The wood is closed, and her moths have died out. She needs three cocoons from the Moving Paths. (Ithil, the moth-ward on the landing at Ilvanwy, may also want them.)

[quest msw_drawing]
name = A Human Arm
kind = side
region = The Thornwald
level = 10
stage 10 = Tansy of Mosswater has drawn vines on her arm to match her Sylvar friend Miri, who has stopped coming to market. Carry Tansy's drawing to Miri in Ilvanwy.
stage 20 = Miri has forgotten Tansy. The writing about that summer has faded off her arm. She has sent a leaf. Bring it to Tansy in Mosswater and decide what to tell her.

[quest msw_bear]
name = The Bear Who Had Not Eaten
kind = bounty
region = The Thornwald
level = 14
stage 10 = A bear has raided Gammer Twill's hives eleven nights in a row. It is in the trees at the north-east corner of Mosswater. Kestrel of the Lodge will pay to have it driven off. Bears are said to like travel bread.
stage 20 = The bear is gone. Tell Kestrel, by the bridge in Mosswater.

# ----------------------------------------------------------------------
# On the green
# ----------------------------------------------------------------------

[npc msw_dunstan]
name = Dunstan Pike
sprite = char.farmer
face = face.folk.farmer.1
script:
  if plume_leaf
    msw_dunstan: The Sylvar are back at market. Eleven of them came on Thursday. One asked my name and wrote it on a leaf, in case she forgot it. That was nice of her.
  elif thw_path_open
    msw_dunstan: You went up the Greenway and came back safe. The tinker got an arrow through his hat. Whatever you said to the Sylvar, it worked.
  else
    msw_dunstan: I look after the hedges here. See that forest? Six weeks ago it closed. Nobody can get in.
    msw_dunstan: There was no quarrel and no message. Market day came, and the Sylvar didn't. The tinker went up the Greenway to ask. He came back with an arrow through his hat, and a polite note pinned to it, saying sorry.
    choice
      "What do you think happened?"
        msw_dunstan: When a neighbour stops calling, he's either cross or he's ill. And they didn't sound cross.
      "They sent an apology on an arrow?"
        msw_dunstan: Yes, in lovely handwriting. The Sylvar may shoot at you, but they're never rude.
      "I'm going up there."
        msw_dunstan: Then wear an old hat.

[npc msw_thessaly]
name = Thessaly
sprite = char.sylvar_f
face = face.folk.sylvar_f.2
script:
  if plume_leaf
    msw_thessaly: I have been home. My sister did not know me at first, but then she did. I came back because somebody should keep the stall. And I like it here.
  elif thw_path_open
    msw_thessaly: You have been in the forest. I can smell heart-oak on your coats. Is the choir still singing at dusk? ... You do not want to say. Thank you. I understand.
  else
    msw_thessaly: I came out to sell bowstaves on a Tuesday. On Wednesday the wood closed, with me on this side. I have tried the Greenway four times. The path always brings me back to this table.
    msw_thessaly: So I keep a stall. I have nine bows and some tea. I can see my own country from here, but I cannot go home.
  if party elowen
    elowen: Thessaly of the Rowan-stair. Your sister asks about you every morning. She forgets each time, and we have to tell her again where you are.
    msw_thessaly: Then tell her tomorrow that I am well. And the day after. Thank you, warden.
  choice
    "Let me see what you have."
      shop msw_sylvar_stall
    "Why did the wood close?"
      msw_thessaly: When I left, my uncle could not read the top of his own arm. He laughed about it. A week later he was not laughing. I do not know how he is now.
      msw_thessaly: We Sylvar write our lives on our skin, so that nobody can take them from us. Now the writing is fading. We never thought that could happen.
    "Another time."

[npc msw_orla]
name = Orla Fenn
sprite = char.merchant
face = face.folk.merchant.7
script:
  if plume_leaf
    msw_orla: Bowstaves, leaf-lacquer and moth-silk, all in on Thursday! I was so glad to see her that I didn't even haggle. That's never happened before.
  else
    msw_orla: I buy from the Sylvar and sell to Highcalder. Now I've nothing to sell. Would you like to buy a table? It's a very good table.
    if party saffi
      saffi: You could sell other things. One: local honey. Two: river clay. Three...
      msw_orla: Three, I could sit here and be lectured by a scholar. Go on, I'm not busy.

[npc msw_jory]
name = Jory
sprite = char.villager_m
face = face.folk.villager_m.2
script:
  if thw_path_open
    msw_jory: The cart's still loaded, and I'm still here. The horse likes it. I don't think he wants to leave now.
  else
    msw_jory: That cart's been loaded for Highcalder for six weeks. It's mostly cheese. I can't leave till the Sylvar goods come, and they aren't coming. The cheese smells terrible.
    if party corwin
      corwin: I've smelled worse in the barracks. How bad is it?
      msw_jory: The horse won't stand next to it.

[npc msw_tansy]
name = Tansy
sprite = char.child_f
face = face.folk.child_f.3
script:
  if q.msw_drawing == 100
    if msw_tansy_truth
      msw_tansy: I'm drawing everything we did. The frog, and the day we fell in. When Miri comes I'll show her, and then she'll know it all again. I've written FROG on the frog.
    else
      msw_tansy: Market day's Thursday. I've washed my arm and drawn the vines again, neater. She'll laugh. She always laughs at my vines.
    end
  if q.msw_drawing == 20
    * Tansy sees the leaf in your hand and jumps up.
    msw_tansy: That's from Miri! That's her writing! What does she say? Is she cross with me? Why didn't she come?
    choice
      "She isn't cross. She's forgotten that whole summer, and you with it. She wants to be friends again."
        set msw_tansy_truth
        * Tansy reads the leaf. She bites her lip. She reads it again.
        msw_tansy: "I am told we are friends." Somebody had to TELL her.
        msw_tansy: ... All right. We made friends once, and we can do it again. I know all her jokes now. It'll be quicker.
        rep wardens 3
      "She's been busy up there. She says she'll come at the next market."
        * Tansy reads the leaf. She frowns at one line, but she does not ask about it.
        msw_tansy: I knew it. I knew she wouldn't just stop coming.
    take ilv_leaf_token
    quest msw_drawing 100
    xp 300
    give seed_luck
    end
  if q.msw_drawing == 10
    msw_tansy: Have you found her yet? She's a bit taller than me. She's ninety. She says that's the same as nine.
    end
  * A girl of about nine is sitting on the bank with her left sleeve pushed up. She is drawing vines on her arm in ink. Some of the vines have faces.
  msw_tansy: Don't tell my mam. It's so I match my friend Miri. She's a Sylvar, and hers are real. Hers say things. Mine just say "Tansy" a lot. It's the only word I can write.
  msw_tansy: She comes every market with her da, and we go and look for frogs. But she's missed six markets now. I think I did something wrong. I don't know what.
  choice
    "I may be going into the wood. I could carry her a message."
      msw_tansy: Would you? Wait. Wait! Don't go!
      * She tears a square from a flour sack and draws on it for some time. Then she blows on the ink and holds it out to you.
      msw_tansy: That's us. I'm the short one. Tell her I'm sorry for whatever it was.
      give msw_drawing
      quest msw_drawing 10
    "I like the vines. Especially the ones with faces."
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
      msw_nell: He went up to the grave this morning before it was light, and told the boy about the eels. Last night he cried on my apron for an hour. I've got my husband back.
    else
      msw_nell: It's on the dresser, behind the good plates. He asked me this morning what the light was. I said it was a jar of glow-worms. He said "that's nice" and went off whistling. One day he'll ask again, and I'll tell him.
    end
  if has thw_jar_ferry
    if q.msw_ferry < 20
      quest msw_ferry 20
    * Nell Sedge looks at the jar in your hands. Then she reads the label and puts her hand to her mouth.
    msw_nell: "The day of the ferry." Yes. That would be it.
    msw_nell: Our Wat was on the ferry that day. He was eleven. The spring flood turned it over. Hob got four people out and went back for a fifth, but it wasn't Wat. He didn't know. He's never forgiven himself.
    msw_nell: And now he doesn't remember. He whistles. Last week he asked me why we keep a child's boots by the door.
    choice
      "He should have it back. I'll take it in to him."
        msw_nell: He's in the house. Go now, please. And thank you. I wouldn't have dared to do it.
      "Keep it for him, Nell, until he asks for it himself."
        * She takes the jar carefully in her apron.
        msw_nell: I can do that. Give it here.
        msw_nell: He'll ask. He keeps looking at those boots. Here, this isn't much. It was Wat's. He won it at the cattle fair.
        take thw_jar_ferry
        add thw_jars_returned 1
        quest msw_ferry 100
        give lucky_coin
        xp 500
      "I need to think about it."
        msw_nell: Think, then. But don't take too long. I'm starting to like him cheerful, and I feel bad about it.
    end
  if q.msw_ferry == 10
    msw_nell: It'll be in a jar. Everybody says she keeps the memories in jars, like plums.
    end
  msw_nell: They say you're going into the wood. There's a healer at the Weeping Glade, a human woman. If you get that far, tell me what she's really like.
  msw_nell: My Hob walked up there in the spring, before the wood closed. He'd been sad for eleven years. He came back whistling. We've been married thirty years, and I'd never heard him whistle.
  msw_nell: He doesn't go up to the grave any more. He doesn't seem to know there is one. Everyone says I ought to be glad.
  choice
    "If I find what she took from him, I'll bring it to you."
      msw_nell: Would you? I don't know what I'd do with it. But I want to be the one who decides.
      quest msw_ferry 10
    "At least he's happy now. Isn't that good?"
      msw_nell: That's what I tell myself at night. But we buried our boy together, and now I'm the only one who knows it.
      quest msw_ferry 10
    "It's not my business."
      msw_nell: No. That's what everyone says.

[npc msw_ambrose]
name = Old Ambrose
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  if plume_leaf
    msw_ambrose: Go and look at the statue's leaf. The gold line on it has been dull since before I was born, and this morning it's bright. I didn't polish it. I'm eighty-one. I don't polish.
  else
    msw_ambrose: That's the shrine of Ylfe, the goddess who paints the leaves. Humans made the statue. They got the leaf wrong, and the Sylvar took forty years to tell them.
    msw_ambrose: I've left a honeycake here every evening since the wood closed. Every morning it's still there. Something from that wood always used to take it. That's how I know things are bad.
    if party elowen
      elowen: It was the squirrels, grandfather. But they were OUR squirrels.
      msw_ambrose: I know it was the squirrels, miss. I still leave the cake.

[script msw_shrine_rub]
script:
  * You rub the base of the statue. Pale letters show up, in two kinds of writing. One is square and human, and the other is Sylvar.
  * "RAISED BY THE FOLK OF MOSSWATER IN THANKS FOR THE HARD WINTER'S BREAD." Under it, smaller: "The leaf is a beech. We are oak people. But it was kindly meant and we have grown fond of it. A."
  if party elowen
    elowen: "A." That is the Reeve's writing, from four hundred years ago. She must have forgotten it by now. I shall remember it for her.
  if !msw_shrine_done
    set msw_shrine_done
    xp 120
    give well_water 2

[npc msw_dog]
name = A Brown Dog
sprite = char.dog
face = face.folk.dog.3
script:
  * The dog is lying beside a patch of white ground, the size and shape of a cottage. It looks up at you and wags its tail twice. Then it looks back at the white.
  if party corwin
    corwin: It's waiting for someone.
  if !msw_dog_fed
    choice
      "Share a bit of travel bread." if has travel_bread
        take travel_bread
        set msw_dog_fed
        * The dog eats the bread and licks your hand. Then it goes back to watching the white ground.
      "Leave it be."

[npc msw_sylvar_buyer]
name = Ivrel
sprite = char.sylvar_m
face = face.folk.sylvar_m.3
script:
  msw_sylvar_buyer: I have come to market. I have looked at a cheese. It has been here for six weeks, I am told, and so I have not come too near it.

[npc msw_sylvar_seller]
name = Rushlin
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  msw_sylvar_seller: Moth-silk, leaf-lacquer, bowstaves. The people here keep asking me how I am. I had forgotten that they do that.

[npc msw_wick]
name = Wick
sprite = char.villager_m
face = face.folk.villager_m.0
script:
  msw_wick: Whose dog is that?
  msw_wick: I've lived next door to that bit of ground all my life, and there's never been anything on it. But I've got a spare key by my door that doesn't fit my lock. And every Sunday I cut two slices of pie and carry one out here. I don't know why.
  choice
    "Somebody lived there and was erased. You were their friend."
      msw_wick: ... That's a cruel thing to say. I'm going indoors. ... And I'm going to keep that key. Just in case you're right.
      scene leave msw_wick
    "What sort of pie?"
      msw_wick: Mutton. I don't even like mutton. Somebody must have.
    "I don't know."

[npc msw_twill]
name = Gammer Twill
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.msw_bear == 100
    if msw_bear_fed
      msw_twill: You FED it? You fed the brute and sent it away? Well! Good for you. Here, there's always more cake.
    else
      msw_twill: You hit it? Good. I'd have done it myself, but I've got a bad hip.
  elif q.msw_bear >= 10
    msw_twill: It's in the north-east corner, behind the shrine, with its head in my best hive. You'll hear it. It hums while it eats.
  else
    msw_twill: Eleven nights that bear's been in my hives! And every night it looks as if it's never seen a hive before in its life!
    msw_twill: Talk to the Lodge girl by the bridge. She's put up a notice. I'm paying half of it in cake.

[npc msw_chicken]
name = A Hen
sprite = char.chicken
face = face.folk.chicken.0
script:
  * The hen looks at you. It goes back to pecking.

[npc msw_kestrel]
name = Kestrel
sprite = char.knight
face = face.folk.knight.7
script:
  if q.msw_bear == 100
    msw_kestrel: The bear's gone, the hives are safe, and Gammer Twill has stopped shouting at me. Good job. The Lodge at Ilvanwy has a bigger board than mine, if you get up there.
    end
  if q.msw_bear == 20
    if msw_bear_fed
      msw_kestrel: You FED it? You got rid of a Forgetful Bear with a trail of bread? That's not in the manual. I'm putting it in the manual.
    else
      msw_kestrel: You drove it off? Good. It'll soon forget why its head hurts. With luck it'll forget the hives too.
    gold 260
    rep lodge 3
    xp 450
    give msw_honey 2
    quest msw_bear 100
    end
  if q.msw_bear == 10
    msw_kestrel: It's in the north-east corner, past the shrine. It's a Forgetful Bear, so it won't remember being chased off before.
    end
  msw_kestrel: I'm Kestrel, of the Wayfarers' Lodge. I'm the only member in Mosswater. They sent me to keep the Greenway safe for traders, and then the Greenway closed.
  msw_kestrel: If you're going into the forest, tell me something first. Do the wolves on the High Road still give you trouble? They do? Then go and practise on wolves. The things in there eat wolves.
  msw_kestrel: If you want work, there's a bear. It's a big one. It raids the hives because it can't remember that it's eaten. The Lodge pays two hundred and sixty gold.
  choice
    "I'll deal with the bear."
      msw_kestrel: It's very strong, but it isn't wicked. If you can do it without a sword, the Lodge pays the same.
      quest msw_bear 10
    "It forgets that it's eaten? I know men like that."
      msw_kestrel: So do I. Do you want the job?
      choice
        "Go on, then."
          quest msw_bear 10
        "Not today."
    "Not now."

[npc msw_bear]
name = A Very Large Bear
sprite = mon.bear
face = face.beast.bear
script:
  * A huge bear is sitting among the hives with its nose in one of them. It is humming. It looks at you in surprise.
  if party saffi
    saffi: That's Ursus immemor, the Forgetful Bear. It forgets everything after an hour. One: it thinks it has never eaten. Two: it will think so again tomorrow. Three: please don't make me set fire to it. It's got honey on its nose.
  if party brakka
    brakka: Now THAT is a bear! Look at its arms! Let me wrestle it. Go on. Best of three!
  choice
    "Lay a trail of travel bread away into the wood (3)." if has travel_bread 3
      take travel_bread 3
      scene put food 27,3
      scene put food 26,4
      scene put food 24,4
      * You lay pieces of bread in a line, away from the hives. The bear finds the first piece. It is delighted.
      scene walk msw_bear 24,4
      scene clear food
      scene leave msw_bear
      * It has gone after the rest of them, still humming. With luck, it will forget the way back.
      set msw_bear_fed
      quest msw_bear 20
    "Drive it off."
      battle forgetful_bear noflee nolose
      if won
        scene leave msw_bear
        * The bear has had enough. It takes a piece of honeycomb with it.
        quest msw_bear 20
      else
        * You wake up in the bracken with a headache and honey in your hair. The bear has gone back to the hive. It does not seem to remember you.
        heal
    "Back away slowly."

[npc msw_odo]
name = Odo
sprite = char.child_m
face = face.folk.child_m.1
script:
  msw_odo: Shh. I'm fishing. There's a pike in this pond called the Duke. He's a hundred years old, and nobody's ever caught him.
  if party brakka
    brakka: Fishing? That's not a sport, boy, that's WAITING. With a stick!
    msw_odo: It's a rod.
    brakka: ... How much does he weigh, this Duke?
    msw_odo: Twenty pound.
    brakka: Hm. Move over.
  elif party elowen
    elowen: There is no pike in this pond. The last one died in a hard frost when I was a hundred and forty. But there is a very old newt. You could call him the Duke.
    msw_odo: ... I'm still fishing.
  else
    msw_odo: You have to be patient. My da says I'm the most patient boy in Mosswater.

[npc msw_hale_wife]
name = Sib Hale
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if jars_smashed
    msw_hale_wife: I heard it all the way down here, that evening you were in the wood. It was people crying. My Hale said "that's the Glade, that's proper mourning, I've not heard that in a year". Then he cried too, and couldn't say why.
  elif thw_path_open
    msw_hale_wife: My husband's cutting wood again, as far as the first milestone. He says the trees up there watch him do it.
  else
    msw_hale_wife: I stand here in the evening and look at the wood. There used to be lights in it, moths and lanterns and the Sylvar with their little lamps. Now it's just dark.
    msw_hale_wife: I miss them.

# ----------------------------------------------------------------------
# Indoors
# ----------------------------------------------------------------------

[npc msw_innkeeper]
name = Marigold Fenn
sprite = char.innkeeper
face = face.folk.innkeeper.7
script:
  if plume_leaf
    msw_innkeeper: Three Sylvar came to the taproom last night and drank my worst cider. One asked if she could write my name on her arm, because I'd been kind. I went and cried in the pantry.
  else
    msw_innkeeper: Welcome to the Wet Boot. Mind your head on the beam. The Sylvar always had to. They're the only ones tall enough to hit it.
  choice
    "A room for the night."
      inn 15
    "Does anyone play cards?"
      msw_innkeeper: Granny Pell plays Blot by the fire. She says she's a beginner. She isn't.
      cards pell
    "What's the talk?"
      if jars_smashed
        msw_innkeeper: The healer's gone from the Glade. Half the room's glad of it. The other half had been meaning to go up and see her.
      elif jars_kept
        msw_innkeeper: The healer's gone from the Glade, but her patients are still sitting there, smiling. Hob Sedge says they look peaceful. When he said that, Nell Sedge left the room.
      elif thw_path_open
        msw_innkeeper: They say a lamplighter talked a Thornwarden out of a tree. Was that you?
      else
        msw_innkeeper: It's all about the wood. It's been closed six weeks. My sister Orla's got nothing to sell. And the last Sylvar who stayed here left without his change. They never do that. He must have forgotten it.
    "Nothing, thanks."

[npc msw_bard]
name = Lark Pennywhistle
sprite = char.bard
face = face.folk.bard.2
script:
  msw_bard: Do you know "The Nine Oaks"? Everyone knows it. The Sylvar taught it to us. We sing it at every wedding from here to Brindleford.
  msw_bard: "One for the root and two for the rain, three for the road that comes home again..." And so on up to nine. But last night I got to eight, with the whole room singing, and there was no ninth verse.
  msw_bard: When I forget a verse, I know I've forgotten it. This time I didn't notice, and nobody else did either. It took us a whole minute to remember that the song is called "The NINE Oaks".
  if q.ilv_verse == 100 and ilv_verse_sung
    msw_bard: ... And this morning I woke up singing it! "Nine for the name that the leaves will keep." It's back! I don't know how. I'm going to sing it every hour, so I don't lose it again.
  elif party saffi
    saffi: You didn't forget it. Somebody erased it, at the place the song comes from. Who taught it to you?
    msw_bard: The choir at Ilvanwy teaches it to everyone. So if it's gone, miss, it went from there first.

[npc msw_woodcutter]
name = Hale
sprite = char.villager_m
face = face.folk.villager_m.5
script:
  if thw_path_open
    msw_woodcutter: I took my axe up as far as the first stone. A Sylvar girl came and marked three trees for me. "These have agreed," she said. Agreed! I've been cutting trees for thirty years and never once asked them.
    msw_woodcutter: The wood splits very easily, though. Maybe I'll start asking.
  else
    msw_woodcutter: I'm a woodcutter, and I can't get into the wood. I've started on the furniture.
    if party corwin
      corwin: There's a seat here with three legs.
      msw_woodcutter: It used to have four. I got bored on Sunday.

[npc msw_bryn]
name = Bryn Alder
sprite = char.merchant
face = face.folk.merchant.1
script:
  if has thw_jar_debt and q.msw_debt < 100
    if q.msw_debt == 0
      quest msw_debt 10
    * Bryn Alder sees the jar on his counter and turns pale.
    msw_bryn: Where did you... no. Don't tell me. Put it under the counter, and keep your voice down.
    msw_bryn: All right. I owe the widow Marsh three hundred gold. I borrowed it four winters ago when my Jenny was sick. It paid for the doctor from Highcalder, who couldn't help her. Then it paid for her gravestone.
    msw_bryn: Then the wood closed, and I had no trade. Marsh started asking for the money. She was kind about it. So I went to that healer and asked her to make Marsh forget the debt. She laughed and said she'd do it for forty gold.
    if party saffi
      saffi: You had a memory taken out of somebody else's head? That's theft! That's fraud! I don't think there's even a law for it!
      msw_bryn: There you are, then. If there's no law.
    if party brakka
      brakka: You WIPED a DEBT? Out of the lender's HEAD? In Gravenhold we'd tie your beard to a cart and send it downhill!
      msw_bryn: I haven't got a beard.
      brakka: We'd WAIT until you did!
    msw_bryn: I'll give you two hundred and fifty for that jar, now. I'll put it on my top shelf, and nobody needs to know. She doesn't miss it. She's been so nice to me since. That makes me feel worse.
    choice
      "Take the gold. Hand Bryn the jar."
        take thw_jar_debt
        gold 250
        add thw_jars_returned 1
        set msw_debt_sold
        msw_bryn: Thank you. I'm not proud of this. I'll see her over the fence tomorrow, and she'll be nice to me, and I'll feel terrible. Good day to you.
        quest msw_debt 100
        xp 250
      "No. It goes back to her. Are you coming with me?"
        msw_bryn: Then I'm ruined. No, I won't come. I'll stay here and wait for her.
      "You owe three hundred, and you'd pay me two hundred and fifty?"
        msw_bryn: I know it makes no sense! I'm ashamed, that's all. I don't want her to find out.
    end
  if q.msw_debt == 100 and !msw_debt_sold
    msw_bryn: Marsh came in. I thought she'd call the law. She said, "Bryn, you fool, half of that was a present for Jenny, and you never let me say so." Then she bought a pound of candles and paid too much.
    msw_bryn: I owe her a hundred and fifty now, and I've said sorry. Thank you for making me do it. What would you like? I can't give it to you free, I've got debts.
  elif thw_path_open
    msw_bryn: I hear the Greenway's open to you. If you bring back any Sylvar goods, I'll buy them at a fair price.
  else
    msw_bryn: This is Alder's Trade Post. I'm out of Sylvar goods, but I still have the human half of the stock. Bread, tools, blades and remedies.
  choice
    "Show me your stock."
      shop msw_general
    "How's trade?"
      msw_bryn: I had forty-one Sylvar customers, and I knew every one of them. Now I have one carter with a cheese.
    "Nothing today."

[npc msw_marsh]
name = Widow Marsh
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if q.msw_debt == 100
    if msw_debt_sold
      msw_marsh: Bryn Alder brought me a basket of eggs this morning. He was bright red and wouldn't say why. Poor man. He's never been the same since Jenny died. I wish I could do something for him.
    else
      msw_marsh: He owes me a hundred and fifty now, and he'll pay it at a crown a week. And on Sundays he comes to dinner. He eats like a horse.
    end
  if has thw_jar_debt
    if q.msw_debt == 0
      quest msw_debt 10
    msw_marsh: What's this? "Marsh, wid." That's me, I'm a widow. "What Bryn Alder owes her." Bryn doesn't owe me anything. Does he? There is a blank place in my account book. I thought it was the damp.
    choice
      "It's yours. It was taken while you slept. Open it."
        scene fly light hero msw_marsh
        * Widow Marsh pulls out the stopper. The light runs up her sleeve and is gone.
        * She sits very still. Then she says a very bad word.
        msw_marsh: Three hundred gold! For four winters! And he had it taken out of my head while I SLEPT!
        msw_marsh: ... It was for Jenny. I remember now. He didn't want to take it, and I made him. I never meant to ask for half of it back. I'd have told him, but he never let me finish.
        msw_marsh: I'm going down to that shop. First I'm going to shout at him, and then I'm going to forgive him half. Here, dear. This is for bringing me my memory back.
        take thw_jar_debt
        add thw_jars_returned 1
        quest msw_debt 100
        gold 150
        give ring_will
        xp 500
        scene leave msw_marsh
      "Not yet. I want a word with Bryn first."
        msw_marsh: Then have it, and come back. That jar has my name on it, and I want it.
    end
  msw_marsh: Sit down, if you're staying. Mind the cat. He bites.
  if thw_path_open
    msw_marsh: You've been up to see the Sylvar. Are they well? ... No. I thought not. They'd have sent word.
  else
    msw_marsh: I lent a Sylvar girl a thimble in the year my husband died. She brought it back forty years later, with a note saying sorry for the delay. They never forget a thing like that. I'm worried about them.

[npc msw_cat]
name = Bishop
sprite = char.cat
face = face.folk.cat.2
script:
  * The cat looks at you, then at your boots, then away.

[npc msw_hob]
name = Hob Sedge
sprite = char.sailor
face = face.folk.sailor.1
script:
  if q.msw_ferry == 100
    if msw_ferry_opened
      msw_hob: Don't say you're sorry. It hurts, but it's MINE. His name was Wat. He was eleven, and he had a loud laugh. I say that out loud every morning now.
      msw_hob: I'm building the ferry again. Wider this time. He always said she should be wider.
    else
      msw_hob: Morning! Nell's got a jar of glow-worms on the dresser, have you seen it? It's pretty. I keep looking at it. It bothers me, and I don't know why.
    end
  if has thw_jar_ferry
    if q.msw_ferry < 20
      quest msw_ferry 20
    msw_hob: Hallo! What's that you've got? It glows. "Sedge, H., ferryman." Well, that's me! "The day of the ferry." What ferry? There's no ferry here. There's a bridge.
    * He says it cheerfully. On the wall behind him hangs a coil of old ferry rope. A child's wooden boat is tucked into it.
    if party corwin
      corwin: Lamplighter. I'd give my sword arm to forget like that man has. And I'm telling you: give him the jar.
    choice
      "It's yours, Hob. It's the worst day of your life. I think you need it."
        * Hob Sedge laughs, but he looks unsure. He takes the jar and pulls out the stopper.
        scene fly light hero msw_hob
        * The light goes into him. He puts the jar down on the table. He looks at the rope on the wall. He looks at the small boots by the door.
        msw_hob: Wat.
        * It is a long time before he can say anything else.
        msw_hob: I went back for the wrong one. The miller's wife was shouting, so I went to her. Wat didn't shout. He'd have been holding the rope and waiting for me, the way I taught him.
        msw_hob: And I paid a woman to take that away, so I could WHISTLE. Get out. ... No, wait. Thank you. Tell Nell... tell her to come in.
        scene come msw_nell msw_hob
        scene face msw_nell msw_hob
        scene face msw_hob msw_nell
        msw_nell: I'm in, Hob. I was at the door.
        take thw_jar_ferry
        add thw_jars_returned 1
        set msw_ferry_opened
        quest msw_ferry 100
        xp 600
        give boots_swift
      "Never mind. Wrong house."
        msw_hob: Right you are! Take care. Lovely day!
    end
  msw_hob: Morning! Or is it afternoon? Lovely, either way. I'm Hob. People call me the ferryman, so I suppose there was a ferry. There's a bridge now. It's a very good bridge.
  msw_hob: They tell me I had some bad years. Then I went to see the healer in the Glade, and she put me right. I couldn't tell you what was wrong. That's how good she is!
  if party elowen
    elowen: Ferryman. Whose are the small boots by your door?
    msw_hob: Those? I don't know. Nell won't have them moved. I can't think why.
    * Elowen bends down and sets the boots straight, side by side.

[npc msw_pim]
name = Pim
sprite = char.villager_f
face = face.folk.villager_f.5
script:
  if q.msw_moths == 100
    if msw_moths_pim
      msw_pim: Go out at dusk and look. There are moths in all seven lamps on the green. They hatched the night you brought them. I sat up with them.
    else
      msw_pim: The Ilvanwy moth-ward sent me a dozen grubs on a leaf, from your cocoons. There was a note: "From the lamplighter's cocoons, with interest." I'll have moths again soon!
    end
  if q.msw_moths == 10
    if has thw_cocoon 3
      msw_pim: Is that... let me hear. Oh, they're humming. All three! Oh, well done, you've kept them warm.
      choice
        "They're yours. Light the green again."
          take thw_cocoon 3
          set msw_moths_pim
          msw_pim: I will. All seven lamps by the new moon, you'll see! Here's my savings, and here's something my gran kept moths in. It's lucky. She lived to ninety.
          gold 300
          give dusk_ward
          xp 400
          quest msw_moths 100
        "Not yet. I want to ask at Ilvanwy first."
          msw_pim: The moth-ward? Ithil? Yes, she'll want them. Her moths have been dying too. Well, they're your cocoons. But please think of our green.
    else
      msw_pim: I need three cocoons. The moths spin them on the bottom of the path-markers in the Moving Paths, where it's warm. Keep them inside your coat. They mustn't get cold.
    end
  msw_pim: Shut the door quickly, the draught's bad for the moths. Oh. No. There aren't any now. I keep forgetting.
  msw_pim: I'm the lamp-keeper here. We don't use oil. We use lantern-moths from the wood, seven to a lamp. They glow all night if you give them sugar-water. The Sylvar brought me new cocoons every spring, but not this year. The last of the old moths died a week ago.
  msw_pim: You're a lamplighter too, aren't you? You've got a callus on your thumb from trimming wicks.
  choice
    "Apprentice lamplighter, from Hollowmere. We use oil, though."
      msw_pim: Oil! Well, somebody has to. No, I'm teasing. A lamp's a lamp.
      msw_pim: If you get into the wood, please bring me three cocoons. It's so dark on the green without them.
      quest msw_moths 10
    "Moths? Don't they just fly into each other?"
      msw_pim: All the time. They don't mind. Will you bring me three cocoons from the wood?
      quest msw_moths 10
    "I've enough errands."
      msw_pim: So had I, once. Now I've got a shed full of empty lanterns and nothing to do.
