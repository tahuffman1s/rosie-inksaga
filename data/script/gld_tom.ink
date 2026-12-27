# Old Tom Nobody: the erased man who asks people his name. Six clues in six halls; the ending is Mari's to read.

[quest tom_name]
name = Old Tom Nobody
kind = side
region = Everywhere
level = 10
stage 10 = Somebody is missing from the Wayfarers' Lodge, and nobody knows it. There are traces of him in the Lodge halls and the Marginals' dens: rub where a wall, a bedpost or a peg seems to be holding its breath. (Highcalder, Brindleford, Gravenhold, Zahirat, Port Sable, Lastlight.)
stage 50 = You know who he was: every piece of him but the man. He is erased, and nobody living can see or hear him. Someone who can read what has been rubbed out might. Speak to such a companion in a Lodge hall.

[script tom_check]
script:
  if q.tom_name == 0
    quest tom_name 10
  if tom_clues >= 6 and q.tom_name < 50
    quest tom_name 50
    * Six pieces. A first name everyone half knows, a surname in two halves, a town, a trade, a daughter, a dog, and a door he went through. It is a whole man, laid out like kit for inspection. There is only nobody in it.

[script tom_clue_hook]
script:
  if tom_c1
    * The forty-first hook. It is still the only one in the hall with no dust on it.
    end
  set tom_c1
  add tom_clues 1
  * Forty hooks have tokens. The forty-first has a clean brass nail and nothing else, and the plaster under it is rubbed pale, the way a wall is where something has swung for years.
  * You lay paper on the plaster and rub. A circle comes up, the size of a token, and inside it the ghost of a stamp: a boot, a road, and a line where a name was. Nine small notches round the rim.
  * When you take the paper away there is a token on the hook. It was not there before. It is blank and it is warm.
  give tom_blank_token
  if party corwin
    corwin: Forty-one hooks. Bram said forty-one. He counts forty tokens and says forty-one and doesn't hear himself. I know that sum. I did it for nine years with a village.
  if party elowen
    elowen: Someone hung his name here every night for nine years of his life. The wall remembers the weight. It is more than can be said for the rest of us.
  run tom_check

[script tom_clue_bed]
script:
  if tom_c2
    * The second bed. "T.C. HIS BED. KEEP OFF, PELL." Old Pell has, for six years, kept off.
    end
  set tom_c2
  add tom_clues 1
  * The bed by the wall is made up, and has been made up every morning for longer than the blanket has had a nap. Nobody sleeps in it. The bedpost is furred with old varnish, and seems to be holding its breath.
  * Under the charcoal: knife-cuts. "T.C. HIS BED. KEEP OFF, PELL." Below that a ladder of little notches up the post, each with a date and a height: "BESS, 3." "BESS, 4." "BESS, 5, AND CHEEKY." The ladder stops at six.
  * On the floor by the bed is a dog's bowl, licked clean, with a name painted on it in a careful, unhandy hand: BUTTON.
  if party saffi
    saffi: Initials T.C., a daughter called Bess, a dog called Button, and a bed kept warm by a man who doesn't know why. Three things... no. It's four things and I don't want to list them. It's a person. It's most of a person.
  run tom_check

[script tom_clue_tag]
script:
  if tom_c3
    * The debt-tag on the hall's board: "OWED TO THOS. C...WRIGHT". The Dvarrin have dusted round it for nine years without reading it.
    end
  set tom_c3
  add tom_clues 1
  * The hall's own debt-board: brass tags on nails, every one a thing Gravenhold Lodge owes or is owed. One nail has a tag that nobody's eye stops on. You lay paper over it and rub, hard; brass gives up its stamp slowly.
  * "OWED BY THE HALL OF GRAVENHOLD TO THOS. C———WRIGHT, WAYFARER OF HIGHCALDER: ONE FAVOUR, FOR THE MATTER OF THE WELL-CHILD. UNCLAIMED." The middle of the surname is a smooth place, as if a thumb had worn it.
  * Stone stays. Brass, it seems, stays mostly.
  if party brakka
    brakka: A debt of favour, nine years unclaimed, to a creditor nobody can name? That's not a tag, that's a WOUND. A hold that owes and can't pay is a hold with a stone in its boot. Who IS he? I'll pay him myself. I'll pay him with INTEREST.
  run tom_check

