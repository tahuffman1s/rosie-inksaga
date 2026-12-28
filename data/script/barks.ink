# What people say in passing, in small bubbles (src/game/life.rs, docs/CONTENT.md). One line
# a thing said; ` / ` parts the turns of two who talk (`with =`). At most 110 characters a
# part, plain words (docs/VOICE.md). A line heard is not heard again for a long time, so
# more lines are better than cleverer ones.
#   how = near   said to the player who comes by        how = talk   said first when spoken to

# ================================================================ to themselves

[bark folk_day]
who = folk
when = day
script:
  Now, what did I come out for?
  Bread, candles, string. Bread, candles... string.
  My feet hurt already, and it's not even noon.
  Somebody has moved my bucket.
  I should fix that door. I say that every day.
  Ooh, that smells good. Who's baking?
  I counted twelve this morning. Now there are eleven.
  I'll do it tomorrow. Tomorrow is fine.
  Where did I put my good knife?
  One more job, and then I'll sit down.
  I had a very strange dream about a goat.
  It was cheaper last year. Everything was.

[bark folk_morning]
who = folk
when = hour >= 5 and hour < 10
script:
  *yawn* Is it morning already?
  Up before the birds again.
  The kettle's on. That's the best sound of the day.
  I always wake up five minutes before I have to.
  Cold water on the face. That's the only way.

[bark folk_night]
who = folk
when = night
script:
  It gets dark so early.
  I should be in bed.
  Did I lock the door? I think I locked the door.
  Just a little fresh air, and then to sleep.
  Who's there? ...Oh. A moth.
  I like it when all the windows are lit.
  Quiet, isn't it?
  I can hear my own shoes.

[bark folk_rain]
who = folk child
when = rain
script:
  Of course it's raining. I just did the washing.
  My roof is going to leak again.
  Good for the beans, at least.
  There goes my hat.
  One boot is dry. One.
  It has to stop some time.

[bark folk_snow]
who = folk child
when = snowing
script:
  Brrr. I can't feel my nose.
  It's all so quiet when it snows.
  I swept this path an hour ago!
  Mind the ice by the step.
  I caught one on my tongue!

[bark folk_fog]
who = folk guard
when = foggy
script:
  I can't see my own gate.
  Hello? Is somebody there?
  Fog again. I walked into the well this morning.
  My gran said fog was the world forgetting itself. I wish she hadn't.

[bark elder_self]
who = elder
script:
  These knees knew it would be like this today.
  There used to be a bench here.
  I was fast once. You wouldn't think so.
  Eighty steps to the well. It used to be fifty.
  They don't make chairs like they did.
  Now what was his name? Tall fellow. Big ears.
  I'm not lost. I'm looking at things.
  Nobody writes letters any more.

[bark child_self]
who = child
script:
  I can stand on one leg for ages. Look. ...Oh.
  If I step on a crack, I have to start again.
  I'm a knight. This is my horse. It's a stick.
  Ninety-eight, ninety-nine, a hundred! Ready or not!
  I'm not tired. I'm just sitting.
  I found a worm. His name is Gerald.
  When I'm big I'm going to have six dogs.
  I'm it. I'm always it.
  I can whistle! Fff. Ffff. Nearly.

[bark child_night]
who = child
when = night
script:
  Five more minutes. She said five more minutes.
  I'm not scared of the dark. It's just big.
  I'm counting stars. I keep losing my place.

[bark guard_self]
who = guard
script:
  Nothing to report.
  Left foot. Right foot. That's the job.
  My helmet itches.
  Two more hours. Then soup.
  I saw a suspicious pigeon today.
  Stand up straight, they said. For how long, they didn't say.
  All quiet. I like it when it's all quiet.
  If I lean on the spear, it isn't sleeping.

[bark guard_night]
who = guard
when = night
script:
  Who goes there? ...A cat. Carry on.
  The night watch pays one coin more. One.
  I know every noise this street makes.
  Long night. Good boots, though.

