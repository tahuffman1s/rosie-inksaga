# Hesk Arrowood of the Wayfarers' Lodge, thirty. He came to Puddlewick to hunt hydras and he
# is having a rest. The rest has lasted seven weeks. He gives advice when he likes somebody.


[script hrt_hesk_t1]
script:
  * There is a very large sword leaning on Hesk's table. There is a cobweb between it and the wall.
  pdw_bask: Don't touch that. It's resting.
  choice
    "How long has it been resting?"
      pdw_bask: A day or two.
      * The spider has had time to raise a family.
      heart hesk 1
    "What's it for?"
      pdw_bask: Hydras. Three heads. You want to keep them all interested. I had one once that got bored. That's when they're dangerous.
      heart hesk 2
    "Shouldn't you be out hunting?"
      pdw_bask: You never go out on a... What is it today? You never go out on one of those.
      heart hesk 1


[script hrt_hesk_t2]
script:
  pdw_bask: You've got your knife on the wrong side.
  choice
    "It's always been on that side."
      pdw_bask: Then you've been lucky. Pull it. See? Your elbow hits the bench. That's a dead elbow. Put it... there.
      * It is much better there. He looks into his soup at once.
      heart hesk 2
    "Show me."
      pdw_bask: Like that. And your cloak's done up too tight. If something gets hold of it, you want it to come off and not you.
      heart hesk 2
    "Do you tell everybody that?"
      pdw_bask: No. Just the ones I'd... No. Yes. Everybody.
      heart hesk 2


[script hrt_hesk_t3]
script:
  * A small Murkin hops up on the bench, looks Hesk in the eye, and says "Hydra!" Hesk spills his drink. The Murkin falls about laughing and hops off.
  pdw_bask: He does that. It's a good game. He's quick.
  choice
    "You went white."
      pdw_bask: It's the light in here. It's all the eels.
      heart hesk 1
    "Help him wipe the table."
      pdw_bask: Thanks. ...Thanks.
      * He does not make a joke about it.
      heart hesk 3
    "Hydra!"
      * He spills the other half.
      pdw_bask: Right. Yes. I walked into that one.
      heart hesk -1


[script hrt_hesk_t4]
script:
  pdw_bask: Do you want to know how you can tell a mire toad from a log?
  choice
    "How?"
      pdw_bask: You sit on it.
      heart hesk 2
    "Go on."
      pdw_bask: You ask it something. If it's a log, it doesn't mind.
      heart hesk 2
    "I've got a feeling that you sat on one."
      pdw_bask: He was very decent about it. We had lunch.
      heart hesk 3


[script hrt_hesk_t5]
script:
  * Hesk is looking at his boots. They are good boots, and quite clean. Everyone else's in Puddlewick are green to the knee.
  choice
    "Nice boots."
      pdw_bask: They're for best.
      heart hesk 1
    "When did you last go out, Hesk?"
      pdw_bask: Out? I was out this morning. I went as far as the... I looked at the weather.
      heart hesk 2
      set hrt_hesk_boots
    "Say nothing, and look at mine."
      * Yours are green to the knee. He looks at them as well. Neither of you says anything about boots.
      heart hesk 2
      set hrt_hesk_boots


[script hrt_hesk_1]
script:
  * The inn is loud. Hesk is telling the one about the three-headed hydra to eleven Murkin. He has got to the second head.
  pdw_bask: ...and it LOOKED at me. And I thought, "Hesk, my lad, that's your lunch gone." And I hit it with the... Oh, hello!
  * He has seen you. He loses his place.
  choice
    "What did you hit it with?"
      pdw_bask: With the... It was a...
      choice
        "A ham?"
          pdw_bask: A HAM! It was a ham! It went off with it! All three of them, fighting over the...
          * The Murkin fall off the benches. You have never seen a man look so thankful for a ham.
          heart hesk 5
    "Don't mind me."
      pdw_bask: No, no, sit, there's room! Budge up, Gulp.
      heart hesk 2
    "Last time it was four heads."
      * There is a silence. Then the smallest Murkin says that hydras GROW them, everybody knows that. Hesk nods, very seriously.
      heart hesk 1
  * Later there is only him and you, and the candle. He is putting a finger in the wax and taking it out again.
  pdw_bask: It wasn't a ham. It was Perrin. Not the ham, I mean, the... I'd a partner. Perrin Holt. Best eyes on the coast. He's fine! He's got a pub in Gullsworth. He's got one leg, and he's got a pub.
  choice
    "What happened?"
      pdw_bask: I told you. It got bored.
      * He laughs. It is a poor sort of laugh, and he puts it away again.
      heart hesk 3
    "You don't have to tell me."
      pdw_bask: I know. That's why I nearly did.
      heart hesk 4
  pdw_bask: I go up to the jumping green, late in the day. After four. When the frogs have gone in. If you ever want to see somebody make a fool of himself.
  set hrt_hesk_green


