# Old Tom Nobody: the erased man who asks people his name. Six clues in six halls; the ending is Mari's to read.

[quest tom_name]
name = Old Tom Nobody
kind = side
region = Everywhere
level = 10
stage 10 = Somebody is missing from the Wayfarers' Lodge, and nobody knows it. He left traces in the Lodge halls and the Marginals' dens. Look for an odd patch on a wall, a bedpost or by a peg, and rub it. (Highcalder, Brindleford, Gravenhold, Zahirat, Port Sable, Lastlight.)
stage 50 = You know who he was. But he is erased, and nobody living can see or hear him. A companion who can read what has been rubbed out might be able to. Speak to such a companion in a Lodge hall.

[script tom_check]
script:
  if q.tom_name == 0
    quest tom_name 10
  if tom_clues >= 6 and q.tom_name < 50
    quest tom_name 50
    * That is the sixth clue. You have a first name, a surname in two halves, a town, a trade, a daughter and a dog. You know who he was. Now you have to find him.

[script tom_clue_hook]
script:
  if tom_c1
    * The forty-first hook. It is the only one in the hall with no dust on it.
    end
  set tom_c1
  add tom_clues 1
  * Forty hooks have tokens on them. The forty-first is empty, but it is clean. The plaster under it is worn pale, as if something hung there for years.
  * You lay paper on the plaster and rub. A Lodge token appears, with a boot, a road and a place for a name. There are nine small notches round the edge. The name is gone.
  * When you take the paper away, there is a token on the hook. It was not there before. It has no name on it, and it is warm.
  give tom_blank_token
  if party corwin
    corwin: Forty-one hooks. Bram counts forty tokens and always says forty-one. He doesn't notice. It was like that for me with Greywatch. Somebody's been erased, lamplighter.
  if party elowen
    elowen: Someone hung his token here every night for nine years. The wall still shows it. Nobody else remembers him.
  run tom_check

[script tom_clue_bed]
script:
  if tom_c2
    * The second bed. "T.C. HIS BED. KEEP OFF, PELL." Old Pell never sleeps in it.
    end
  set tom_c2
  add tom_clues 1
  * The bed by the wall is neatly made. Somebody makes it every morning, but nobody sleeps in it. There is something odd about the old varnish on the bedpost.
  * You rub the bedpost and find words cut with a knife. "T.C. HIS BED. KEEP OFF, PELL." Below are marks for a child's height: "BESS, 3." "BESS, 4." "BESS, 5, AND CHEEKY." They stop at six.
  * There is a dog's bowl on the floor by the bed. Someone has painted a name on it: BUTTON.
  if party saffi
    saffi: His initials were T.C. He had a daughter called Bess and a dog called Button. And someone still makes his bed and doesn't know why. I don't want to make a list of this one. He was a real person.
  run tom_check

[script tom_clue_tag]
script:
  if tom_c3
    * The debt tag on the hall's board: "OWED TO THOS. C...WRIGHT". The Dvarrin have dusted round it for nine years and never read it.
    end
  set tom_c3
  add tom_clues 1
  * This board shows what the Gravenhold Lodge owes and is owed. Each debt is a brass tag on a nail. Nobody ever seems to look at one of them. You lay paper over it and rub hard.
  * "OWED BY THE HALL OF GRAVENHOLD TO THOS. C———WRIGHT, WAYFARER OF HIGHCALDER: ONE FAVOUR, FOR THE MATTER OF THE WELL-CHILD. UNCLAIMED." The middle of the surname has been worn away.
  * So his first name was Thomas, and his surname starts with C and ends in "wright".
  if party brakka
    brakka: We've owed this man a favour for NINE YEARS, and nobody can say who he is? That's a disgrace! Who IS he? I'll pay him back myself!
  run tom_check