[bark learned_self]
who = learned
script:
  Carry the two... no, carry the three.
  I've read this page four times now.
  Where is my pen? It's behind my ear. It's always behind my ear.
  That can't be right. Is that right?
  Chapter nine contradicts chapter four!
  Just one more book, and then I'll eat something.
  I had a brilliant idea a minute ago. It's gone.

[bark holy_self]
who = holy
script:
  Patience. Patience. Pa... who left this here?
  Six candles for six gods. And one for the draught.
  I should have prayed for warmer socks.
  Quiet hands, quiet mind.
  I forgot the third verse again. Forgive me.

[bark merchant_self]
who = merchant
script:
  Buy for six, sell for nine. Buy for six, sell for nine.
  Someone will want this one day.
  Not a single customer since the bell.
  If I put the big ones in front, they look fuller.
  Fresh today! Well, fresh this week.

[bark smith_self]
who = smith
script:
  Hot. Hit. Turn. Hot. Hit. Turn.
  Who bends a horseshoe like THAT?
  Another bent nail for the bent nail jar.
  Ow! ...Every time.

[bark innkeeper_self]
who = innkeeper
script:
  Four beds, five guests. Somebody's sleeping in the bath.
  Who's been at the pie?
  I washed that mug already. Didn't I wash that mug?
  Room three wants another blanket. Room three always does.

[bark farmer_self]
who = farmer
script:
  If the rain holds off till Friday...
  The crows are laughing at me.
  Good dirt. You can tell by the smell.
  That fence won't last the winter.

[bark bard_self]
who = bard
script:
  What rhymes with "turnip"?
  La, la, laaa. No. Too sad.
  They want the one about the goat again. It's always the goat.
  One day I'll write a song that isn't about rain.

[bark sailor_self]
who = sailor pirate
script:
  The ground's not moving. I don't trust it.
  Wind's going round to the west.
  I can tie forty knots. I can untie about six.
  Salt in my boots, salt in my bread.
  I'll go back to sea on Monday. I said that last Monday.

[bark rogue_self]
who = thief
script:
  I'm just standing here. Standing's allowed.
  Nice locks they've got in this town.
  Somebody dropped a coin. It's mine now.
  I didn't do it. ...Practising.

[bark sylvar_self]
who = sylvar sylvar_warden
script:
  The oak is slow to wake this year.
  There was a word for this kind of light.
  My arm says I planted this one. I do not remember it.
  Listen. The roots are talking about water.
  I shall sit here for a year or two.

[bark dvarrin_self]
who = dvarrin dvarrin_guard
script:
  Good stone, that. You could trust that stone.
  Who measured this? It's a hair short!
  I've sent three letters of complaint today. A slow day.
  Up on top there's no ceiling at all. Imagine.
  Carve it once, carve it right.

[bark murkin_self]
who = murkin
script:
  Ribbit. ...Excuse me.
  The big fly got away. It will think about that.
  Damp today. Lovely.
  This one jumped over that puddle twice. Nobody saw.
  Never trust a dry log.
  A fly in the hand is a snack.

[bark merrow_self]
who = merrow
script:
  The air is so thin up here.
  The tide turned an hour ago. I felt it in my teeth.
  Everything on land is either sharp or on fire.
  I am drying. It is unpleasant.

[bark serrak_self]
who = serrak
script:
  Sssun is good today.
  The sand remembers every foot.
  Drink slow. Walk slow. Live long.
  A storm comes in three days. Perhaps four.

[bark qasrethi_self]
who = qasrethi qasrethi_guard
when = !snowing
script:
  Even the shade is hot.
  One more cup of tea, and then work. Perhaps two.
  I must write this down. Where is my ink?
  Whose camel is that? Is it mine?

[bark ghost_self]
who = ghost
script:
  ...I had a name. It was short.
  Was I going up the stairs, or down?
  It is warmer when you stand there.
  Tuesday. It was a Tuesday.
  Somebody was waiting for me.
  ...the bread was in the oven...

# ================================================================ two together