[script hrt_hesk_2]
script:
  heart hesk meet
  * There is nobody on the jumping green but Hesk. He is standing on one lily, in half his armour, looking at another lily.
  pdw_bask: Don't laugh. I thought, if I can do that one... It's four feet. A frog's granny can do it.
  choice
    "What's stopping you?"
      pdw_bask: It's what's under it.
      * It is water. It is about up to the knee. It is brown, and quite still.
      heart hesk 2
    "I'll go first."
      * You jump. The lily goes down, and thinks about it, and comes up again.
      pdw_bask: That's... You didn't even look!
      heart hesk 3
    "Take the breastplate off. You'll sink."
      pdw_bask: I'm not taking it off. That's the only part I'm sure about.
      heart hesk 1
  * He bends his knees. He stands up again. He bends his knees. A frog on a post is watching him with interest.
  choice
    "Tell me how you'd fight me."
      pdw_bask: What?
      choice
        "If I was a monster. What's my weak side?"
          pdw_bask: Your left. You drop your shoulder when you're thinking. I'd come in low, and I'd... Actually, I'd throw you something. You always catch things. Then you've got your hands full, and I'd step...
          * He steps. He is on the other lily. He looks down, and then he looks back.
          pdw_bask: ...How did I get here?
          heart hesk 6
    "Catch!"
      * You throw him your hat. He jumps for it before he can think. He lands on the other lily, with the hat, and then both of them go in.
      * He stands up. It is up to his knee. He has a lily on his head, and he starts to laugh, and this time it is a real one.
      heart hesk 6
  pdw_bask: Seven weeks. I've been having a rest for seven WEEKS, {wren}. I get as far as the end of the boards, and my feet say no. I've written to the Lodge that the hydras are very shy this year.
  choice
    "Your feet said yes just now."
      pdw_bask: They did, didn't they? The left one started it.
      heart hesk 3
    "Does Perrin know?"
      pdw_bask: He'd laugh. No. He wouldn't. That's worse.
      heart hesk 2


[script hrt_hesk_3]
script:
  * Hesk has a list. He is holding it upside down.
  pdw_bask: I'm going out. Today. There and back. It's only to the first pole on the lily-road. I've made a list of what I need. It says "sword".
  choice
    "I'll come with you."
      pdw_bask: No, you'll... Yes. Would you? Walk on my left. No, my right. No, just walk.
      heart hesk 3
    "It's a good list."
      pdw_bask: I had "ham" as well. I crossed it out.
      heart hesk 2
  * You walk. It is a grey day, and the boards are wet. He talks the whole way about how one skins an eel. At the third post he stops talking.
  * Something in the reeds goes "burp".
  choice
    "Stand still."
      heart hesk 1
    "It's behind us, isn't it?"
      heart hesk 1
  * It comes up on the boards in front of you. It is a toad, as big as a door. It has a helmet on, and it is pointing a reed at you.
  battle toad_knight nolose
  if won
    * It is over almost before it started. Hesk is standing on the thing with one foot. He does not seem to know how his sword got into his hand. It still has cobweb on it.
    pdw_bask: I was in FRONT of you.
    choice
      "You were."
        pdw_bask: I didn't think about it. I saw it look at you, and I was just in front.
        heart hesk 6
      "I had it, you know."
        pdw_bask: I know you did! I know! But I was THERE!
        heart hesk 5
  else
    * When you can see again, somebody is carrying you. He is up to his waist in the water, going as hard as he can, and he is swearing in a steady sort of way.
    pdw_bask: Don't you dare. Don't you DARE. Perrin was twice as heavy as you, and I got HIM home.
    * He stops. He stands there in the reeds with you over his shoulder.
    pdw_bask: ...I did, didn't I? I got him home. I always leave out that part.
    heart hesk 7
  * He walks back to the inn with green boots, and he puts them on the table, so that everybody can see.


