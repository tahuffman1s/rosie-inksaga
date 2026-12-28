# What belongs to every wedding, the notes that turn up on the road, what the companions make of
# it all, and what people in the street say about lampshades. (The people who can be courted
# have a file each: heart_aldith.ink and so on. src/game/heart.rs says when they are run.)

[item paper_shade]
name = Paper Lampshade
kind = loot
price = 60
icon = icon.shade
desc = A plain one. Couples write both their names on it, and light the lamp at their wedding.

[item hrt_rowenna]
name = Rowenna
kind = charm
atk = 8
lck = 6
price = 0
icon = icon.bow
desc = A yew bow that Hazel made for somebody. It pulls to the left. So do you.

[stock hrt_shades]
shops = hlm_store brf_general hcl_general msw_general tmr_general zah_general grv_general cdf_general psb_general pdw_general ilv_simples lst_general
items = paper_shade

# ================================================================ the wedding

# He is at every wedding. Each side thinks that he belongs to the other.
[npc hrt_uncle]
name = Uncle Wilf
sprite = char.elder_m
face = face.folk.elder_m.3
script:
  hrt_uncle: Is there cake?

[script hrt_wed_words]
script:
  * Somebody's uncle is in the front row, with a hat on his knee. He waves to both of you.
  if party corwin
    corwin: I was asked to say something. I'm no hand at it. ...{wren} lit a lamp for me, when I'd have sooner sat in the dark. That's what they do. Look after each other. I've done.
  elif party brakka
    brakka: I'll be brief! I've seen {wren} walk into a dragon's bedroom with a lantern! I would trust this person with my hammer! I've finished! I'm not crying, it's the lamp oil!
  elif party elowen
    elowen: I am told that one wishes for something. I wish you a long page, and somebody to read it aloud to.
  elif party mari
    mari: In my city there were nine days of speeches. I always wanted to give a short one. Be kind to each other, please. Thank you.
  elif party nib
    nib: Nib has a poem! It has forty verses! Nib will do the last one. "...And that was why the pond was red. / Now kiss each other, Nib has said."
  elif party isolde
    isolde: Keep your name where people can see it. That's all I know about it.

[script hrt_wed_song]
script:
  * Then somebody's uncle stands up. He puts down his hat, shuts his eyes, and sings.
  if rand < 34
    * It is about a miller's daughter. It is quite nice. By the eleventh verse she has got as far as the gate.
    if party saffi
      saffi: How many are there? Is there a list? Can someone SEE the list?
    choice
      "Let him finish."
        * He finishes. The miller's daughter goes home by another way, and he sings that too.
      "Clap, very loudly."
        * Everybody claps. He bows. He thinks that they want it again.
  elif rand < 50
    * It is about a ship. It goes down in the second verse. There are seventeen more, one for each of the crew.
    if party nib
      nib: Nib respects this man.
    choice
      "Sing along."
        * You sing along. Then so does everyone else. They all drown together, at the top of their voices.
      "Give him a piece of cake."
        * He sings with the cake in his mouth. It is the bit about the cook.
  else
    * It is about how one should live. He has a good deal to say on it. A dog comes in, listens, and goes out again.
    if party brakka
      brakka: He's only at BREAKFAST! He's not even had LUNCH yet!
    choice
      "It's a lovely voice."
        * It was, probably, in about the year 1150.
      "Whose uncle is he?"
        * Nobody answers. One after the other, people look at the people next to them.
  * Afterwards you find out that he is nobody's uncle. He was at the last wedding, too, and at the one before. He has had three helpings, and he has left you a very good umbrella.

[script hrt_wed_friends]
script:
  if party saffi
    saffi: Three things. One: I'm happy for you. Two: I cried, but only on the left side. Three: if you ever get hurt, I know a spell for frogs.
  if party corwin
    corwin: I danced. Did you see? No? Good.
  if party elowen
    elowen: I have eaten something called trifle. I do not know what it was. I had it four times.
  if party brakka
    brakka: I've put my name down as a WITNESS! In STONE! If anyone asks, they'll need a cart!
  if party nib
    nib: Nib did not take any spoons. Nib wants that to be known. Before anybody counts.
  if party mari
    mari: There was a dog. He danced with me. He is a much better dancer than the ambassadors were.
  if party isolde
    isolde: Good. That was good. I'll take the first watch.

# ================================================================ what the companions say

[chat hrt_c_corwin]
where = road
when = heart.sweet and corwin_joined
script:
  corwin: You're whistling.
  choice
    "Am I?"
      corwin: Since the bridge. It's the same four notes.
    "I'm happy."
      corwin: Hm. I had a coat once that made me feel like that. A moth got it. Take no notice of me. Whistle.

[chat hrt_c_saffi]
where = road
when = heart.sweet and saffi_joined
script:
  saffi: So. You and them. I have questions. I've sorted them.
  choice
    "How many?"
      saffi: Eleven. The first one's "How?" The rest depend on it.
    "No."
      saffi: "No" to the questions, or "no" as in "no comment"? Because that's really an answer to number four.