[bark folk_talk]
who = folk
with = folk
script:
  How's your mother? / Better. She threw a spoon at me.
  Did you hear that noise last night? / That was me. I fell off the bed.
  You still owe me two eggs. / I owe you one egg. We talked about this.
  Is that a new hat? / It's the old one. I washed it.
  They say the winter will be long. / They say that every year. / And every year it is.
  You look tired. / The baby sings. All night. The same note.
  I'm thinking of getting a goat. / Don't. / Why not? / I had a goat.
  Can I borrow your ladder? / You have my ladder.
  My cousin's getting married again. / To who? / The same man.
  What's for supper? / Turnips. / What was yesterday? / Don't.
  Lovely weather for it. / For what? / I don't know. It's just what you say.
  I found a tooth in my bread. / Whose? / That's what worries me.

[bark folk_talk_night]
who = folk
with = folk
when = night
script:
  Still up? / I can't sleep. You? / I was asleep. You're standing under my window.
  Did you bring the lantern? / I thought you had it.
  Look at that sky. / I'm looking at my feet. It's dark.

[bark folk_talk_rain]
who = folk
with = folk
when = rain
script:
  You're wet. / It's raining. / I can see that. / Then why did you ask?
  Come in under the roof! / What roof? / ...I'll get a bucket.
  I like the rain. / You're the only one.

[bark folk_talk_snow]
who = folk
with = folk
when = snowing
script:
  Is your well frozen? / Solid. Is yours? / I came to use yours.
  Cold enough for you? / Ask me when my mouth works.

[bark elder_talk]
who = elder
with = elder
script:
  I beat you at draughts in the spring of '62. / You cheated in the spring of '62.
  Is that your good ear? / What?
  We used to dance here. / You used to fall over here.
  Young people walk so fast. / They'll miss the step. / ...There he goes.
  Do you remember old... old... / No. / Neither do I.

[bark elder_child]
who = elder
with = child
script:
  Slow down! You'll break your neck! / I only broke my arm last time!
  Do you know how old I am? / A hundred? / ...Go and play.
  When I was your age, we had one toy. / What was it? / A stone. / Can I see it?
  Come here. You've got jam on your ear. / It's for later.

[bark child_talk]
who = child
with = child
script:
  Bet you can't jump over that. / Bet I can. / You go first then.
  I saw a monster in the woods. / What did it look like? / Like your brother.
  Let's play knights. / I was the knight yesterday. / You were the horse yesterday.
  My dad can lift a cow. / My mum can lift your dad.
  If you eat a seed, a tree grows in you. / I ate six. / ...Oh no.
  Swap you a button for a frog. / Is the frog alive? / He's sleepy.

[bark child_grown]
who = child
with = grown
script:
  Why is the sky up? / Because it won't fit down here.
  What are you doing? / Working. / Why? / ...Go and ask your mother.
  Are you old? / I'm thirty. / That's so old.
  Can I have a coin? / What for? / For having.

[bark guard_talk]
who = guard
with = guard
script:
  Anything? / Nothing. / Good. / Yes. Good. ...Boring, though.
  Is it our turn for the gate? / It's always our turn for the gate.
  Do you know what's for supper? / Soup. / What kind? / Wet.
  Did you hear that? / It was my stomach.
  I spy with my little eye... / If you say "wall" again, I'm leaving.

[bark guard_folk]
who = guard
with = folk rogue
script:
  Move along. / I live here. / Move along slowly, then.
  I've got my eye on you. / Which one? The other one's looking at the baker.
  Is that your cart? / That depends. Is there a fine?

[bark learned_talk]
who = learned
with = learned
script:
  I disagree with your last essay. / You haven't read it. / I disagree in advance.
  Did you return my book? / I'm nearly done. / You took it six years ago.
  What is the plural of "nexus"? / Trouble.
  There's ink on your nose. / There's ink on everyone's nose. We're scholars.

[bark holy_talk]
who = holy
with = holy
script:
  You were asleep at prayers. / I was praying with my eyes shut. / You were snoring.
  Is it a fast day? / Yes. / ...Then forget what you saw in the kitchen.
  Which bell was that? / The late one. / Then we're late. / We're monks. Walk slowly.

[bark rogue_talk]
who = rogue
with = rogue
script:
  Did you bring the thing? / What thing? / THE thing. / Oh. I ate it.
  Act normal. / I am acting normal. / Act more normal.
  Split it half and half? / Fine. / Then why is your half bigger?

