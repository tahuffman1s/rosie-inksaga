# Barnaby Gudgeon, fishmonger in the Lanternmarket, twenty-nine. He reads everything he can
# borrow and brings none of it back. He courts out of a book, badly.


[script hrt_barnaby_t1]
script:
  * There is a book open on the slab, between two pike. One of the pike is keeping the page.
  hcl_stall_fish: Do you read? I'm at a good bit. There's a man in a tower, and he can't get down, because he's burned the stairs.
  choice
    "Why did he burn the stairs?"
      hcl_stall_fish: That's what I said! Out loud! A woman gave me back her mackerel.
      heart barnaby 2
    "Isn't that a library book?"
      hcl_stall_fish: It's... on its way back. It's having a rest here.
      heart barnaby 1
    "I came for fish."
      hcl_stall_fish: Of course you did. I mean, yes. Fish. I've got those.


[script hrt_barnaby_t2]
script:
  hcl_stall_fish: He jumped. The man in the tower. There was a hay cart. There's ALWAYS a hay cart.
  choice
    "Have you ever jumped off anything?"
      hcl_stall_fish: Me? No. I fell off a step once. Nobody'd left any hay.
      heart barnaby 2
    "You could write a better one."
      * His moustache goes up at both ends.
      hcl_stall_fish: I've thought about it! There'd be a fishmonger in it. But not a main fishmonger.
      heart barnaby 2
    "Good for him."
      hcl_stall_fish: It is, isn't it? He gets a dukedom.


[script hrt_barnaby_t3]
script:
  * He is wrapping an eel. The paper has writing on it.
  hcl_stall_fish: Sorry. It's page forty of something. I bought it by weight. I read them before I wrap, mostly, so nobody gets a sad one.
  choice
    "What did I get?"
      hcl_stall_fish: A recipe. For soap. You can have a funny one instead. I keep those under the crabs.
      heart barnaby 2
    "What if it's a good one?"
      hcl_stall_fish: Then they have to pay for the eel and come in tomorrow for page forty-one.
      heart barnaby 1
    "That's a waste of a book."
      hcl_stall_fish: I know. I do say sorry to it.


[script hrt_barnaby_t4]
script:
  * Barnaby gets down behind his stall. He stays there.
  hcl_stall_fish: Is she looking? Tall. Grey dress. Eyes like a heron.
  * On the far side of the market Mistress Quarto of the Athenaeum is choosing a pear.
  choice
    "She's coming this way."
      hcl_stall_fish: Tell her I'm dead. Tell her it was sudden.
      * She buys the pear and goes. He gets up. He has a crab on his sleeve.
      heart barnaby 2
    "How many books do you owe her?"
      hcl_stall_fish: One. Four. There's a shelf.
      heart barnaby 1
    "You could just give them back."
      hcl_stall_fish: I'm going to. I'm going to read them once more, and then I'm going to.


[script hrt_barnaby_t5]
script:
  hcl_stall_fish: Have you been out on it? The sea? What's it like?
  choice
    "Big. It moves about."
      hcl_stall_fish: That's what they all say. The boatmen. "Big, Barnaby." I sell what's in it, and I've never seen it.
    "Haven't you?"
      hcl_stall_fish: No. It's three days off. And I can't swim. And I get sick on the canal bridge, when there's wind.
    "Wet."
      hcl_stall_fish: Ha! Wet! ...Is it, though? All of it?
  * He looks at a herring for a while.
  heart barnaby 1


[script hrt_barnaby_1]
script:
  * Barnaby has combed his moustache. He clears his throat and looks at something under the counter.
  hcl_stall_fish: "What a pleasant... What pleasant weather we have been having. Do you often come to this ball?"
  choice
    "What ball?"
      * He looks under the counter again.
      hcl_stall_fish: Not ball. Stall. I was going to change it as I went along.
    "What are you reading?"
      hcl_stall_fish: Nothing! A list. It's a list of cod.
    "I come here most days, sir."
      hcl_stall_fish: OH. You did the next bit! It says that! "The other party will say"... How did you know?
      heart barnaby 2
  * You lean over. The book is called "On Conversation, for Gentlemen". It is a hundred and ten years old and four months overdue.
  hcl_stall_fish: I can talk to people about fish. I can do that all day. It's when it's not about fish that I dry up.
  choice
    "Then talk to me about fish."
      hcl_stall_fish: Really? How long have you got?
      * He tells you how you can see the age of a carp from one scale. He draws it for you in the wet on the slab. He forgets to dry up.
      heart barnaby 4
    "What does the book say to do next?"
      hcl_stall_fish: "Admire the other party's horse."
      choice
        "I haven't got a horse."
          hcl_stall_fish: No. It rather stops there.
          heart barnaby 3
    "It's not hard. You just say what you think."
      hcl_stall_fish: I think you've got scales on your elbow.
      * You have.
      heart barnaby 3
  hcl_stall_fish: I eat my supper by the canal, in the Wards. After five, when the slab's washed. It's only bread. And I've got a rod. If you ever... It isn't a ball.
  set hrt_barnaby_canal