[script hrt_hesk_4]
script:
  pdw_bask: Do you know what you do when a bog mother's got you by the ankle?
  choice
    "You've told me. Twist to the thumb side."
      pdw_bask: Right. Good. And if it's a pike?
      choice
        "Hesk. That's the ninth thing you've told me today."
          heart hesk 2
    "Hesk, are you all right?"
      pdw_bask: I'm fine! I'm only saying. If one had you. I'd want you to know.
      heart hesk 1
  * He walks to the window, and back, and to the window. The sword goes with him, and knocks a cup down each way.
  pdw_bask: And you're to carry two flints. One gets wet. And don't sleep under a willow, and if you ever hear three frogs stop at once, you RUN, and don't go back for your hat. You always go back for your hat.
  pdw_innkeeper: Tell them, dear, or go and stand in the yard. I've four cups left.
  choice
    "Tell me what?"
      * He sits down. He takes the hat off your head, looks into it, and gives it back.
      pdw_bask: I had a partner, and I was good at it, and I'd always thought it was a matter of technique. Where one puts one's feet. And I look at you, and I know every blasted thing that lives in that water, and all I can think is, what if I'm not there?
    "Is this you being romantic?"
      * There is a crash. That was the fifth cup.
      heart hesk 4
  pdw_bask: I tell people things when I'm fond of them. I can't seem to do it the other way. I'd say something nice, and it comes out as leeches.
  choice
    "Tell me about leeches, then."
      * He tells you about leeches. He tells you for an hour. It is one of the nicest things that anybody has ever said to you.
      heart hesk 6
    "I carry two flints. Because you said."
      * He puts his hand over his eyes.
      pdw_bask: You can't just SAY a thing like that.
      heart hesk 6
    "We're good partners, Hesk."
      pdw_bask: Yes. Yes, we are. That's a lot, that is. I wasn't going to have another one.
      heart hesk 5


[script hrt_hesk_ask]
script:
  pdw_bask: Me? With you? Out?
  * He looks behind him for an exit, out of habit. There are two, and a window. He stays where he is.
  pdw_bask: You want to know what you're getting into. I snore. I'm scared of puddles. I've got a bad shoulder, it's the left one, so if we're ever attacked I'd want you on that... That's a yes. I'm telling you which side to stand on. That's a yes!
  choice
    "Left side. Got it."
      heart hesk 2
    "I've had worse offers."
      pdw_bask: From WHOM? No. Don't tell me. I'd have to go and look at them.
      heart hesk 2
  heart hesk sweet
  heart hesk emote heart


[script hrt_hesk_just]
script:
  pdw_bask: Partners. Right. Right! That's what I... Yes.
  * He puts out his hand, and then he changes his mind and gives you his second-best whetstone.
  pdw_bask: That's how the Lodge does it. You give them something you'd miss. You don't have to give me anything. I've already had the hat thrown at me.
  heart hesk friends


[script hrt_hesk_d1]
script:
  heart hesk meet
  pdw_bask: I've scouted the place. Two ways out. Wind's from the marsh, so nothing'll smell the sandwiches.
  * There is a cloth on the bank, held down with a stone at every corner. He has cut down the reeds all round, so that nobody can creep up on the sandwiches.
  choice
    "It's lovely, Hesk."
      pdw_bask: Is it? I was going for "defensible".
      heart hesk 2
    "What's in the sandwiches?"
      pdw_bask: Eel. Eel, and there's an eel one.
      heart hesk 1
  pdw_bask: I thought we'd fish. It's just like hunting, but you're allowed to sit down.
  heart hesk fish
  * Hesk's float has gone. He is still talking about how one watches a float.
  choice
    "Hesk. Your float."
      pdw_bask: What? Where? OH...
      * There is a splash. The rod is gone too. It moves off across the pond at a fair speed.
      pdw_bask: That was a big one. That was a VERY... I'd have got it, too. I was distracted.
      choice
        "By what?"
          pdw_bask: By the scenery.
          * He is not looking at the scenery.
          heart hesk 4
    "Say nothing, and enjoy it."
      * You enjoy it. The rod goes in after the float, quite slowly. When he turns round to it there is only a ring on the water.
      pdw_bask: You SAW that! You let me go on! I was doing the bit about WATCHING!
      heart hesk 4
  * The sun goes down behind the reeds, very large, and red as a coal. A frog starts up, and then another, and then all of them.
  pdw_bask: I used to hate that noise. I'd lie there and count them, to hear if any had stopped. I'm not counting. I've only just noticed.
  time 90