[bark dvarrin_talk]
who = dvarrin
with = dvarrin
script:
  I'm taking you to law over that wall. / Good! I'll bring a cake. / See you at nine.
  Your beard is crooked. / Your FACE is crooked. / ...Lunch? / Lunch.
  How deep did you dig? / Deep enough to regret it.

[bark murkin_talk]
who = murkin
with = murkin
script:
  This one jumped nine feet! / This one saw. It was six. / It FELT like nine.
  Fly? / Thank you. / It was a question. / Too late.
  Is it damp enough for you? / Never.

[bark sylvar_talk]
who = sylvar
with = sylvar sylvar_warden
script:
  Did we speak yesterday? / I believe we did. / Was it about this? / I believe it was.
  Your tree is leaning. / It is listening. / To what? / To you.

[bark ghost_talk]
who = ghost
with = ghost
script:
  Are you still waiting? / Yes. / For whom? / ...I will know them.
  Did the bell ring? / It rang for years. / I must have missed it.
  You look pale. / So do you.

# ================================================================ animals

[bark dog_self]
who = dog
script:
  Woof.
  *sniff sniff* ...Woof!
  *scratch scratch scratch*
  Grrr. ...*wag*
  *looks at your bag*
  *chases own tail* *catches it* Yelp!

[bark dog_talk]
who = grown child
with = dog
script:
  Who's a good boy? / Woof? / You are! / WOOF!
  Sit. / *sits* / Give me your paw. / *gives you a stick*
  Did you eat my shoe? / *looks away* / Did you eat BOTH shoes?
  You understand me, don't you? / *yawns*
  Fetch! / *looks at the stick* *looks at you* / ...Fine. I'll fetch it.

[bark cat_self]
who = cat
script:
  Meow.
  Purrrr.
  *stares at nothing for a long time*
  *pushes a cup off the wall*
  *is asleep* *is not asleep*
  Mrrp?

[bark cat_talk]
who = grown child
with = cat
script:
  Get off the table. / *does not get off the table*
  Where have you been all night? / Meow. / That's no answer.
  You had breakfast already. / MEOW. / ...Did you have breakfast already?
  Is that a mouse? / *is very proud* / Thank you. Take it outside.

[bark dog_cat]
who = dog
with = cat
script:
  Woof! / *hiss* / ...woof.
  *sniff?* / *slap* / Yelp!

[bark hen_self]
who = chicken
script:
  Bok bok.
  Bok? Bok bok bok BOK!
  *pecks at a stone* *pecks at it again*
  *has laid an egg* *tells everyone*

[bark hen_talk]
who = grown child elder
with = chicken
script:
  One egg. Just one egg. That's all I ask. / Bok.
  Don't you look at me like that. / *looks at you like that*
  You're my favourite. Don't tell the others. / BOK! / Shh!

[bark horse_talk]
who = grown child
with = horse
script:
  Easy, girl. / *snorts*
  You walked on my foot. / *walks on the other foot*
  Carrot? / *eats the carrot* *eats the sleeve*

[bark horse_self]
who = horse
script:
  *snort*
  Neigh.
  *shakes off a fly* *the fly comes back*

[bark frog_self]
who = frog
script:
  Ribbit.
  Ribbit ribbit.
  *blinks one eye* *blinks the other*
  RIBBIT!

[bark frog_talk]
who = murkin child
with = frog
script:
  Good evening, cousin. / Ribbit. / So true.
  You are sitting in this one's seat. / Ribbit. / ...Keep it, then.

[bark crow_self]
who = crow
script:
  Caw!
  Caw. Caw.
  *looks at your buttons*
  *has something shiny* *will not show you*

[bark crow_talk]
who = grown child
with = crow
script:
  Shoo! / Caw. / I said shoo! / *walks two steps to the left*
  Is that my spoon? / Caw! / That IS my spoon!

# ================================================================ to the player