[chat hrt_c_brakka]
where = road
when = heart.sweet and brakka_joined
script:
  brakka: Did you tell them what you DO? With the wolves and so on?
  choice
    "They know."
      brakka: And they still shave for you? Or comb, or whatever it is? HA! Marry that one!
    "I left out some of it."
      brakka: Which part?
      choice
        "The part with the wolves."
          brakka: That's nearly ALL of it!
        "The part with the dragon's bedroom."
          brakka: That's the BEST part!

[chat hrt_c_nib]
where = road
when = heart.sweet and nib_joined
script:
  nib: Nib has written your love poem for you. It is free. The second verse costs a penny.
  choice
    "Let's hear it."
      nib: "O you are like a lily, wet / the nicest one that I have met." ...The second verse is better.
    "I'll write my own."
      nib: That's what they all say. And then they rhyme "heart" with "heart".

[chat hrt_c_wed_elowen]
where = inn
when = heart.wed and elowen_joined
script:
  elowen: You put your hand out in your sleep. You do it on the left. I thought at first that you were feeling for your knife.
  choice
    "I miss home."
      elowen: Yes. I believe that is what it is for.
    "Sorry. Did I wake you?"
      elowen: I was on watch. It was quite pleasant. One could see that there was somebody it was for.

[chat hrt_c_wed_corwin]
where = inn
when = heart.wed and corwin_joined
script:
  corwin: When did you last write home?
  choice
    "On Tuesday."
      corwin: Good. What did you put?
      choice
        "That we're all well."
          corwin: We were hanging off a cliff on Tuesday.
        "About the cliff."
          corwin: ...You put in the CLIFF?
    "I've been busy."
      corwin: So was I, always. There's a pen in my bag. It's in the left boot.

# ================================================================ letters on the road

[chat hrt_n_aldith_1]
where = inn
when = heart.aldith.love == 4
script:
  * There is a note in the toe of your boot. You find it with your foot. It is from Aldith.
  "The note": THE LEFT HEEL WANTS DOING. DO NOT LET ANYBODY ELSE DO IT. COL SAYS HELLO. HE HAS GROWN. I SAY HELLO TOO.

[chat hrt_n_aldith_2]
where = inn
when = heart.aldith.love == 4 and level >= 14
script:
  * A carter has left something for you at the bar. It is a horseshoe with a rag round it. Aldith has written on the rag.
  "The rag": I MADE ONE TOO MANY. THE HORSE HAS ONLY FOUR FEET. IT IS NOT A LUCKY ONE, I DO NOT BELIEVE IN IT. HANG IT OVER WHERE YOU SLEEP.

[chat hrt_n_barnaby_1]
where = inn
when = heart.barnaby.love == 4
script:
  * There is something at the bottom of the bag, under where the pie was. It is from Barnaby.
  "The note": Dear {wren}, chapter one. It was a dark night, and the fishmonger could not sleep. He got up, and he read a book about gravel. Chapter two when you are home. B.

[chat hrt_n_barnaby_2]
where = inn
when = heart.barnaby.love == 4 and level >= 14
script:
  * A letter from Barnaby has caught up with you. It has been to three towns, and each of them has said something about the smell.
  "The letter": The goose has laid an egg! It turns out he is a lady! I have had to rewrite everything!

[chat hrt_n_tobias_1]
where = inn
when = heart.tobias.love == 4
script:
  * There is a scrap of chart paper in your hat. It has been there for three days, and nobody has told you.
  "The scrap": IF YOU CAN REED THIS YOU HAVE TAKEN YOUR HAT OF. GOOD NIGHT.

[chat hrt_n_tobias_2]
where = inn
when = heart.tobias.love == 4 and level >= 20
script:
  * There is a letter from Tobias. It is a drawing of a kitchen table with one chair pulled out. You can see the grain in the wood. Under it is one line.
  "The line": THIS IS WHERE YOU ARE NOT.

[chat hrt_n_thyra_1]
where = inn
when = heart.thyra.love == 4
script:
  * Two porters bring in a letter from Thyra. They ask where you want it. It breaks the table.
  "The slab": FURTHER TO MY LAST. I HAVE THOUGHT OF WHAT I SHOULD HAVE SAID ABOUT THE WINDOW. SEE OVER.
  * It takes four of you to see over. On the back it says: I MISS YOU. NOW TURN ME ROUND AGAIN.

[chat hrt_n_hazel_1]
where = inn
when = heart.hazel.love == 4
script:
  * You take off your left sock, and a tag falls out. It is in Hazel's small green writing.
  "The tag": THIS IS ONLY TO SAY THAT I PUT ONE IN THE OTHER SOCK ALSO.
  * The other one says: AND THAT I THINK OF YOU ON BOTH FEET.