[script hrt_hesk_d2]
script:
  heart hesk meet
  pdw_bask: Now, I've planned this one. It's a surprise. It's dinner. It's on the first lily, and it's got a candle.
  * It has. There is a cloth on the lily, and two plates, and a candle in a boot.
  choice
    "You carried all this out there?"
      pdw_bask: Four trips! I only went in once!
      heart hesk 2
    "Why the boot?"
      pdw_bask: It's the wind. And it's my lucky boot. It's the one that went first.
      heart hesk 2
  * You sit down opposite each other, with great care. The lily holds. Hesk lifts the lid off the pot.
  * It is a frog. It is alive. It is wearing a small gold chain.
  pdw_glub: Good EVENING. Glub was just inspecting the lilies.
  pdw_bask: That's the Mayor. You're in the stew, sir.
  pdw_glub: So Glub had noticed. It wants salt.
  choice
    "Would you like to join us?"
      * He would. He stays for an hour and a half. He tells you how he won the contest, and he acts it out.
      heart hesk 2
    "We were going to have that."
      pdw_glub: And very nice, too. Glub will leave you to it. ...Is that a candle in a boot? Glub sees. Glub SEES. Glub is gone!
      heart hesk 2
  * When he jumps, the lily goes down on one side, and the plates, the pot, the boot, and you and Hesk go in on the other.
  * He comes up first. He has got hold of you by the collar before you have found your feet. The water is up to your knees.
  pdw_bask: I've got you! I've got you. It's all right. I've... It's knee deep. I'm standing in it. {wren}, I'm standing in the MIDDLE of it.
  choice
    "Kiss him."
      * You kiss him. He tastes of pond. He has not let go of the collar.
    "You're not shaking."
      * He looks at his hands. He puts one of them on your cheek to be sure of it, and then he kisses the other cheek, and says sorry about the pond.
  heart hesk emote heart
  pdw_bask: If something bites me now, I'm not even turning round.
  time 90


[script hrt_hesk_5]
script:
  * There is a man in the inn with one leg and very sharp eyes. He has the seat with its back to the wall. Hesk is standing in front of him, with his mouth open.
  "Perrin Holt": You told the Lodge they were shy.
  pdw_bask: Perrin. I...
  "Perrin Holt": Shy HYDRAS, Hesk. Bram read it out. He had to go outside.
  choice
    "You must be Perrin. I've heard about you."
      "Perrin Holt": Have you? He's usually got it down to a ham by now.
      heart hesk 2
    "Hesk, breathe."
      heart hesk 2
  "Perrin Holt": Seven weeks I've been sitting in Gullsworth with my foot up, the one I've got, waiting for this great lump to write to me. Do you know what I thought? I thought, he's angry. I'd dropped my end. He told me to hold the left, and I looked at a DUCK.
  pdw_bask: It was ME! I said left, I should have said... You looked at a duck?
  "Perrin Holt": It was a nice duck!
  * Hesk sits down on the floor. It isn't quite clear if he is laughing. Perrin throws a crust at him.
  choice
    "Sit down on the floor next to him."
      * He leans on you with his whole weight, breastplate and all.
      heart hesk 4
    "Buy Perrin a drink."
      "Perrin Holt": I like this one. Does this one talk about leeches?
      pdw_bask: They LISTEN about leeches.
      "Perrin Holt": Good grief. Marry them.
      heart hesk 4
  * In the evening they go out on the boards together, the two of them, very slowly. You can hear the wooden leg all the way to the third pole. Then it is quiet. Then you hear them arguing about the duck.


[script hrt_hesk_5f]
script:
  * Hesk has a new badge on. No. It is his old badge, but he has cleaned it. There is a second one on the table, in front of your chair.
  pdw_bask: Bram sent it. You've got one already, I know. This one's got my name on the back, and mine's got yours. That's for partners. If they find one of us, they know whom to shout at.
  choice
    "What about Perrin?"
      pdw_bask: He came! He was here! He'd looked at a DUCK, {wren}. All that time I thought it was me, and he thought it was him, and it was a duck!
      heart hesk 4
    "I'm honoured, Hesk."
      pdw_bask: You should be, I was sick on the way to the post. Not from nerves. There was an eel.
      heart hesk 3
  * He has cleaned the sword too. The spider has been given a corner of its own, with a small sign: DO NOT DISTURB.
  pdw_bask: I'm going out for a hydra tomorrow. A real one. You don't have to come. I just wanted to tell somebody, and then have them say, "Two flints."
  choice
    "Two flints."
      pdw_bask: There. That's me ready.
      heart hesk 5
    "I'm coming."
      pdw_bask: Left side.
      heart hesk 5
  give wakeful_pin