[script hrt_barnaby_2]
script:
  heart barnaby meet
  * Barnaby sits on an upturned crate by the canal, well back from the edge. He has a fishing rod, and he is holding it as if it belonged to somebody else.
  hcl_stall_fish: People think I'd be good at this.
  choice
    "Have you caught anything?"
      hcl_stall_fish: A hat. And a fish, once, but I don't think it was well.
      heart barnaby 1
    "Why are you sitting so far back?"
      hcl_stall_fish: So I can see it better.
      * The water is black and quite still. He does not look at it.
      heart barnaby 1
  if fish_kinds >= 1
    hcl_stall_fish: You've done this before. I can tell. You're looking at the float, and I'm looking at my feet.
  choice
    "Come nearer. I'll hold your coat."
      * He looks at your hand on his coat for some time. Then he moves the crate, one foot, and then one more.
      hcl_stall_fish: If I go in, tell them it was a big one.
      heart barnaby 4
    "I'll fish. You read to me."
      hcl_stall_fish: Out loud? Do you want that? I do the voices.
      * He does the voices. There is a duke with a cold. A boy on the other bank stops throwing stones and listens.
      heart barnaby 4
    "Why do you do it, if you don't like it?"
      hcl_stall_fish: My dad did. He had the stall before me. He'd stand just there with his boots in the water. I thought, if I sit here long enough I'll get it. ...I haven't got it.
      heart barnaby 3
  hcl_stall_fish: I wanted to be a librarian. Don't laugh. I went up to the Athenaeum when I was twelve, and asked. They were nice about it. They bought a haddock.
  choice
    "You'd be good at it."
      hcl_stall_fish: I'd be TERRIBLE. Nobody'd ever get anything back.
      heart barnaby 2
    "You know more books than they do."
      hcl_stall_fish: I know them out of order. I've read all the second halves in the kingdom.
      heart barnaby 2


[script hrt_barnaby_3]
script:
  * There is a letter on the slab, with a lead seal on it. Barnaby has put an ice block on top of it.
  hcl_stall_fish: It's from the Athenaeum. I've had it three days. I read things, you know I do, I read soap. I can't read that.
  choice
    "Shall I?"
      * He pushes it over to you, and turns round, and arranges some whelks with his back to you.
  * It is from Mistress Quarto. It says he has had thirty-one books in nine years. It says what each of them was, and what day it was due. The fine is a hundred and forty gold.
  * At the bottom it says: "Item. In twenty-two of these you have written in the margins, in pencil. I have read all your notes. The one about the hay cart made me laugh in the reading room, which is forbidden."
  choice
    "Read him all of it, slowly."
      * He does not turn round at "a hundred and forty". He turns round at "laugh".
      hcl_stall_fish: She LAUGHED? She's got no... Which hay cart? There's three.
      heart barnaby 4
    "It's a hundred and forty gold, but there's a nice bit."
      hcl_stall_fish: There's a nice bit? In a fine?
      * He reads the nice bit himself, four times. He gets fish on it.
      heart barnaby 3
    "Say it's nothing. Put it in the ice."
      hcl_stall_fish: You've gone a funny colour. It isn't nothing, is it?
      * He takes it from you and reads it. It takes him a while to get to the end.
      hcl_stall_fish: ...You should have said. I'd have wanted to know that. I'd have wanted to hear it from you.
      heart barnaby -1
  hcl_stall_fish: I haven't got a hundred and forty gold. I've got eleven, and a lot of sprats.
  choice
    "I'll pay it." if gold >= 140
      hcl_stall_fish: No. No, that's... No. You'd never be able to look at a book again without thinking of me. I mean. That sounds nice when I say it. No, though.
      heart barnaby 3
    "Offer her your notes."
      hcl_stall_fish: Offer her what?
      choice
        "You read them, you write in them, she files it. She wants to know what people think of the books."
          * He sits down on the ice, and gets up again.
          hcl_stall_fish: You think she'd HAVE me? As a... I'd be a sort of an outdoor librarian.
          heart barnaby 5
          set hrt_barnaby_notes
    "Give the books back, Barnaby."
      hcl_stall_fish: Yes. All right. You'll have to come with me, though. You'll have to stand behind me, so that I can't turn round.
      heart barnaby 3