[bark near_folk]
who = folk
how = near
script:
  Morning, traveller. Or whatever it is.
  Mind the puddle.
  You're not from here, are you?
  Nice lamp.
  That's a lot of bags for one person.
  If you're looking for the inn, follow the noise.
  You dropped something! ...No, it was mine.
  Those boots have seen a few roads.
  You have kind eyes. Or tired ones.

[bark near_night]
who = folk guard
how = near
when = night
script:
  Oh! You scared me. Come into the light.
  Late to be walking about.
  Good thing you brought a lamp.
  Everything's shut, love. Try the inn.

[bark near_rain]
who = folk
how = near
when = rain
script:
  You're dripping on my step.
  Get inside before you catch something!
  No hat? In this?

[bark near_snow]
who = folk
how = near
when = snowing
script:
  You'll freeze in that coat.
  Stamp your feet. It helps.

[bark near_child]
who = child
how = near
script:
  Are you a hero? You look like a hero. A bit.
  Can I hold your lamp?
  I can run faster than you!
  Is that a real knife?
  Do you know any monsters?
  My mum says I can't talk to strangers. Hello!
  What's in your bag? Is it a frog?

[bark near_guard]
who = guard
how = near
script:
  Keep the peace.
  Eyes front, traveller.
  No trouble today, all right?
  That knife stays in your belt.
  Move along. ...Please.

[bark near_dog]
who = dog
how = near
script:
  *sniffs your hand* *approves*
  Woof! *wag wag wag*
  *leans on your leg*
  *follows you for three steps*

[bark near_cat]
who = cat
how = near
script:
  *looks at you* *looks through you*
  *rubs against your boot*
  Mrow.

[bark near_animal]
who = bird frog horse
how = near
script:
  *watches you closely*
  *moves a little further away*
  *thinks you have food*

[bark near_holy]
who = holy
how = near
script:
  Go gently.
  May your lamp stay lit.
  Is that bag heavy? Sit a minute.

[bark near_learned]
who = learned
how = near
script:
  Careful! Wet ink!
  Have you washed your hands? Then don't touch anything.
  Do you read? You should read.

[bark near_rogue]
who = rogue
how = near
script:
  Nice purse. I mean nice day.
  I wasn't looking at anything.
  Want to buy a gold ring? It's nearly gold. It's nearly a ring.

[bark near_sylvar]
who = sylvar sylvar_warden
how = near
script:
  You walk loudly.
  The path let you in. That is something.
  Have we met? Forgive me. I ask everyone.

[bark near_dvarrin]
who = dvarrin dvarrin_guard
how = near
script:
  Mind your head! ...Oh. You're short enough.
  Do you have a permit for that lamp?
  HA! A surface person! Look how it squints!

[bark near_murkin]
who = murkin
how = near
script:
  Big folk! Mind where you put the big feet!
  Did you bring flies? No? Pity.
  Hello, tall one. Is it dry up there?

[bark near_ghost]
who = ghost
how = near
script:
  You can see me?
  You are very loud. All that breathing.
  Is it still raining, on your side?

[bark near_merrow]
who = merrow
how = near
script:
  You smell of smoke and wool.
  Can you hold your breath? No? Then stay near the door.

[bark near_serrak]
who = serrak
how = near
script:
  Water before wordsss. Drink.
  You walk like one who countsss the steps.

[bark near_hurt]
who = folk holy guard child
how = near
when = hurt
script:
  You're bleeding! Sit down somewhere!
  That looks bad. Have you got a tincture?
  You need a bed, not a road.
  Does that hurt? It looks like it hurts.

[bark near_rich]
who = merchant rogue
how = near
when = gold >= 2000
script:
  I can hear your purse from here.
  A fine customer! I can always tell.

[bark near_fish]
who = folk child
how = near
when = fish_kinds >= 3
script:
  You smell of fish. I mean that kindly.
  Caught anything today?

[bark near_blot]
who = folk rogue
how = near
when = blot_won >= 300
script:
  You're the one who plays Blot! I'm not sitting down with you.
  My cousin lost his boots to you.

[bark near_corwin]
who = folk guard elder
how = near
when = party corwin
script:
  Is that Ser Corwin Hale? I thought he was dead.
  Evening, Ser Corwin. You look... upright.