[script hrt_hesk_propose]
script:
  * Hesk looks at the shade in your hand. He looks at your face. He looks under the table, and out of the window.
  pdw_bask: Is it a trap?
  choice
    "It's a lampshade."
      pdw_bask: That's what I'd make it look like.
    "Sort of."
      pdw_bask: What does it do?
      choice
        "It goes off when you write your name on it."
          heart hesk 2
  * He turns it to the candle. You see him read it. It is the look he had when he found himself on the other lily.
  pdw_bask: If I put my name there, then anybody can see it. From the road. That's giving away your position, that is. That's the first thing they teach you.
  choice
    "That's the idea."
      * He nods slowly.
      pdw_bask: So if anything wants you, it knows it's got to come through... Give me the pen. GIVE me it.
      heart hesk 3
    "You don't have to."
      pdw_bask: Don't you dare take it back. Give me the pen.
      heart hesk 2
  * HESK. He does it in capitals, very black, and underlines it. Then he draws an arrow from his name to yours. It says LEFT SIDE.
  heart hesk promise
  heart hesk emote heart
  pdw_bask: Yes. I've not said yes. YES! Mam Lull! I've been CAUGHT!


[script hrt_hesk_asks]
script:
  pdw_bask: There's something I want you to look at. On the green. It's a sort of a monster.
  * It is on the fourth lily. It has been made with a good deal of care out of a barrel, two ladles and Hesk's other cloak. It has a sign round its neck. It says HYDRA.
  pdw_bask: It's got something of yours. You'll have to get it off him. You know how.
  choice
    "Go for the head."
      * You knock its head off. The head is a pot. In the pot is a paper shade.
    "Throw it something."
      * You throw it your hat. A small Murkin inside the barrel catches it, laughs, and gives the game away. He hands you out a paper shade.
  * It says HESK. Beside it there is a good big space, with an arrow to it.
  * When you turn round he is on one knee. The lily under that knee is going down.
  pdw_bask: You've got as long as it takes me to sink.
  choice
    "Yes!"
      heart hesk promise
      heart hesk emote heart
      * He is so pleased that he stays there. You have to pull him out by the ears.
    "Get up, Hesk. I need to think."
      pdw_bask: Right. Fair. Tactical withdrawal.
      * He withdraws. It is mostly by swimming.
      heart hesk cool 5
    "No, Hesk."
      pdw_bask: No. All right.
      * He looks at the hydra. He takes the cloak off it, and puts it on, though it is wet.
      pdw_bask: It was a good hydra, though?
      heart hesk cool 10


[script hrt_hesk_wed]
script:
  pdw_bask: Today! Right! You take the front, I'll take the... What do we need? Do we need rope?
  heart hesk feast
  * There is not one house in Puddlewick with room for everybody, so it is by the well. The Murkin sit on the roofs. They have brought rushes to wave, and one or two have brought eels.
  * Hesk is in full armour. It has been polished until one can't look at it. There is a flower in the visor.
  pdw_glub: Glub will now jump over the happy couple! It is the LAW!
  pdw_bask: Is it?
  pdw_glub: It is NOW!
  * He jumps over the happy couple. He very nearly clears Hesk.
  run hrt_wed_words
  pdw_glub: Names! Glub was told there are names!
  * Hesk holds out the lamp. The breastplate rattles a bit. It is not from fear. You have learned to tell.
  trace kindle
  if won
    fx flash
    * It lights. Your name is on the wall of the inn, and next to it HESK, underlined, and an arrow as long as a cart. All Puddlewick reads it out together. It is the first time that some of them have read anything.
  else
    fx flash
    * There is a bang. Hesk has you on the ground and is lying on top of you with his arms out before the smoke is clear.
    pdw_bask: ...That was the lamp. That was only the lamp. Sorry, everybody. As you were.
    * It is burning nicely. On the wall of the inn is your name, and HESK, underlined, and an arrow as long as a cart.
  heart hesk wed
  * He lifts the visor to kiss you. The flower gets in the way, and then it doesn't. On the roofs they throw down the rushes, and the eels.
  run hrt_wed_song
  * Murkin dance by jumping. You do what you can.
  heart hesk dance
  pdw_bask: Mind your left! Mind the eel! Step, step, and... We're DANCING. It's just footwork!
  choice
    "I told you it was easy."
      pdw_bask: You never! You told me about LILIES!
    "Watch out behind you!"
      * He spins you round, puts himself in front, and finds an old lady with a plate of buns. He bows to her. She dances with him next.
  heart hesk dance
  run hrt_wed_friends
  * Perrin Holt has come all the way from Gullsworth. He gives you a duck, carved out of his old leg.
  * When it is late, Hesk takes off the breastplate. He has not done that outdoors since the spring. He hangs it on the well, and leaves it there all night.
  time 300
  heart hesk home