[script hrt_barnaby_4]
script:
  if hrt_barnaby_notes
    hcl_stall_fish: She said yes! She said, "I do not see why not." That's how she says yes! I read four a month and write down what I think, and she takes a gold off for each. I'll be done in three years. I don't WANT to be done!
  else
    hcl_stall_fish: I took them back. All thirty-one, on the fish cart. She stood there and ticked them off, and when we got to the last one she said, "Mr Gudgeon, which would you like to borrow first?"
  * He has a piece of paper in his hand. It has been folded and unfolded so often that it has holes in it.
  hcl_stall_fish: I've got something for you. I wrote it. It's a poem. I didn't use the book.
  choice
    "Go on."
      * He goes on. It is about a perch.
      * It is about how a perch lies under the bridge all day and thinks it knows the river, and then somebody comes over the bridge with a lantern.
      hcl_stall_fish: That's all. It doesn't rhyme. I couldn't get anything for "perch" but "church".
    "Can I read it by myself?"
      hcl_stall_fish: Yes! Yes, that's much better. Don't look at me, though. Look at it.
      * It is about a perch who lives under a bridge, and thinks that is all the river there is, until somebody comes over with a lantern. It does not rhyme. It smells of mackerel.
  choice
    "Am I the lantern?"
      hcl_stall_fish: You're CARRYING the lantern. Did I not make that clear? I should have made that clear.
      heart barnaby 4
    "That's a good poem."
      hcl_stall_fish: Is it? You're not only saying that? You'd say if it was a bit fishy?
      heart barnaby 4
    "Poor perch."
      hcl_stall_fish: No! No, he's happy. It's a happy perch. I'll put that in. "Happy."
      heart barnaby 3


[script hrt_barnaby_ask]
script:
  * Barnaby drops a flounder.
  hcl_stall_fish: Me? Go out with... Are you sure you don't want somebody taller?
  choice
    "I'm sure."
    "You've got a very nice horse, Barnaby."
      * It takes him a moment. Then he laughs until he has to hold on to the scales.
      hcl_stall_fish: That's MY line! You read ahead!
      heart barnaby 2
  hcl_stall_fish: I had a whole thing for this. It was a page and a half. There was a bit with stars.
  choice
    "Let's hear it."
      hcl_stall_fish: "As the pilot looks to... looks for the..." No, it's gone. Yes. The end of it was "yes". I mean, I was going to ask you, and then you'd say yes. So.
    "Save it. Just say yes or no."
      hcl_stall_fish: Yes. Yes! That's far quicker!
  heart barnaby sweet
  heart barnaby emote heart
  * A customer asks for two pounds of cod. He gives her five and will not take the money.


[script hrt_barnaby_just]
script:
  hcl_stall_fish: Friends?
  * He wipes his hands on his apron, front and back.
  hcl_stall_fish: I haven't got many of those. I've got the boatmen, and there's a cat. That's a promotion, really. For me. Yes. Friends.
  hcl_stall_fish: Would you still come to the canal? I'm only at chapter nine.
  heart barnaby friends


[script hrt_barnaby_d1]
script:
  heart barnaby meet
  hcl_stall_fish: I've brought two rods. I've brought a blanket. I've brought a book about fishing, and I've read it, and I don't think he's ever been.
  choice
    "Show me what it says."
      hcl_stall_fish: "Let the angler be as a stone." So we just sit here and be stones.
    "Throw the book in."
      hcl_stall_fish: It's a LIBRARY book!
  heart barnaby fish
  * Barnaby has watched all of that with his mouth open.
  hcl_stall_fish: You make it look as if it's on purpose.
  * Then his own rod bends. He looks at it. He looks at you.
  choice
    "Pull!"
      * He pulls. It all comes out at once, over his head, and lands on the blanket. It is as long as a finger.
    "Don't pull. Let it get tired."
      * He lets it get tired. It takes about as long as you would expect of something as long as a finger.
  hcl_stall_fish: I caught a fish. I've sold ten thousand fish and I never... Look at him! He's furious!
  choice
    "What shall we do with him?"
      hcl_stall_fish: Put him back. I can't sell him, I know him.
      heart barnaby 3
    "I'm proud of you."
      * He turns pink all the way up. He has to give the fish something to do with his hands, and the fish goes back in the canal.
      heart barnaby 3
  * He has not noticed that he is standing in the water up to his ankles.
  time 90