[bark near_nib]
who = merchant guard
how = near
when = party nib
script:
  Keep that Murkin away from my pockets.
  I'm counting my spoons when you leave.

[bark near_brakka]
who = folk child
how = near
when = party brakka
script:
  Is she always that loud?
  I've never seen a Dvarrin before. She's very... solid.

[bark near_elowen]
who = folk child
how = near
when = party elowen
script:
  Is that a real Sylvar? She's beautiful.
  Your friend with the bow frightens me a little.

[bark near_mari]
who = child folk
how = near
when = party mari
script:
  I can see the wall through your friend.
  Is that girl all right? She's hugging my dog.

[bark near_again]
who = elder child
how = near
when = again >= 1
script:
  Haven't you done this before?
  I dreamed about you once. You had the same boots.

# ================================================================ the state of the world

[bark news_early]
who = folk elder guard
when = q.mq00 >= 100 and q.mq01 < 80 and day
script:
  They say there are whole villages missing in the north.
  My sister's letters stopped. I can't remember where she lives.
  Someone painted that wall white. Nobody will say who.
  I had a neighbour here. Didn't I have a neighbour?

[bark news_early_two]
who = folk
with = folk
when = q.mq00 >= 100 and q.mq01 < 80
script:
  Did this street always end here? / I think so. / I thought there was a bakery.
  Grey cloaks on the road again. / Don't look at them. / Why? / Just don't.

[bark news_pryce]
who = folk guard noble
where = brf hcl hlm
when = pryce_exposed and !aldric_dead
script:
  The Chancellor! Of all people! I shook his hand!
  They say a lamplighter caught him. A LAMPLIGHTER.
  The bridge is open and the tax is still the same.

[bark news_leaf]
who = sylvar sylvar_warden folk
where = ilv msw
when = plume_leaf
script:
  I remembered my brother's name today. I said it all morning.
  The forest let me through. It has not done that in years.
  Some of it I would rather have forgotten. The goose, for one.

[bark news_stone]
who = dvarrin dvarrin_guard
where = grv cdf
when = plume_stone
script:
  They woke the Wyrm! And LIVED! I want to see the paperwork.
  The forge is quiet. I miss the snoring.

[bark news_dawn_saved]
who = qasrethi folk learned
where = zah
when = library_saved
script:
  The Library still smells of smoke. But it stands.
  Every child in the city is carrying books back in.

[bark news_dawn_burned]
who = qasrethi folk learned
where = zah
when = library_burned
script:
  I keep finding pages in the street. I can't throw them away.
  We are writing down what we remember. Everyone. Even my uncle.

[bark news_hag]
who = folk sailor
where = gul psb
when = isl_hag_dead
script:
  The lighthouse is lit! I can see my own boat!
  I slept all night. First time since the big tide.

[bark news_tides]
who = pirate rogue sailor
where = psb isl gul
when = plume_tides
script:
  Did you see the fleet burn? You could see it from my roof.
  The Admiral laughed, they say. LAUGHED.

[bark news_king]
who = folk guard noble holy elder
when = aldric_dead and q.mq09 < 100
script:
  The King is dead. I keep stopping in the middle of things.
  They rang the bells until the rope broke.
  My street is half white now. I don't look at that half.
  Who's in charge? Does anybody know who's in charge?

[bark news_king_two]
who = folk
with = folk
when = aldric_dead and q.mq09 < 100
script:
  Are you packing? / Where would I go? / ...I don't know. Me neither.
  Say my name. / Why? / Just so I know you still can.

[bark news_verso]
who = ghost murkin folk
where = vrs ast
script:
  The lamps came on at the same time again. That's Osric.
  I was a baker, before. I still wake up at four.
  You get used to the sky being that colour.

[bark news_verso_crown]
who = folk ghost murkin
where = vrs
when = crown_taken
script:
  Osric says we stay put and keep the lamps lit. So we stay put.
  Is it true? Are we going home?

[bark news_last]
who = folk guard child holy
where = lst
when = q.mq09 >= 10
script:
  The white came three steps closer last night. I measured.
  So many people here now! I had to lend out my bath.
  If it's the end, at least the soup is good.
  My boy asked if we'll be erased. I said not before bedtime.