[script tom_clue_farid]
script:
  gld_farid: Friend, I saw your purse when you opened it. You carry a Lodge token with no name on it. May I look?
  * Farid turns the token over. Then he goes to his cabinet and searches for a long time.
  gld_farid: Nine notches, and a Highcalder stamp. A wayfarer with nine notches came through here in 1189. I have the first and second copies of his receipt. The name is missing on both.
  gld_farid: But the third copy goes to the Serrak, and they do not write down names. They write down what a person is and does. I sent Ssethi to look for it, and it was still there.
  gld_farid: "The cartwright's son, from the green town at the bridge. He mended this hall's wagon without being asked. He wanted no pay, but we gave him sixty gold." It is not a name, so it was not erased.
  set tom_c4
  add tom_clues 1
  if party saffi
    saffi: C, something, WRIGHT. Cartwright! His name was CARTWRIGHT! Oh, I could kiss a lizard. I won't. But I could.
  run tom_check

[script tom_clue_letters]
script:
  if tom_c5
    * Nine letters to "Da". You have left them as they were, tied up in order.
    end
  set tom_c5
  add tom_clues 1
  * A bundle of letters hangs on a nail behind the drying nets. The Marginals carry real post too, and letters they can't deliver end up here. There is an odd pale patch on the wall round the nail.
  * You rub the wall. Someone chalked a message there, and it was wiped away: "CAN'T FIND HIM. CAN'T THINK WHO. KEEP THEM ANYWAY. SAL."
  * There are nine letters, one for each year. The writing starts as a child's and ends as a young woman's. Each says: "To my Da, a Wayfarer, the Lodge, Highcalder." Each was sent back: NOT KNOWN AT THIS HALL. The last one is open.
  * "Da. Mother says I never had one and gets cross. I've got a little wooden wheel somebody was carving, not finished. I don't know why I write these, but it helps. I'm at Marrable's on Fish Quay, if you're real. Bess."
  if party nib
    nib: She writes to somebody nobody remembers. Every year. Nib does that too, with his song. ... Nib will not steal these. Nib is leaving them EXACTLY as they are.
  run tom_check

[script tom_clue_pack]
script:
  if tom_c6
    * The pack on the last peg. Garrick now hangs his cloak one peg further along, to make room for it.
    end
  set tom_c6
  add tom_clues 1
  * There is a pack on the last peg by the door, covered in nine years of dust. Four people hang their cloaks beside it every night, and none of them has ever asked whose it is. The wall behind it has an odd pale patch.
  * You rub the wall. Chalk writing appears, in Annic's hand: "1190. T. C. gone up to Sorrel's End to LOOK. Back by Thursday." Someone wiped it away later.
  * In the pack is a notice: "Something is eating the edge of the village. Come and look." There is also a little wooden cart with three of its four wheels, and one knitted boot for a baby.
  * Garrick is watching you. "Wynn, the lass who does the lamp," he says slowly. "The year Sorrel's End was erased, somebody threw a baby over the fence to us. That was her. She was wrapped in a wayfarer's cloak, and she had one boot on. We never knew whose cloak it was."
  run tom_check

# ---------------------------------------------------------------- the ending (run from Mari's camp talk)

[script tom_finale]
script:
  * Mari stops in the middle of a sentence. She is looking past you, at the door.
  cmp_mari: {wren}. There is a man standing by the door. He came in behind you. I think he has followed you to every hall since you took his token off its hook.
  cmp_mari: You cannot see him. He has been erased, and he is very faint, even to me. He is asking me something. I think he asks everyone, but nobody hears him.
  "Old Tom Nobody": Beg pardon, miss. You can see me? Nobody sees me. Do you know my name, please? I had one, and I've lost it. I've asked on every road there is, and nobody answers.
  cmp_mari: He cannot hear you, {wren}, but he can hear me. Tell me who he is, and I shall say it to him. It must be exactly right. He has been looking for his name for nine years.
  run tom_naming