[script hrt_hesk_m1]
script:
  pdw_bask: Halt. Who left the back door unlocked?
  choice
    "I did. I was coming straight back."
      pdw_bask: "Coming straight back." That's what it says on half the graves in the Lodge yard!
      heart hesk 1
    "It's Puddlewick, Hesk. Who'd come in?"
      pdw_bask: Anything! A leech! A heron! I found a heron in the pantry once, and it'd had the cheese.
      heart hesk 1
    "You did."
      * He goes to look. He comes back and sits down.
      pdw_bask: I put a bell on it, so I'd hear if it opened. And then I went out that way, to test the bell.
      heart hesk 3
      end
  * It is a long talk, about doors. There is a drawing. In the end it is agreed that you may leave the door open if you say so, loudly, and that he may put up the bell.
  * The bell wakes you nine times in the night. It is the wind. At five in the morning Hesk takes it down again.
  pdw_bask: Don't say anything.


[script hrt_hesk_m2]
script:
  * He is packing your bag. You had packed it already.
  pdw_bask: Two flints. Dry socks. That's for leeches, and that's for if the first one doesn't work. And there's a pie. It's got a map in it.
  choice
    "Why is there a map in the pie?"
      pdw_bask: Nobody'd look there!
      heart hesk 2
    "I could just stay here."
      * He stops, with a sock in each hand.
      pdw_bask: No. You'd hate it. ...Would you?
      heart hesk 3
  pdw_bask: I'd come along. You know that. I'd come if you said. But I've got a hut full of small frogs on Thursdays who want to know which end of the sword to hold, and I promised.
  give pdw_fly_pie


[script hrt_hesk_m3]
script:
  * Hesk is sitting on the step in the dark. The sword is across his knees. He has been sharpening it. There is not much left to sharpen.
  pdw_bask: I counted the frogs. I haven't done that since the spring. There were some missing. They hadn't stopped, they weren't THERE. There was just a white bit, with no pond in it.
  choice
    "Sit down beside him, on his left."
      * He moves the sword over.
      heart hesk 4
    "What did you do?"
      pdw_bask: I walked round it. I put a rope up, so that the tadpoles won't go in.
      heart hesk 3
  pdw_bask: I know what to do about a thing with teeth. I've got a list. And you're going off to the place where all that comes FROM, and I've been sitting here for three hours, and I can't think of one single piece of advice.
  choice
    "Two flints."
      pdw_bask: Two flints. That's right. ...One gets wet.
      heart hesk 4
    "Then just say something nice."
      * He opens his mouth. For a moment you can see the leeches coming. Then they don't.
      pdw_bask: I like it when you're in the house.
      heart hesk 5


[script hrt_hesk_want]
script:
  if !hrt_hesk_want
    pdw_bask: You don't happen to fight toads? The big ones. Knights. I want a toad helm. It's for the Thursday lot. They're all fighting over who gets to be the monster, and I've only got the one bucket.
    choice
      "I'll see what I can do."
        pdw_bask: Go in low. And let him have the first swing, he tips over.
        set hrt_hesk_want
      "Can't you use a pot?"
        pdw_bask: That's what the bucket was. I'll cut holes in a pumpkin.
        set hrt_hesk_want 2
  else
    * You give him the helm. He puts it on, and turns round. From somewhere inside it there is a dreadful voice.
    take toad_helm
    pdw_bask: WHO HAS BEEN SITTING ON MY LOG?
    * There are shrieks of joy from the other room. It turns out that it is Thursday.
    choice
      "Aaah! A toad!"
        * You are chased round the well by a hunter in a toad helm and nine tadpoles with wooden spoons.
      "It suits you."
        pdw_bask: IT SMELLS OF TOAD.
    heart hesk 6
    set hrt_hesk_want 2


[script hrt_hesk_eve]
script:
  if rand < 34
    * You stay in. He shows you how to fall. You fall on every rug in the house. In the end you both stay down there, as it is quite comfortable.
  elif rand < 50
    * You stay in. He cooks. He does it as he does everything, with one eye on the door. The eel gets away.
  else
    * You stay in, and he sleeps in the chair, with his boots off and his mouth open. A frog goes past the window, shouting, and he doesn't wake up.
  * The lamp puts your names on the wall. There is an arrow, in case anybody is in doubt.
  heart hesk sleep
  fx dark
  fx light
  * In the morning your boots are dry, and there are two flints in the left one.
  heal