[bark hollowmere]
who = folk elder
where = hlm
when = q.mq00 >= 100
script:
  Who used to light the lamps here? Nobody? It must have been someone.
  That well gives me the shivers now.
  Turnips are coming on nicely.
  I found a ladder by the lamp. Whose ladder is that?

[bark hollowmere_child]
who = child dog
where = hlm
when = q.mq00 < 70
script:
  Did you see the big boar? It went THROUGH the fence!
  *barks at the well* *stops* *looks sad*

[bark highcalder]
who = folk noble learned
where = hcl
when = !aldric_dead
script:
  Forty steps up to King's Hill, and forty down again.
  They've put the price of ink up. In a city of scholars!
  Stand still in this city and somebody sells you a map.
  The bells are late today. The bells are never late.

[bark brindleford]
who = folk
where = brf
script:
  That cheese walked to market by itself.
  Sold! Wait, no. What did I just buy?
  The river's brown today. That's the good colour.

[bark port_sable]
who = folk rogue sailor
where = psb
script:
  High tide at six. Move your barrels.
  No taxes, no king, no clean water. You can't have it all.
  Three ships came in and four captains got off. Strange.

[bark gravenhold]
who = dvarrin
where = grv
script:
  Row nine, stone forty. That's my grandfather's stone.
  They've scheduled my hearing for the spring. Which spring, they don't say.

[bark zahirat]
who = qasrethi folk learned
where = zah
script:
  I will finish this poem or it will finish me.
  Two coins to read it, three to have it read to you.
  The sparrows here can spell. Badly.

[bark puddlewick]
who = murkin
where = pdw
script:
  Forty houses, thirty-nine leaks. One liar.
  The Mayor said no jumping before noon. The Mayor is jumping.

[bark lastlight]
who = folk guard
where = lst
when = q.mq09 < 10 or !crown_taken
script:
  Keep the lamp lit. That's all we do here. Keep it lit.
  North of the fence there's nothing. I threw a stone. I never heard it land.

# ================================================================ the party, over the leader

[bark corwin_walk]
who = corwin
script:
  My knee says hill. My knee is never wrong.
  I had a horse once. I miss that horse.
  Somebody's mended that wall well.
  If we pass an inn, I'm only looking.

[bark corwin_rain]
who = corwin
when = rain
script:
  I can hear myself rusting.

[bark saffi_walk]
who = saffi
script:
  That sign is spelled wrong. Both words.
  Three things I need: tea, a chair, and quiet.
  I'm not lost. I'm reading while walking.
  Does anyone else hear humming? Oh. It's me.

[bark saffi_night]
who = saffi
when = night and outdoors
script:
  That star is called the Lost Button. I didn't name it.

[bark elowen_walk]
who = elowen
script:
  Someone cut this hedge badly, and then cut it again.
  There was a wood here once. The ground remembers it.
  I would like to stop and listen. No? Very well.

[bark brakka_walk]
who = brakka
script:
  Who built that? It's CROOKED! I love it!
  I could eat a whole goat. Is there a goat?
  My hammer's getting bored.
  HA! ...Nothing. I just remembered a good one.

[bark nib_walk]
who = nib
script:
  Nib did not take that. Nib is only holding it.
  Nib smells soup. Everybody follow Nib.
  Somebody left a window open. Nib only mentions it.
  Nib made a new verse! It is very rude.

[bark mari_walk]
who = mari
script:
  Good day, wall. Good day, bucket. Good day, small dog!
  So many people, and none of them see through.
  What is that smell? Onions! I have read about onions.

[bark mari_rain]
who = mari
when = rain
script:
  It is falling ON me. How forward of it.

[bark isolde_walk]
who = isolde
script:
  Two exits. Four guards. Fine.
  Quiet. I like quiet.

# ================================================================ said first, when spoken to

[bark talk_morning]
who = folk elder merchant guard
how = talk
when = hour >= 5 and hour < 11
script:
  Good morning! You're up early.
  Morning. I haven't had my tea yet, so be gentle.
  Morning! The birds beat us both.