[script hrt_barnaby_d2]
script:
  hcl_stall_fish: There's a puppet play on at the South Gate. It's the one about the tower. I've read it, but I've never SEEN it.
  heart barnaby meet
  * You go by the canal, because it is nicer. By the time you reach the South Gate the man is packing the puppets into a box.
  hcl_stall_fish: Oh. No. We were too slow. I would stop and show you that drain.
  choice
    "It was a good drain."
      hcl_stall_fish: It was, wasn't it? You don't often see one with a face.
      heart barnaby 1
    "Then you do it."
      hcl_stall_fish: Do what?
      choice
        "The play. You know all of it."
      heart barnaby 2
  * There is a wall there, and a street lamp. He takes off a glove and puts it on his hand the other way. It is the duke. The other glove is the man in the tower.
  * After a while there are nine children, and then their mothers, and then a watchman. The duke has a cold. The tower burns down. Barnaby has forgotten that anybody is there.
  hcl_stall_fish: "And who," said the duke, "will catch you?" ...I need a hay cart. {wren}! Quick! You're the hay cart!
  choice
    "Be the hay cart."
      * You hold out your hands. The glove jumps. You catch it, with his hand still in it.
      heart barnaby 2
    "Hay!"
      * It is not much of a line, but everybody claps. The glove jumps. You catch it, with his hand still in it.
      heart barnaby 2
  * The children go home. He still has not taken his hand away. He smells of soap. He has used the soap recipe.
  hcl_stall_fish: It doesn't say what to do now. I've looked. It goes straight from "Offer her your arm" to "Of Weddings".
  choice
    "Then I'll show you."
      * You kiss him. It is short, and it is mostly moustache.
      hcl_stall_fish: ...That's a chapter. They've left out a whole CHAPTER.
    "Say good night, Barnaby."
      hcl_stall_fish: Good night. Good night! Yes. I can do that one.
      * He kisses your cheek, bows to the lamp post by mistake, and goes home the wrong way.
  heart barnaby emote heart
  time 120


[script hrt_barnaby_5]
script:
  heart barnaby meet
  * Barnaby is standing on the canal bridge. He is standing in the middle of it, where it moves.
  hcl_stall_fish: Don't say anything. I'm counting. If I get to a hundred I've won.
  choice
    "Won what?"
      hcl_stall_fish: Now I've got to start again.
    "Say nothing, and stand next to him."
      heart barnaby 2
  * It is a windy evening, and the bridge creaks. He holds on to the rail with one hand, and to your sleeve with the other.
  hcl_stall_fish: ...Ninety-nine. A hundred. There! I've asked about the boat. It's one of the Port Sable boats, it takes three days, and they'll let me sit in the middle.
  choice
    "You want to see the sea?"
      hcl_stall_fish: I want to have seen it. I'd be happy to skip the actual going.
    "What if you're sick?"
      hcl_stall_fish: I shall be. I've bought a bucket. It's a nice one.
  hcl_stall_fish: My dad never saw it either. He used to say, "It's only more of the same, Barney." But he used to smell the barrels. He'd get the lid off and stand there. I don't think he thought it was more of the same.
  hcl_stall_fish: I'd go with you. If you were going. I don't think I'd go if you weren't.
  choice
    "Then we'll go. When this is over."
      * He nods a good many times. He is still holding your sleeve, and the wind has dropped.
      heart barnaby 5
    "You could go by yourself, you know. You did the bridge."
      hcl_stall_fish: I did do the bridge.
      * He looks back at it, all twenty feet of it.
      hcl_stall_fish: I'd still rather you saw it with me. I'd have nobody to say "look" to.
      heart barnaby 5


[script hrt_barnaby_5f]
script:
  heart barnaby meet
  * Barnaby has two crates by the canal now. On the second one somebody has painted a lantern, or possibly a turnip.
  hcl_stall_fish: That's yours. I got tired of people sitting on it. I tell them it's taken.
  * He gives you a book. It has no title on the back, and it is held together with fishing line.
  hcl_stall_fish: It's the notes. All my margins. Mistress Quarto had them copied out fair. She says it's the only book in the Athenaeum with a whelk pressed in it.
  * On the first page it says: FOR {wren}, WHO TOLD ME IT WASN'T NOTHING.
  choice
    "Barnaby."
      hcl_stall_fish: Don't. I'll dry up. Look, there's an index.
      heart barnaby 4
    "You spelled my name right."
      hcl_stall_fish: I practised it on some cod.
      heart barnaby 4
  * He reads the bit about the hay cart aloud, all three of them. He does the voices.
  give scribes_thimble
  hcl_stall_fish: She sent that along. It's for people who turn a lot of pages. I've only got the one thumb that does it, so you have it.