[script tom_clue_farid]
script:
  gld_farid: Friend, you have a look I know. It is the look of a man with a blank where a name should be. You carry a Lodge token with nothing on it; I saw it when you reached for your purse. May I?
  * Farid turns the token over, and goes to his cabinet, and is gone some time.
  gld_farid: Nine notches. A Highcalder stamp. I have a receipt here, first copy, for a wayfarer of nine notches who came through in 1189: the name column is empty. Second copy: empty. Little Hamid's predecessor even ornamented the gap; see, a small palm tree.
  gld_farid: But the third copy goes to the Serrak, and the Serrak do not file by name. They hold that names are a warm-blooded habit. They file by what a person IS. I sent Ssethi to the dune of that season. The wind had kept it.
  gld_farid: "The cartwright's son, of the green town at the bridge, who mended this hall's wagon without being asked, and would take no pay, and was paid anyway. Sixty." There. Not a name. But you cannot erase what was never written as one.
  set tom_c4
  add tom_clues 1
  if party saffi
    saffi: C, something, WRIGHT. Cartwright! It's not a blank, it's a crossword. Oh, I could kiss a lizard. I won't. But I could.
  run tom_check

[script tom_clue_letters]
script:
  if tom_c5
    * The dead-letter nail. Nine letters to "Da". You have left them as they were, tied, in order.
    end
  set tom_c5
  add tom_clues 1
  * A nail in the loft wall, behind the drying nets, with a bundle of letters spiked on it. The Marginals run the honest post on this coast as well as the other kind, and what cannot be delivered ends up here. The wall round the nail seems to be holding its breath.
  * The rubbing brings up what was chalked there and wiped: "CAN'T FIND HIM. CAN'T THINK WHO. KEEP THEM ANYWAY. SAL."
  * Nine letters, one a year, in a hand that grows from a child's to a woman's. Each addressed: "To my Da, a Wayfarer, the Lodge, Highcalder." Each returned: NOT KNOWN AT THIS HALL. The last is unsealed.
  * "Da. Mother says I never had one and gets cross. I've a wooden wheel somebody was carving, the size of my palm, not finished. I don't know why I write these. It helps, though. I'm at Marrable's on Fish Quay if you're ever anybody. Bess."
  if party nib
    nib: She writes to a hole. Every year. Nib knows about that. Nib sings to one. ... Nib is not going to steal those. Nib wants that noted. Nib is leaving them EXACTLY as they are.
  run tom_check

[script tom_clue_pack]
script:
  if tom_c6
    * The pack on the last peg. Garrick has started hanging his cloak one peg further along, to give it room.
    end
  set tom_c6
  add tom_clues 1
  * The last peg by the door has a pack on it: southern canvas, good straps, nine winters of dust. Four people hang their cloaks beside it every night and not one of them has ever wondered whose it is. The wall behind it seems to be holding its breath.
  * You rub the wall. Chalk comes up, in Annic's hand, younger: "1190. T. C. gone up to Sorrel's End to LOOK. Back by Thursday." Thursday has been underlined. Later, the whole line has been wiped, by somebody who then stood wondering why they were holding a cloth.
  * In the pack: a notice, "Something is eating the edge of the village. Come and look." A little wooden cart, three wheels fitted, the fourth space empty. And one knitted boot, baby-sized.
  * Garrick, watching from the bench, says slowly: "The lass who does the lamp. Wynn. She came out of the white the year it took Sorrel's End. A babe, thrown over the fence into a woman's arms, wrapped in a wayfarer's cloak. Nobody could ever say whose cloak. She'd one boot on."
  run tom_check

# ---------------------------------------------------------------- the ending (run from Mari's camp talk)

[script tom_finale]
script:
  * Mari has stopped mid-sentence. She is looking past your shoulder, at the door, with the polite attention she gives to things that are actually there.
  cmp_mari: {wren}. There is a man standing in the draught. He came in behind you. I think he has come in behind you at every hall since you took his token off its hook.
  cmp_mari: You cannot see him. No. He is very faint, even to me, and I am practised at faint. He is asking me something. He asks it of everyone, and they hear only the door.
  "Old Tom Nobody": Beg pardon. Beg pardon, miss. You can see me? Nobody sees me. I've a question, if it's no trouble. Do you know my name? I had one. I've asked up and down every road there is, and they pull their collars up and walk on.
  cmp_mari: He cannot hear you, {wren}. I can. Tell me who he is, and I shall say it to him. Say it exactly; a name is a key, and he has been trying wrong ones in the lock for nine years.
  run tom_naming