[script hrt_hesk_part]
script:
  pdw_bask: Something's up. You've come in and sat with your back to the door.
  choice
    "I want us to stop, Hesk."
      * He does not look for the exits.
      pdw_bask: Right. All right. I didn't see that one. I usually see them.
      choice
        "It's nothing you did."
          pdw_bask: That's what they all say about ducks.
        "I'm sorry."
          pdw_bask: No. You came up and told me from the front. There's a lot of people who can't.
      if heart.hesk.love == 4
        * He takes down the shade. He cuts it with his own knife, and it takes him three goes. The arrow ends up on your half, and it isn't pointing at anything.
      heart hesk part
      pdw_bask: You'll still take two flints?
    "I'm just cold. Is there any soup?"
      pdw_bask: Is there any SOUP. Get your boots off. You frightened the life out of me.

## the street


[bark hrt_hesk_1]
who = pdw_bask
how = talk
when = heart.hesk >= 8 and heart.hesk.love != 5
script:
  There you are! Mind the third board, it's had enough.
  Sit there. No, there. You can see both doors.
  I'd have gone out today, only there was a wind. Did you feel it? There was nearly a wind.
  Did you know a heron can break your arm? No, that's a swan. Watch out for both.

[bark hrt_hesk_2]
who = pdw_bask
how = talk
when = heart.hesk >= 8 and heart.hesk.love != 5 and rain
script:
  See? If I'd gone out I'd be wet now. That's experience.

[bark hrt_hesk_3]
who = pdw_bask
how = talk
when = heart.hesk >= 8 and heart.hesk.love != 5 and hour >= 16 and hour < 20
script:
  Shh. The frogs have just gone in. I'm going to do the four-foot one.

[bark hrt_hesk_4]
who = pdw_bask
how = talk
when = heart.hesk >= 34 and heart.hesk.love != 5
script:
  I've put your cup on the good hook. It's the one they can't jump to.
  Show me the boots. Good. Green. That's the right colour for a boot.
  If I say "duck", do you get down, or do you look for a duck? I need to know that about you.
  I told Mam Lull you were all right. She said, "I've got eyes, dear."

[bark hrt_hesk_5]
who = pdw_bask
how = talk
when = heart.hesk >= 34 and heart.hesk.love != 5 and hurt
script:
  Sit. Where? How deep? What did it have, teeth or claws? Is it dead? Sit!

[bark hrt_hesk_6]
who = pdw_bask
how = talk
when = heart.hesk >= 34 and heart.hesk.love != 5 and heart.wanted >= 1
script:
  There was somebody asking for you with a badge on. I sent him over the soft bit. He's fine.

[bark hrt_hesk_7]
who = pdw_bask
how = talk
when = heart.hesk >= 34 and heart.hesk.love != 5 and heart.dish
script:
  Is that hot? You can smell that for a mile. Eat it quick, before something else does.

[bark hrt_hesk_8]
who = pdw_bask
how = talk
when = heart.hesk >= 34 and heart.hesk.love != 5 and fish_kinds >= 5
script:
  You've had THAT out of this pond? That's bigger than what bit Perrin!

[bark hrt_hesk_9]
who = pdw_bask
how = talk
when = heart.hesk.love >= 2 and heart.hesk.love <= 3
script:
  You look... Have you done something to your belt? It's a good belt. YOU look good. There.
  I've thought of nine things to tell you, and none of them was about leeches. Well. Two.
  I jumped the five-foot one. I shouted your name. It gives you a bit of lift.
  Stand on my left a minute. No reason. I just like it.
  Mam Lull says I'm humming. I said it was tactical.

[bark hrt_hesk_10]
who = pdw_bask
how = talk
when = heart.hesk.love == 3
script:
  I'm engaged. I've been engaged by a troll before. This is much better.

[bark hrt_hesk_11]
who = pdw_bask
how = talk
when = heart.hesk.love == 4
script:
  I taught the goose to stand guard. It's better at it than I am. It never sleeps.
  You were gone nine days and four hours. I wasn't counting. The tadpoles were.
  I dusted the helmet. There was a letter from you in it. I'd put it there. I'd forgotten.
  Home in one piece! Turn round. Yes. All there.
  I moved the table. You can see both doors and the lamp from it now.
  I told the tadpoles you once hit a dragon with a chair. Did you? You have now.
  I made a list of things that could go wrong, and then you came in. I've lost the list.
  I fixed the third board. I miss it, to be honest. I always knew when it was you.
  Someone asked if I'm still resting. I said no. I'm married. It's much more tiring.
  There's one sock of yours that I can't find. I've got a man on it.
  I've put a shield up over the fire. It's not for anything. It's just pretty.
  The spider's had more children. I've called one after you. It's the quick one.
  I kept the left side free.