[script hrt_barnaby_propose]
script:
  * You hold out the shade. Barnaby takes it for a hat, and is very nice about it.
  hcl_stall_fish: It's... light. It'll be good in the summer.
  choice
    "It's a lampshade."
      hcl_stall_fish: Oh, thank goodness.
    "Read it."
  * He reads. He reads everything. You see him get to the end of your name, and go on to the white part, and look for the rest on the other side.
  hcl_stall_fish: There's a bit missing.
  choice
    "Yes. It's your bit."
      * He says nothing at all. His moustache is moving, but there is no sound.
      heart barnaby 2
    "Have you got a pencil?"
      hcl_stall_fish: I've ALWAYS got a pencil.
      * Then he hears what you said.
      heart barnaby 2
  * He tries to write on the slab, but it is wet. He tries on his knee, but that is shaking. In the end he writes it against your back. You can feel every letter. There are two Bs, and he goes over the second one again.
  hcl_stall_fish: Yes. That's what it says, if you read it all together. It says yes.
  heart barnaby promise
  heart barnaby emote heart
  hcl_stall_fish: "Of Weddings"! I've got the chapter! It says we need a swan!
  choice
    "We don't need a swan."
      hcl_stall_fish: I could do you a goose.
    "Where would we get a swan?"
      hcl_stall_fish: I know a man.


[script hrt_barnaby_asks]
script:
  hcl_stall_fish: I'd like you to look at this fish.
  * It is a large and very fine salmon. There is something in its mouth. Barnaby is looking at you, and not at the fish, and he has forgotten to blink.
  choice
    "Is that paper?"
      hcl_stall_fish: Is it? Is it paper? In the FISH?
    "Barnaby, are you all right?"
      hcl_stall_fish: I'm very well. Look in the fish.
  * You pull it out. It is a paper shade, rolled up small. It says BARNABY GUDGEON, in his best writing, and then there is a space. It is rather damp.
  hcl_stall_fish: It's from the tower book. She finds a ring in a trout. I thought it would be... Is it horrible? It's horrible. I should have used a clean fish.
  choice
    "Yes."
      hcl_stall_fish: Yes it's horrible, or yes?
      choice
        "Yes, both."
          * He sits down in the ice. He stays there, and holds up the pencil.
          heart barnaby promise
          heart barnaby emote heart
          hcl_stall_fish: Mind the damp bit. Write round it.
    "Give me some time, Barnaby."
      hcl_stall_fish: Of course. Yes. There's no... It's salmon. It keeps for two days. I mean me. I keep.
      heart barnaby cool 5
    "No. I can't."
      * He takes the shade back and smooths it out on the slab, very flat.
      hcl_stall_fish: No. Thank you for looking in the fish. Most people wouldn't have.
      heart barnaby cool 20


[script hrt_barnaby_wed]
script:
  hcl_stall_fish: TODAY? I've got haddock out! ...Give it to the cat. Give the cat ALL of it.
  * He sends the boy from the next stall to the temple, and to the canal, and to the Athenaeum. The cat does not come. The cat is busy.
  heart barnaby feast
  * Barnaby is wearing his father's coat. It is too big, and he has stuffed the shoulders. You can see from the crackling that it is with page forty of something.
  hcl_ansel: Who is that at the back with a goose?
  hcl_stall_fish: That's instead of the swan.
  * The goose has a ribbon on. It sits down in the middle of the aisle, and Father Ansel decides to leave it.
  run hrt_wed_words
  hcl_ansel: Barnaby Gudgeon, and {wren}. Did you each write your own name?
  hcl_stall_fish: Twice, Father. I went over the B.
  * He holds the lamp for you. It rattles, so you hold it as well.
  trace kindle
  if won
    fx flash
    * It lights. On the wall of the temple, over the heads of the canal-men, it says {wren}, and it says BARNABY GUDGEON. There is a stain between them. It has the shape of a herring.
  else
    fx flash
    * It goes off with a bang, and the goose leaves. When the smoke clears the lamp is lit, and there are two names on the wall. There is a stain between them. It has the shape of a herring.
  hcl_librarian: Hm. "Gudgeon" is clearly legible. That will do.
  heart barnaby wed
  hcl_stall_fish: Can I...? Is it now? It is now. The chapter says "now", with a line under it.
  * He kisses you, and at the back Mistress Quarto blows her nose.
  run hrt_wed_song
  * There is a fiddle, and somebody has found the goose. Barnaby cannot dance. He has read about it.
  heart barnaby dance
  hcl_stall_fish: One, two, and turn the lady. Hang on. Who's turning whom?
  choice
    "Turn me."
      * He turns you. He is so pleased with it that he does it nine more times.
    "I'll turn you."
      * You turn him. Page forty comes out of his left shoulder.
  heart barnaby dance
  run hrt_wed_friends
  * When they have all gone he walks round the temple and looks at the wall where the names were.
  hcl_stall_fish: I've read a lot of last pages, you know. They stop here. "And so they were married." I always thought, but what did they have for BREAKFAST?
  choice
    "What are we having?"
      hcl_stall_fish: Kippers.
  time 300
  heart barnaby home