[script tom_naming]
script:
  choice
    "Thomas Wainwright, of Highcalder."
      cmp_mari: "Thomas Wainwright, of Highcalder." ... No. He shakes his head. He says it does not feel like his. Think again. He will wait.
      run tom_naming
    "Thomas Cartwright, of Brindleford."
      run tom_named_scene
    "Tobias Cartwright, of Port Sable."
      cmp_mari: "Tobias Cartwright, of Port Sable." ... He looked up when I said "Cartwright". Then he lost it again. Part of it must be right. Try once more.
      run tom_naming
    "I'm not sure. Give me time."
      cmp_mari: He says to take your time. He has waited this long. He is very kind about it.

[script tom_named_scene]
script:
  cmp_mari: Thomas Cartwright, of Brindleford. Wayfarer of the Lodge, nine notches. Your father made wheels. You have a daughter named Bess, who writes to you every year. And you have a dog.
  * For a moment you can see him: a broad man in a patched coat, with his hat in both hands. He looks as if he might cry.
  "Thomas Cartwright": Cartwright. That's me. Da made wheels. I was making her a little cart. I'd done three wheels. ... Bess. BESS! She'll be fifteen now. She'll be tall, like her mother. And Button... miss, is my dog...
  if q.cmp_dog >= 100
    cmp_mari: I have met your dog, Master Cartwright. He is well. He has waited for you for nine years, and he never gave up.
  else
    cmp_mari: Your dog is at the Brindleford hall, Master Cartwright. I am told he still waits for you. I have not met him yet, but I mean to.
  "Thomas Cartwright": There was a baby, at Sorrel's End. Everything was going white, and she was in a cradle in a doorway. I ran with her to the fence and I threw her over. Did anyone catch her?
  choice
    "She trims the lamp at Lastlight. Her name is Wynn." if tom_c6
      "Thomas Cartwright": She trims the lamp! Ha! Good for her. ... Wynn. That's a good name.
    "Someone caught her. She lived."
      "Thomas Cartwright": She lived. ... Then I did what I went there for. Good. That's good.
    "Yes. You finished the job."
      "Thomas Cartwright": Finished it. Aye. That's what they always ask at the hall. Did you finish the job? I did.
  cmp_mari: I cannot bring him back to your side. I do not know how. But he has his name again, so he is not lost. He can go home now.
  "Thomas Cartwright": Brindleford. The bed by the wall. I bet Pell's had his boots on my blanket, the old thief. ... Thank you, miss. And thank your friend for me. I can't see you, friend, but I think I can feel you there.
  * The token in your pack grows hot. When you take it out, there are faint letters on it: THOMAS CARTWRIGHT.
  take tom_blank_token
  give tom_cartwright_token
  give seed_luck
  give seed_life
  xp 3000
  rep lodge 6
  set tom_named
  quest tom_name 100
  cmp_mari: In Asterane we had lists of every name there was. I do not think we ever said one the way you just did. ... Thank you for letting me help.

[npc tom_home]
name = Thomas Cartwright
sprite = char.tom
face = face.tom
script:
  * The second bed looks empty, but there is a dent in the blanket. A very old dog is lying across the foot of it, as if across somebody's feet.
  if q.cmp_dog >= 100
    * Button opens one eye, thumps his tail twice and goes back to sleep. He is not waiting any more.
  if hesper_erased
    * There is a new line on the bedpost, under BESS, 5, AND CHEEKY: "BESS, 15. TALL, I'M TOLD." And under that, freshly cut: "HIGHCALDER'S HURT. BRAM'S HOLDING ON. WISH I COULD HELP."
  else
    * There is a new line on the bedpost, under BESS, 5, AND CHEEKY: "BESS, 15. TALL, I'M TOLD. I'M WRITING BACK TO HER. PASSIM IS CARRYING IT."
  * Across the room Old Pell says, "And take your boots off my side, Tom Cartwright." He looks surprised. Then he smiles and goes on smoking his pipe.