[bark hrt_hesk_12]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and hour < 10
script:
  You're up! I've been round the house twice. All quiet. There's eggs.
  I did my jumps. Six feet! And I only frightened one goose.

[bark hrt_hesk_13]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and hour >= 18
script:
  Boots by the fire. Sword by the door. You, here.
  It's stew. There's nobody in it. I looked.

[bark hrt_hesk_14]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and night
script:
  You came the long way round, by the willows. Good. I was listening. I always listen.

[bark hrt_hesk_15]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and rain
script:
  Give me that cloak. You're like a sponge with a hat on.
  Rain's good. You can't creep up on anybody in it. I sleep like a log.

[bark hrt_hesk_16]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and snowing
script:
  Tracks! Look! Those are a hare's, and those are yours. I'd know those anywhere.

[bark hrt_hesk_17]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and foggy
script:
  I tied a rope from the bridge to our door. You just hold on to it and walk.

[bark hrt_hesk_18]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and hurt
script:
  Right. Sleeve up, bite on this. No, it's a biscuit. It's just to bite on.
  Was I not there? No. I wasn't. Next time I'm there. Hold still.

[bark hrt_hesk_19]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.sword
script:
  Now THAT'S a sword. Did you name it? I named mine. It's called Sword.

[bark hrt_hesk_20]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.coat
script:
  You go out in a COAT? It's got no plates in it! Let me sew in a plate. Just a small plate.

[bark hrt_hesk_21]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.light
script:
  Light and quick. Good for running. I'm in favour of running. I'll put it in writing.

[bark hrt_hesk_22]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.dish
script:
  You made dinner? You go out and fight things, AND you made dinner? What have I been doing?

[bark hrt_hesk_23]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.burnt
script:
  It's got a crust. You can knock on it. Hello! Is anybody in?

[bark hrt_hesk_24]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and fish_kinds >= 8
script:
  You go and sit next to that water for FUN. I think it's the bravest thing I ever saw.

[bark hrt_hesk_25]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and heart.wanted >= 1
script:
  You're worth more than a hydra now. I've got the poster. I'm not handing you in. I'm just proud.

[bark hrt_hesk_26]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and rep.marginals >= 10
script:
  Your friends are good. I only heard two of them. How many were there? ...Four?

[bark hrt_hesk_27]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and rep.lodge >= 10
script:
  Bram's put your name up on the beam. Mine's next to it. He asked if you'd mind. I said no.

[bark hrt_hesk_28]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and rep.crown >= 10
script:
  A herald came. In white stockings. Here! He's got one stocking now.

[bark hrt_hesk_29]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and party nib
script:
  Nib says he's jumped nine feet. I said show me. He said the lilies aren't in the mood.

[bark hrt_hesk_30]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and party corwin
script:
  Me and the knight had a talk. He didn't say much. I think it was the best talk I've had.

[bark hrt_hesk_31]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and aldric_dead
script:
  They stopped the frogs for the King. A whole minute. You don't know what that takes.

[bark hrt_hesk_32]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and plumes_lost and !crown_taken
script:
  Sit with me. We lost one. You eat, you sleep, you go again. Nobody told me that. I'm telling you.

[bark hrt_hesk_33]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and crown_taken
script:
  I've sharpened everything. I sharpened the tongs. Say when, and I'm on your left.
  If you get in trouble, don't go back for the hat. I'll buy you a hat. I'll buy you ten.

[bark hrt_hesk_34]
who = pdw_bask
how = talk
when = heart.hesk.love == 4 and q.mq09 >= 10
script:
  On ice, walk like a duck. I mean it. Small steps, toes out. Perrin showed me. He'd studied one.

[bark hrt_hesk_35]
who = pdw_bask
how = near
when = heart.hesk >= 8 and heart.hesk.love != 5 and heart.hesk.love < 2
script:
  Third board! ...Good. You remembered.
  Your cloak's too tight again.

[bark hrt_hesk_36]
who = pdw_bask
how = near
when = heart.hesk.love >= 2 and heart.hesk.love <= 3
script:
  There! Two o'clock! It's you!
  I was just going out. I was! I'm staying now.

[bark hrt_hesk_37]
who = pdw_bask
how = near
when = heart.hesk.love == 4
script:
  All clear! Come in!
  That's my left side, that is.

[bark hrt_hesk_38]
who = pdw_bask
how = near
when = heart.hesk.love == 5
script:
  Hello. Got your flints?