[script hrt_barnaby_m1]
script:
  * Barnaby is not speaking to you. He tells you so.
  hcl_stall_fish: I'm not speaking to you.
  choice
    "What have I done?"
      hcl_stall_fish: You KNOW.
    "All right."
      hcl_stall_fish: You're supposed to ask what you've done.
  hcl_stall_fish: You told me the end. Of the one with the bees. You said, "It's a shame about the beekeeper." I was on page NINE.
  choice
    "He's fine! He comes back!"
      hcl_stall_fish: NOW YOU'VE TOLD ME THAT AS WELL!
    "I'm sorry. I didn't think."
      hcl_stall_fish: I'd got fond of him. I've been reading it since with a sort of a lump.
      heart barnaby 1
    "You tell me the end of everything."
      * He thinks back over the last few months. You can see him get to the tower, and the duke, and the one with the whale.
      hcl_stall_fish: ...Do I?
      heart barnaby 2
  * By supper he has forgotten that he is not speaking to you. By bedtime he is telling you about page ten.
  heart barnaby 1


[script hrt_barnaby_m2]
script:
  * He is holding a parcel. It has your name on it, and WARM, and DO NOT SIT ON.
  hcl_stall_fish: It's a pie. It's got a fish in it. I took the bones out. I took them out and then I counted them, and there's a table in a book of how many there should be.
  choice
    "And were they all there?"
      hcl_stall_fish: One short. So chew.
      heart barnaby 2
    "You counted the bones for me?"
      hcl_stall_fish: Two hundred and nine. Well, two hundred and eight. I'm nearly sure I dropped one.
      heart barnaby 2
  give dish_pike_pie
  hcl_stall_fish: And there's a note at the bottom. Don't read it till you've had the pie, because it's under the pie.


[script hrt_barnaby_m3]
script:
  * It is late and there is a light on. Barnaby is sitting with a big book, and he is not turning the pages.
  hcl_stall_fish: Listen. "Of Blanks." It's from the Athenaeum, she isn't supposed to lend it out. It says whole streets went. It says nobody noticed, not even next door.
  hcl_stall_fish: I went round and wrote us all down. The whole market. Everybody's name, and what they sell, and what they shout. It's in the ice, in an oilcloth. In case.
  choice
    "That's a good thing to do."
      hcl_stall_fish: Is it? I kept thinking, what if I've already missed somebody? How would I know?
    "Did you put yourself in?"
      * He looks at the ceiling. He gets up and goes to look for the pencil.
  * You have never seen anybody write so small, or press so hard. When he comes to you he fills two pages.
  hcl_stall_fish: I've put in the scales on your elbow.
  heart barnaby 3


[script hrt_barnaby_want]
script:
  if !hrt_barnaby_want
    hcl_stall_fish: If you ever come across a pearl. Not to BUY. I'm not asking you to buy one. If you come across one in an oyster. I open two hundred a week, and I've never had one, and I'd like to know if it's true.
    choice
      "I'll see what I can do."
        hcl_stall_fish: Don't dive for it! Promise me you won't dive.
        set hrt_barnaby_want
      "It's true."
        hcl_stall_fish: Is it? You've seen one? Then that's all right. That's really all I wanted.
        set hrt_barnaby_want 2
  else
    * You put the pearl on the slab, on a wet cloth. Barnaby bends down until his moustache is touching it.
    take pearl
    hcl_stall_fish: It's just sitting there. It's just been sitting in there in the dark the whole time, being like that.
    choice
      "It made me think of you."
        * He has to go and rearrange the crabs.
      "Now you know it's true."
        hcl_stall_fish: I do. I can say, "I've seen one." I'll say it to EVERYBODY.
    heart barnaby 6
    set hrt_barnaby_want 2