[bark talk_evening]
who = folk elder merchant
how = talk
when = hour >= 18 and hour < 23
script:
  Good evening. I was just about to go in.
  Evening. Long day?
  Evening! Mind, my supper's getting cold.

[bark talk_late]
who = folk elder merchant guard
how = talk
when = hour >= 23 or hour < 5
script:
  Do you know what time it is?
  You can't sleep either? Come on, then.
  At this hour? It had better be good.

[bark talk_rain]
who = folk elder merchant guard
how = talk
when = rain
script:
  Stand under here with me. You're soaked.
  Quickly, then. I'm getting wet.
  What a day to be outside!

[bark talk_snow]
who = folk elder merchant guard
how = talk
when = snowing
script:
  Talk fast. My face is freezing.
  Snow on your shoulders. You've come a long way.

[bark talk_fog]
who = folk elder guard
how = talk
when = foggy
script:
  Oh, it's a person. In this fog I thought you were a post.

[bark talk_hurt]
who = folk elder holy guard
how = talk
when = hurt
script:
  You look terrible. Has anyone seen to that?
  You should be lying down, not talking to me.

[bark talk_king]
who = folk elder guard noble
how = talk
when = aldric_dead and q.mq09 < 100
script:
  I'm sorry. I'm not myself since the bells.
  It's good to see a face I know.

[bark talk_child]
who = child
how = talk
script:
  You're talking to ME? Nobody talks to me!
  Wait, wait, I have to finish hopping. ...All right.
  Do you want to see my scab? No? Fine.

# ================================================================ secrets, overheard

[bark sec_spoon]
who = hlm_pip
with = chicken grown
where = hlm
when = q.mq00 >= 40
once = heard_spoon
quest = hq_spoon 10
script:
  I buried Marta's silver spoon up by the trees. It was a TREASURE. / ... / Don't tell her.

[bark sec_ring]
who = brf_washer
where = brf
once = heard_ring
quest = hq_ring 10
script:
  My ring! It was on my finger at the riverbank down south. Now it's gone. Forty years I've worn it.

[bark sec_verse]
who = zah_poet
where = zah
once = heard_page
quest = hq_page 10
script:
  The wind took my best page. It flew off to the south-west. It was the only good one!

[bark sec_mug]
who = pdw_dredge
where = pdw
once = heard_mug
quest = hq_mug 10
script:
  Dredge had a little brass bell for the rope. It rolled away east. It rings when nobody is there.

[bark sec_mitten]
who = lst_pip
where = lst
once = heard_mitten
quest = hq_mitten 10
script:
  I lost a mitten by the north trees. Mam knitted it. If I go back there I'll be in trouble.

[bark sec_salt]
who = psb_old_salt
where = psb
when = night
once = heard_salt
script:
  Buried it in '41, I did. South of the warehouses, by the edge. Never went back. Bad knees.

[bark sec_lamp]
who = grv_lampkeeper
where = grv
once = heard_lampoil
script:
  I hid the good oil down on the south-east road. If I tell the clerks, they will want a form.

[bark sec_crow]
who = ilv_crow
where = ilv
once = heard_crow
script:
  Caw! *flies off to the south with something shiny* *comes back without it*

[bark sec_hcl]
who = folk rogue child
where = hcl_city
when = q.mq01 >= 50
once = heard_hcl
script:
  Someone hid a purse west of the square. I saw them do it. I'm too honest to look. Nearly.

[bark sec_tmr]
who = merchant folk serrak
where = tmr
once = heard_tmr
script:
  A camel died up at the north edge, still carrying its load. Nobody ever dug it out.

[bark sec_msw]
who = folk elder child
where = msw
when = rain or foggy
once = heard_msw
script:
  Gran always said there's a pot of something in the north-west corner. You only see it when it's wet.

[bark sec_gul]
who = folk sailor child
where = gul
once = heard_gul
script:
  The sea put a box down at the west end last winter. It was there one day and buried the next.

[bark sec_cdf]
who = folk dvarrin elder
where = cdf
when = night
once = heard_cdf
script:
  Listen. My old foreman hid his last wages at the top of town. He never told his wife. I am telling you.