[script tom_naming]
script:
  choice
    "Thomas Wainwright, of Highcalder."
      cmp_mari: "Thomas Wainwright, of Highcalder." ... No. He has shaken his head. He says it is like a coat with the wrong man's shoulders. Think again; I shall ask him to wait. He is good at waiting.
      run tom_naming
    "Thomas Cartwright, of Brindleford."
      run tom_named_scene
    "Tobias Cartwright, of Port Sable."
      cmp_mari: "Tobias Cartwright, of Port Sable." ... He started at "Cartwright". Then he lost it again. Half a key. Try once more.
      run tom_naming
    "I'm not sure. Give me time."
      cmp_mari: He says he has plenty. He says it without bitterness, which I find the hardest part to hear.

[script tom_named_scene]
script:
  cmp_mari: Thomas Cartwright. Of Brindleford. Wayfarer of the Lodge, nine notches. Your father made wheels. You have a daughter named Bess, who writes to you every year, and a dog.
  * The draught by the door stops. For the space of a breath there is a shape in it: a broad man in a patched coat, hat in both hands, with the face of somebody who has just been told the fare home.
  "Thomas Cartwright": Cartwright. Cart-wright. Da made wheels. I was making her a little cart, I'd three wheels done. ... Bess. BESS. She'll be, what, fifteen? She'll be tall. Her mother was tall. Is Button... miss, is my dog...
  if q.cmp_dog >= 100
    cmp_mari: I have met your dog, Master Cartwright. We were introduced. He has kept your place by the bed for nine years and he has not once considered doing otherwise. He is the most sincere person I know.
  else
    cmp_mari: Your dog is at the Brindleford hall, Master Cartwright. I am told he keeps your place by the bed. I have not had the honour; I intend to.
  "Thomas Cartwright": There was a babe. At Sorrel's End. The white was coming up the street like spilt milk, and there was a cradle in a doorway, and I thought: well, Tom, that's what the notches are for. I got her to the fence. I threw her. Did anyone...
  choice
    "She trims the lamp at Lastlight. Her name is Wynn." if tom_c6
      "Thomas Cartwright": A lamp-trimmer. Ha! At the end of the world. Well, somebody's got to. ... Wynn. That's a good short name. You can shout it across a yard.
    "Someone caught her. She lived."
      "Thomas Cartwright": Then it was a job done. Not witnessed. Not paid. But done. That's two of the three, and the Lodge'll take two.
    "You did. You finished it."
      "Thomas Cartwright": Finished. Aye. That's the only question they ask, at the hall. Not who you were. Whether you finished.
  cmp_mari: I cannot bring him across to your side of the page. I have not that art; I am not sure anyone ought to have it. But a named man is not lost. He will not walk the roads now. He knows which door is his.
  "Thomas Cartwright": Brindleford. The bunk by the wall. Pell'll have his boots on my blanket, the old thief. ... Thank you, miss. Thank you, whoever's with you; I can't see you, but there's a warm place in the room and I reckon that's you.
  * The token in your pack is hot enough to feel through the canvas. When you take it out there are letters on it, faint as a watermark, in a stamp nine years old: THOMAS CARTWRIGHT.
  take tom_blank_token
  give tom_cartwright_token
  give seed_luck
  give seed_life
  xp 3000
  rep lodge 6
  set tom_named
  quest tom_name 100
  cmp_mari: Is it always like that, on your side? One learns a name and the whole room is different? ... We had every name there was, in Asterane. We had them in indexes. I do not think we ever once said one the way you just did.

[npc tom_home]
name = Thomas Cartwright
sprite = char.tom
face = face.tom
script:
  * There is nobody in the second bed. There is a dent in the blanket, a warm place in the air, and a very old dog lying across what would be a pair of feet.
  if q.cmp_dog >= 100
    * Button opens one eye at you, thumps his tail twice, and shuts it again. He is off duty. It has been nine years.
  if hesper_erased
    * On the bedpost, under BESS, 5, AND CHEEKY, somebody has cut a new line with a knife you cannot see: "BESS, 15. TALL, I'M TOLD." And under that, fresh: "HIGHCALDER'S HURT. BRAM'S HOLDING. I'D HELP IF I'D HANDS."
  else
    * On the bedpost, under BESS, 5, AND CHEEKY, somebody has cut a new line with a knife you cannot see: "BESS, 15. TALL, I'M TOLD. WRITING BACK. PASSIM CARRIES. HE WALKS FAST."
  * Across the room Old Pell says, to nobody: "And you can take your boots off my side, Tom Cartwright." Then he looks surprised, and then he looks pleased, and goes on with his pipe.