[script hrt_barnaby_eve]
script:
  if rand < 34
    * You stay in, with one lamp, one blanket and one book. He reads. You are asleep by the second page. When you wake up he has stopped in the middle of a line, so that you won't miss anything.
  elif rand < 50
    * You stay in. There is soup. There was going to be something else after the soup, but he had put a book next to the stove, and then he had to put out the book.
    hcl_stall_fish: It was only a bad one! It was only the one about manners!
  else
    * You stay in. He has bought a pack of cards with sea birds on them, and you make up a game. It has forty rules by the end. The goose is asleep on the good chair.
  * The lamp puts both your names on the wall, and the stain that looks like a herring.
  heart barnaby sleep
  fx dark
  fx light
  * In the morning there are kippers.
  heal


[script hrt_barnaby_part]
script:
  * Barnaby puts down his knife. He lays it straight, next to the other knives.
  hcl_stall_fish: Is this the bit where you say something? I've read this bit. I always turn over two pages.
  choice
    "It isn't working, Barnaby."
      hcl_stall_fish: No. I thought that might be it. You stopped asking what happened next.
      choice
        "I'm sorry."
          hcl_stall_fish: Don't be sorry. I had a very good time. I'd have read it again.
        "You did nothing wrong."
          hcl_stall_fish: That's worse, in a way. You can't go back and cross it out.
      if heart.barnaby.love == 4
        * He fetches the shade. He finds the scissors, and then he can't, so you cut it. The herring stays on his half.
      heart barnaby part
      hcl_stall_fish: Will you still come by for fish? You don't have to talk. I'll wrap it in a funny one.
    "It's nothing. Tell me what happens next."
      hcl_stall_fish: Oh! OH. Well. You know the bees...

## the street


[bark hrt_barnaby_1]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 8 and heart.barnaby.love != 5
script:
  It's you! Hello! I had something to say. It's gone.
  Fresh today! Well. Fresh Tuesday. But it was a good Tuesday.
  Have you read anything? I'm between books. It's awful.
  I saw something and thought, that'd make them laugh. It was a crab. It's gone now.

[bark hrt_barnaby_2]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 8 and heart.barnaby.love != 5 and rain
script:
  They love this. The eels. Look at them. They think they're going home.

[bark hrt_barnaby_3]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 8 and heart.barnaby.love != 5 and hour >= 17
script:
  The slab's washed. I've washed. You can still smell it, can't you?

[bark hrt_barnaby_4]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 34 and heart.barnaby.love != 5
script:
  Sit on the good crate! The other one's got a nail.
  I told the boatmen about you. They said, "Bring them on the boat." I said, "You first."
  I kept you a page. It's got a dog in it.
  Ask me something. Anything but how old the cod is.

[bark hrt_barnaby_5]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 34 and heart.barnaby.love != 5 and hurt
script:
  You're limping! Have you got ice? What am I saying, I've got ICE!

[bark hrt_barnaby_6]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 34 and heart.barnaby.love != 5 and heart.wanted >= 1
script:
  A guard asked me if I knew you. I said, "Who?" I said it very loudly. Twice.

[bark hrt_barnaby_7]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 34 and heart.barnaby.love != 5 and fish_kinds >= 5
script:
  They say you catch your own. That's my trade gone, then. No, I'm pleased! Which ones?

[bark hrt_barnaby_8]
who = hcl_stall_fish
how = talk
when = heart.barnaby >= 34 and heart.barnaby.love != 5 and heart.dish
script:
  Is that something you made? Can I look at it? I only want to look at it.

[bark hrt_barnaby_9]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love >= 2 and heart.barnaby.love <= 3
script:
  I had a line ready. I practised it on the sprats. You've come in from the wrong side.
  I couldn't sleep. I read a whole book about gravel.
  You're here! Is my moustache straight?
  I sold a man a trout, and I told him your name. He'd only asked for a lemon.
  "Your eyes are like..." No, it says oysters. That can't be right.

[bark hrt_barnaby_10]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 3
script:
  I've told everybody. I've told the pike.

[bark hrt_barnaby_11]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4
script:
  I tried a hat on. The goose laughed. I didn't know that they could.
  I dusted your lantern. I read the bottom of it. It says "this way up".
  I've been saving you the middle of the bread. I don't mind the ends. I like a corner.
  How was it? Start at the beginning. Don't tell me the end.
  I put your slippers by the fire. Then I moved them, because of the last pair.
  I've read you the first chapter four times now. You're asleep by the rabbit every time.
  The goose let me stroke it. We've turned a corner.
  I wrote "we" on the slate by mistake. "We have mussels." I've left it.
  I've found out what you say in your sleep. It's "mind the ladder".
  I've put a shelf up for you. It's got a book on it already, but that's only to hold it down.
  A lady asked how "my lamplighter" was today. I gave her a free sole.
  You left your spoon in my book. I read round it.