[chat hrt_n_kessh_1]
where = inn
when = heart.kessh.love == 4
script:
  * You undo a knot in the strap of the waterskin. There is a grain of red sand in it. There is one in each of them, as it turns out. He must have done it with a claw.
  if party saffi
    saffi: Is that a letter? What does it say?
    choice
      "It says, 'Day four.'"
        saffi: That's the most romantic thing I've ever heard. It's also the shortest.
      "It's private."
        saffi: It's a grain of SAND.

[chat hrt_n_hesk_1]
where = inn
when = heart.hesk.love == 4
script:
  * There is a letter from Hesk, sewn into the lining of your cloak, so that nobody else can get at it. You had to cut the cloak.
  "The letter": ALL QUIET. ONE HERON. DEALT WITH IT. HE HAS GOT MY OTHER HAT. ARE YOU SLEEPING NEAR A DOOR? WHICH SIDE DOES IT OPEN? H.

[chat hrt_n_soraya_1]
where = inn
when = heart.soraya.love == 4
script:
  * A letter from Soraya has come with a merchant. He wants two gold for bringing it. On the outside it says: DO NOT GIVE HIM MORE THAN ONE.
  "The letter": I sold the ugly lamp! For eleven! I turned round to tell you, and it was only the tea-seller. He is a poor substitute. Bring me the smell of somewhere.

# ================================================================ in the street

[bark hrt_shades_talk]
who = folk
with = folk elder
when = q.mq00 >= 100
script:
  Did you see? The Carters have a light in their window. / Whose name's on it? / His. And HERS.
  He's bought a lampshade. / Who's it for? / He won't say. He's gone red to the ears.
  She's cut the shade in half. / No! After all those years? / He got the half with the hole in it.
  Look, you can read them from here. / He's spelled her name wrong. / Twenty years, and she's never told him.

[bark hrt_shades_near]
who = elder
how = near
when = q.mq00 >= 100
script:
  My Tam's name is still on our lamp. I light it at six, and there he is.
  You're a lamplighter? Then you'll know about shades. No? Ask anyone who's married.

[bark hrt_wed_news]
who = folk elder
how = near
when = heart.wed
script:
  You're the one who got married! How was the uncle?
  You two are up on that wall every night. My wife reads you out.

# ================================================================ a game of cards

[gambler hrt_aldith]
name = Aldith
face = face.folk.smith.5
max = 5
bluff = 3
tell = 96
hello = Which is the good one, the king or the gull? Never mind. Deal.
good = She hums, and slaps the table.
bad = She holds the cards farther away, as if that would help.
win = Is that me? Did I do that?
lose = I had a gull! What's wrong with a gull?

[gambler hrt_barnaby]
name = Barnaby
face = face.folk.merchant.2
max = 5
bluff = 12
tell = 88
hello = There was a card game in chapter six. It didn't end well. Shall I deal?
good = His moustache goes up at the ends.
bad = He is reading what it says on the back of the cards.
win = I won! I'm the count! No, he dies. I'm the other one.
lose = I should have seen that coming. There were hints.

[gambler hrt_tobias]
name = Tobias
face = face.folk.villager_m.3
max = 5
bluff = 6
tell = 78
hello = I did the lettering on these. That's why there are two sixes.
good = He sits very still, and his ears go red.
bad = He is looking at the edge of a card with his lens.
win = Oh. Sorry. I mean, good.
lose = You had the nicer ones. I don't mind.

[gambler hrt_thyra]
name = Thyra
face = face.folk.dvarrin_f.0
max = 5
bluff = 40
tell = 52
hello = I intend to dispute the first hand. After that we'll see.
good = "I make no comment on my cards," she says, for the third time.
bad = "The defence is confident," she says, rather loudly.
win = The court finds for ME!
lose = I appeal. I appeal! Who do I appeal to?

[gambler hrt_hazel]
name = Hazel
face = face.folk.sylvar_f.2
max = 5
bluff = 2
tell = 97
hello = I have good cards. Was I to say so? I shall not say so next time.
good = Her ears are up.
bad = Her ears are down. She puts a hand over them.
win = I have won. I am sorry. I am also rather pleased.
lose = You have won. That was very nicely done. Again, please.

[gambler hrt_kessh]
name = Kessh
face = face.folk.serrak.4
max = 5
bluff = 20
tell = 55
hello = Deal.
good = He blinks, one eye at a time.
bad = He blinks, one eye at a time.
win = Yes.
lose = Hm.

[gambler hrt_hesk]
name = Hesk
face = face.folk.guard.0
max = 5
bluff = 34
tell = 80
hello = I'll sit here. It's nothing personal, I just want to see the door.
good = He leans back and looks out of the window.
bad = He puts his hand on his sword.
win = HA! Right between the eyes!
lose = Ambushed. By a GULL.

[gambler hrt_soraya]
name = Soraya
face = face.folk.merchant.7
max = 5
bluff = 48
tell = 45
hello = I hardly know the rules, darling. Is this one good? Don't tell me.
good = "Oh dear," she says. "Oh dear, oh dear."
bad = "I'd stop now, if I were you," she says kindly.
win = Beginner's luck! For the ninth time!
lose = You READ me! Who taught you that? I did. Damn.