[bark hrt_barnaby_12]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and hour < 10
script:
  Kippers! I did the bones. There may be one.
  Good morning. I've been awake for an hour, being quiet at you.

[bark hrt_barnaby_13]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and hour >= 18
script:
  Did you eat? Sit, sit. It's only cod. It's cod with a sprig on it.
  I'm on the last chapter. I'm reading it slowly. I've done one page since lunch.

[bark hrt_barnaby_14]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and night
script:
  I wasn't waiting up. I just happened to be sitting by the door with a lamp.

[bark hrt_barnaby_15]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and rain
script:
  Wet socks off! There was a man in a book who kept his on, and that was only chapter two.
  It's coming down in stair rods. I've brought the goose in.

[bark hrt_barnaby_16]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and snowing
script:
  I don't need ice today! I can just reach out!

[bark hrt_barnaby_17]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and foggy
script:
  I shouted your name down the canal so you'd find it. Somebody shouted back. It wasn't you.

[bark hrt_barnaby_18]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and hurt
script:
  Oh no. Oh no. Sit. I'm not looking at it. You tell me what it looks like and I'll bandage that.
  You're hurt. I'm going to be very calm. Where's the... where's the everything?

[bark hrt_barnaby_19]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.sword
script:
  You look like somebody on a cover, with that sword. Do people say "Aha"?

[bark hrt_barnaby_20]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.coat
script:
  I've sewn up your coat. I did it with fishing line. It won't come undone. It won't bend, either.

[bark hrt_barnaby_21]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.light
script:
  Does that keep the knives out? It's thinner than a skate. I'm only asking.

[bark hrt_barnaby_22]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.dish
script:
  You made that? I'll get the plates. I'll get the plates we don't use.

[bark hrt_barnaby_23]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.burnt
script:
  It's well done. It's very well done. I like the... is this the fish or the pan?

[bark hrt_barnaby_24]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and fish_kinds >= 8
script:
  I told a boatman what you catch. He's gone very quiet. I think he's going to cry.

[bark hrt_barnaby_25]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and heart.wanted >= 1
script:
  There's a face on a poster just like yours. They've done some dreadful things. Kippers?

[bark hrt_barnaby_26]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and rep.marginals >= 10
script:
  Where did you get that ring? No, don't say. I'd have to look worried, and I'm no good at it.

[bark hrt_barnaby_27]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and rep.lamplit >= 10
script:
  Mistress Quarto says you've got a desk there! With a drawer! What's IN the drawer?

[bark hrt_barnaby_28]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and rep.lodge >= 10
script:
  They say at the Lodge you hit a barrow wight with a chair. Was it a nice chair?

[bark hrt_barnaby_29]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and party saffi
script:
  Your friend Saffi has corrected my sign. It says "fewer bones" now.

[bark hrt_barnaby_30]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and party nib
script:
  Nib was by. I'm three whelks short, and there's a poem on the slab. It's quite good.

[bark hrt_barnaby_31]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and aldric_dead
script:
  It's so quiet in the market. I shouted "Fresh cod" and it came back off the wall.
  Nobody's buying. I took the haddock round to the Wards. They paid me in chairs.

[bark hrt_barnaby_32]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and plumes_lost and !crown_taken
script:
  They've put the lamps out up on the hill. I lit ours early. I wanted you to see it.

[bark hrt_barnaby_33]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and crown_taken
script:
  I've read how this goes. There's always one who stays home and worries. I'm good at it. Go.
  You will come back, won't you? I don't want to have to read this by myself.

[bark hrt_barnaby_34]
who = hcl_stall_fish
how = talk
when = heart.barnaby.love == 4 and q.mq09 >= 10
script:
  Take the blanket. I don't care how silly it looks. The snow won't mind.

[bark hrt_barnaby_35]
who = hcl_stall_fish
how = near
when = heart.barnaby >= 8 and heart.barnaby.love != 5 and heart.barnaby.love < 2
script:
  Hello! Hello! Mind the wet!
  Got any good books?

[bark hrt_barnaby_36]
who = hcl_stall_fish
how = near
when = heart.barnaby.love >= 2 and heart.barnaby.love <= 3
script:
  You came! In the daytime!
  Oh! Oh, the whelks. Never mind the whelks.

[bark hrt_barnaby_37]
who = hcl_stall_fish
how = near
when = heart.barnaby.love == 4
script:
  There! That's who I married! With the lantern!
  Start at the beginning!

[bark hrt_barnaby_38]
who = hcl_stall_fish
how = near
when = heart.barnaby.love == 5
script:
  Oh. Hello. I've some nice plaice.
