# Companion quests, first half: Corwin (The Struck Name), Saffi (Marginal Notes), Elowen (The Longest Arm).
# Each companion has a "camp" self in every Lodge hall; gld_hall says which hall this is.

# ================================================================ CORWIN: The Struck Name

[quest cmp_struck]
name = The Struck Name
kind = companion
region = Caldermark
level = 14
stage 10 = Corwin thinks someone came south from Harrow's Ford on the night it was erased. The Highcalder Lodge writes down everyone who comes through its door. Speak to Corwin in the Highcalder hall.
stage 20 = In 1190 the Lodge found homes for twelve people "from the north". One of them, Wenna, is the cook at the Gravenhold hall. Speak to Corwin there.
stage 40 = Dame Isolde carried twelve people over the bridge at Harrow's Ford, and cut something into its rail. The ford is in the north march, west of Greywatch. Cross the bridge with Corwin in the party, and rub the rail.
stage 50 = Her name is still there, under the line she cut. Speak to Corwin in any Lodge hall.

[npc cmp_corwin]
name = Corwin
sprite = char.corwin
face = face.corwin
script:
  if q.cmp_struck == 0 and has_writ
    * Corwin is standing by the wall of hooks with a cup in his hand. He isn't drinking from it.
    cmp_corwin: Every hall has a wall like this. There's a hook with your name on it, and they turn it to the wall if you don't come home.
    cmp_corwin: Nine years ago I spoke at Isolde Kerr's funeral. There was an empty coffin with her shield on it. I said she was the best of us. And she was there, standing at the back.
    if fal_isolde_done
      cmp_corwin: And she was on the Old Bridge with her crest scored out, and she never told me why. Isolde never did anything without a reason. I still want to know what it was.
    else
      cmp_corwin: She's alive, lamplighter. She's working for the Redactors, and she's scored out her own crest. Isolde never did anything without a reason. I want to know what it was.
    cmp_corwin: She stayed behind to guard Harrow's Ford while I took the army south. She never came back. By morning the whole village was erased, and nobody but me remembered it.
    cmp_corwin: If anyone got out of that village, they went south. The first open door on that road is the Lodge at Highcalder, and Bram writes down everyone who comes in. I want to read his book for 1190. I don't want to do it alone.
    choice
      "Then we'll read it together."
        cmp_corwin: Hm. Thank you.
      "You, asking for help? Shall I fetch a doctor?"
        cmp_corwin: Fetch a bottle, it's cheaper. ... No. Don't. I've stopped.
      "You should have looked nine years ago."
        cmp_corwin: I should have. I was too busy trying to forget.
    quest cmp_struck 10
  elif q.cmp_struck == 10
    if gld_hall == 2
      run cmp_struck_daybook
    else
      cmp_corwin: We need the Highcalder hall. Bram has kept his books since the hall was founded. I'll meet you by his wall.
  elif q.cmp_struck == 20
    if gld_hall == 4
      run cmp_struck_wenna
    else
      cmp_corwin: Gravenhold. We're looking for a cook called Wenna, who salts everything twice. I keep practising what I'll say to her. It never sounds right.
  elif q.cmp_struck == 40
    cmp_corwin: The ford is north, in the march, west of Greywatch Keep. I know the road. I've dreamed about it for nine years. Take me with you when you go, lamplighter. I have to cross that bridge myself.
  elif q.cmp_struck == 50
    run cmp_struck_end
  elif gld_hall == 1
    if isolde_spared
      cmp_corwin: I keep watching that door. Isolde would never come to a place like this. Too many people. ... I watch it anyway.
    else
      cmp_corwin: You can see the Speckled Hen from this window. I sat in there for nine years. Hobb still has what I owe him chalked up behind the bar. He won't wipe it off. He says visitors like it.
  elif gld_hall == 2
    if aldric_dead
      cmp_corwin: King Aldric was a kind man. When I gave him my spurs back, he said, "I shall keep them for you, Hale." I should have come back sooner.
    else
      cmp_corwin: Bram and I served at the Keep in the same years. He left to help people. I stayed and followed orders. I think he chose better.
  elif gld_hall == 4
    cmp_corwin: Dvarrin ale. It's as thick as tar. I've had two. I've had worse. I've had worse this week.
  elif gld_hall == 6
    cmp_corwin: I don't like boats. You can talk sense to a horse.
  elif gld_hall == 8
    cmp_corwin: It's bitterly cold. I mended fences for nine years so I'd never have to stand guard like this again. And do you know, lamplighter, I slept like a baby.
  elif cmp_struck_name_done
    cmp_corwin: "Don't brood," she says. Hm. I'm not. I'm oiling a strap.
  elif !has_writ
    cmp_corwin: These people fight for money and they say so. That's honest work. Go on, lamplighter. I'll be here.
  else
    cmp_corwin: I'm sitting this one out. Don't thank me. Thank the chair. It's doing the work.

[script cmp_struck_daybook]
script:
  * Bram Oakhand takes the book for 1190 from the top shelf and opens it carefully on the desk.
  gld_bram: Autumn. Here it is. "Ninth of Leaf-fall. Twelve people from the north, in a carter's wagon. Seven children, three women, two old men. Wet through. None can say where from. A girl says: a lady in iron carried me."
  gld_bram: I remember them now that I read it. Strange that I'd forgotten. They came with a purse of money and a note. I pasted the note in.
  * The note is written on a torn page, in stiff, upright letters: "Twelve from the north. Find them hearths."
  cmp_corwin: ... That's Isolde's writing. I read her duty lists for four years. I'd know it anywhere. But there's no name on it.
  gld_bram: There was one. See the bottom edge? It's been cut off with something very sharp.
  cmp_corwin: Twelve. I marched four hundred men away from that ford, because I was ordered to. She went back in with six men and brought out twelve people.
  choice
    "Four hundred men came home because of you."
      cmp_corwin: They did. But I still left a village behind. I've thought about it for nine years.
    "She always had to do better than you."
      cmp_corwin: Ha. ... She did. Every drill, every time. I never minded. I could make the men laugh, and she couldn't.
    "Where are the twelve now?"
      cmp_corwin: Good question. Bram?
  gld_bram: We used the purse to find them homes. Most went to farms in the Vale. A woman called Wenna went north to cook at the Gravenhold hall. Hulda wrote to complain that she salts everything twice. She should still be there.
  quest cmp_struck 20

[npc cmp_wenna]
name = Wenna
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if cmp_struck_name_done
    cmp_wenna: Isolde Kerr. I say her name while I stir the pot. I still can't remember her face, but I have her name now. Soup?
  elif q.cmp_struck >= 50
    cmp_wenna: You went there! I can see it in his face. He looks better. Did you count the planks? ... Twenty-two. I KNEW it!
  else
    cmp_wenna: Twenty-two planks. If you go to the bridge, count them for me. It's the only thing I remember from before. I'd like to know it's true.

[script cmp_struck_wenna]
script:
  cmp_corwin: The kitchen's through there. ... Give me a moment, lamplighter. I've been less afraid before a battle.
  choice
    "Take your time. I'm right here."
      cmp_corwin: So you are. Right. Let's go.
    "She's a cook, Corwin. The worst she can do is feed you."
      cmp_corwin: You haven't tried Dvarrin soup. Right. Let's go.
    "You've waited nine years. Knock."
      cmp_corwin: That's an order, is it? Right. Let's go.
  scene walk cmp_corwin 3,6
  * He knocks at the kitchen hatch.
  scene here cmp_wenna 5,2
  scene walk cmp_wenna 4,6
  * She is a small old human woman, and she is wiping flour from her hands.
  cmp_wenna: If it's about the salt, the Dvarrin like it. ... Oh. A knight. We don't get knights up here.
  cmp_corwin: Mistress, in the autumn of 1190 you came to Highcalder in a carter's wagon. May I ask where you came from?
  cmp_wenna: I don't know, ser. None of us did. When I try to remember, it's all white. The first thing I know is a bridge in the dark, and somebody carrying me. I was fifty-one.
  cmp_wenna: It was a woman in armour. She kept saying, "Count the planks, mistress. Count them with me." There were twenty-two. I've forgotten my own mother's name, but I remember those twenty-two planks.
  cmp_wenna: She went back for us again and again, twelve times in all. The last time, a man was waiting on our side. A quiet man in a grey coat, like a scholar. They talked for a long time. Then she drew her sword and held it out to him, handle first.
  cmp_wenna: He didn't take it. He nodded at the twelve of us and said something. She looked at us. Then she went to the bridge rail and cut something in the stone with that sword. One stroke.
  cmp_wenna: After that I couldn't remember her face. I still can't. She saved my life, and I can't remember her face.
  * Corwin stands very still.
  cmp_corwin: That was Vael. He threatened the twelve, so she gave him her word to serve him. Then she struck out her own name. That way nobody could ever trace them through her. She did it to keep them safe.
  cmp_corwin: Mistress. I was in command at Greywatch that night. I gave the order to fall back. I'm the one who left you there.
  * A pot boils over behind the old woman, and she lets it.
  cmp_wenna: Are you. Well. I used to think about what I'd say to that man if he ever came. ... I think you've said worse to yourself already.
  cmp_wenna: Sit down, you big rusty thing. You had four hundred men to bring home. She had twelve of us. All of them needed somebody. Have some soup. It's salted.
  cmp_wenna: And take this. It's the strap from her shield. It snapped when she put me down, and I've kept it in the flour bin for nine years. I didn't know whose it was. Now I do.
  give cmp_harrowby_strap
  cmp_wenna: The bridge is still there. It's in the north march, west of Greywatch Keep, where the road goes down to the river. Nobody goes there now.
  set cmp_ford_known
  quest cmp_struck 40

[script cmp_bridge_scene]
script:
  if cmp_bridge_won or q.cmp_struck < 40
    end
  set cmp_with 0
  if party corwin
    set cmp_with 1
  if !cmp_with
    * The bridge. You count twenty-two planks. On the other side there is only white. Corwin needs to be here for this. Come back with him in the party.
    warp cmp_harrowby_bridge A
    end
  * North of the river there is nothing at all, not even ruins. The road crosses the bridge and stops in plain white.
  corwin: Harrow's Ford. There was a mill here, and a bell. There was a woman who sold us eggs and charged far too much. ... Twenty-two planks. Wenna was right.
  scene foes 6,4 redactor_censor redactor_acolyte redactor_acolyte
  * Three people in blank masks have stood up at the far end of the bridge. They have been on guard here for a long time.
  "Picket": Nobody comes to this bridge. We have guarded it for nine years, in case somebody remembers what was here. And now here is the knight who left.
  "Picket": Dame Isolde said you would never come. She said you would rather drink.
  corwin: She's usually right. Not today. Get off her bridge.
  battle redactor_censor redactor_acolyte redactor_acolyte
  if won
    set cmp_bridge_won
    scene foes
    * Only their masks are left. Corwin looks at the bridge rail, where names are cut into the stone.
    corwin: It was a custom at Greywatch. On your first night guarding the ford, you cut your name in the rail. Mine is there. Hers was next to it. We did it on the same night. Lamplighter, you can read things that have been rubbed out. Would you?

[script cmp_bridge_rub]
script:
  if !cmp_bridge_won
    * There are names cut into the bridge rail. Something at the far end is watching you.
    end
  if cmp_bridge_rubbed
    * CORWIN HALE, 1171. Beside it, under one straight cut: ISOLDE KERR, 1171. You can still read it.
    end
  set cmp_bridge_rubbed
  * You rub the rail and the names appear in rows. Aldous Marsh, 1050. Three brothers called Tunn. CORWIN HALE, 1171, with a big curly line under it.
  * The stone beside his name is smooth, with one deep, straight cut across it. You lay the paper over it and rub.
  * Faint letters appear under the cut. ISOLDE KERR. 1171.
  * Below, someone has scratched a message in a hurry with the point of a sword: "C. YOU TOOK THEM HOME. I TOOK THESE. BOTH WERE THE JOB. DON'T BROOD. I."
  if party corwin
    * Corwin reads it twice. He puts his hand flat on the rail.
    corwin: "Don't brood." ... Nine years. She left me a message here, and I never came to read it.
    corwin: She lived. She got twelve people out, and paid for it, and left me a note. A rude one.
    choice
      "She left you a message, Corwin. She wanted you to know."
        corwin: And she left it on the one bridge I was too ashamed to cross. That's just like Isolde.
      "Her name is crossed out, but you can still read it."
        corwin: So you can. ... So you can. Then she's not gone. There's still a chance for her.
      "She told you not to brood. So stop."
        corwin: ... Aye. Hale reporting, Dame Isolde. I'm late. I'm sober. And I'm not brooding.
    * He takes the rubbing from you, folds it and puts it inside his breastplate.
  else
    * Corwin should see this. You fold the rubbing carefully and keep it for him.
  quest cmp_struck 50

[script cmp_struck_end]
script:
  if fal_isolde_done
    cmp_corwin: I keep taking that rubbing out to read it. The paper's wearing thin.
    cmp_corwin: A knight is someone who keeps a promise, even when it's hard. Isolde promised to serve Vael, to keep those people safe. She kept that promise for nine years.
    cmp_corwin: She went off that bridge thinking nobody knew where her name was. It was on the rail the whole time, next to mine. I'd have liked to tell her.
    cmp_corwin: Well. I've read it, and so have you, and nobody can make you forget. So that's one place she's safe.
  else
    cmp_corwin: I keep taking that rubbing out to read it. The paper's wearing thin. I'll have to stop, or there'll be nothing left to show her.
    cmp_corwin: A knight is someone who keeps a promise, even when it's hard. Isolde promised to serve Vael, to keep those people safe. She's kept that promise for nine years. I can't ask her to break it.
    cmp_corwin: But I can tell her that her name is still on that rail, next to mine. I've read it, and so have you. And nobody can make you forget. So her name is safe now.
    cmp_corwin: We'll meet her again, and she'll have her sword out. When we do, put me in front. I never could beat her. I just want to tell her.
    choice
      "You'll be in front. I promise."
        cmp_corwin: Hm. I know what your promises are worth. Thank you.
      "What if she cuts your head off while you're talking?"
        cmp_corwin: Then I'll have to be quick. She always said I talked too long.
      "Say it well. You may only get one try."
        cmp_corwin: One's enough. I won't waste it.
  cmp_corwin: Here, watch my feet. This is how she stood on guard. Feet wide, shield high, and nothing moves you. She taught it to every squire at Greywatch. I haven't done it since the night I left. My legs still remember.
  learn corwin iron_vow
  give seed_guard
  give seed_life
  xp 900
  rep crown 2
  set cmp_struck_name_done
  quest cmp_struck 100
  cmp_corwin: Don't thank me. Thank the armour. ... And, lamplighter? Thank you for coming with me to read it.

# ================================================================ SAFFI: Marginal Notes

[quest cmp_notes]
name = Marginal Notes
kind = companion
region = Qasreth
level = 16
stage 10 = Saffi has found a schoolbook with her mother's notes in the margins. Her mother's books were all sold off. The sale mark leads to a bookseller in the Marginals' den under the Night Bazaar in Zahirat (the shabby door).
stage 20 = The bookseller says the last book went to a pawnbroker in the Net-loft at Port Sable (the Marginals' shabby door there).
stage 30 = You have "A Child's First Glyphs". The writing in it is fading. Bring it to Saffi in any Lodge hall.

[npc cmp_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  if q.cmp_notes == 0
    * Saffi is standing by the shelf where travellers leave old books. She is holding one of them open, very carefully.
    cmp_saffi: Three things. One: this is "Elements of Glyphic Grammar", and it's a bad book. Two: somebody has written notes in it, in pencil. "No." "Wrong, see page 40." "This man cannot write."
    cmp_saffi: Three. I know that writing. She always underlines things twice. It's my mother's.
    cmp_saffi: She wrote in all her books. She had four hundred, and she argued with every one. Then she caught a fever and died. The palace sold her books because they'd been "spoiled". They could be anywhere now.
    cmp_saffi: I am not going to cry in front of all these people. So, let's make a plan. There's a sale mark inside the cover: Lot Nine, the Night Bazaar. The dealers under the Night Bazaar sell stolen things. There's a door there I was never allowed to go near.
    give cmp_book_one
    choice
      "Then let's go there."
        cmp_saffi: Just like that? ... Yes. All right. Thank you. I thought I'd have to talk you into it.
      "She wrote 'No' in four hundred books? I think I'd have liked her."
        cmp_saffi: She'd have told you to stand up straight. That meant she liked you. It took me years to work that out.
      "We find the books and we're done."
        cmp_saffi: Yes. Good. That's simple. I can do that.
    quest cmp_notes 10
  elif q.cmp_notes == 10
    cmp_saffi: We need the Night Bazaar in Zahirat, through the shabby door. Look for a book dealer who doesn't ask where his books came from.
  elif q.cmp_notes == 20
    cmp_saffi: The book is with a pawnbroker in Port Sable. My mother's book, in a pawnshop! No, I'm fine. But can we please hurry?
  elif q.cmp_notes == 30
    run cmp_notes_end
  elif gld_hall == 2
    if hesper_erased
      cmp_saffi: I keep starting to say "the Archmagister says", and then I can't think who I mean. I had a teacher. I know I did, because someone marked all my essays. I'm going to keep them.
    else
      cmp_saffi: I can see the Athenaeum from here. I'm supposed to be on door duty. They think I've been standing there for eleven weeks.
  elif gld_hall == 5
    if saffi_revealed
      cmp_saffi: The steward keeps bowing to me. I asked him to stop, and he bowed and said yes.
    else
      cmp_saffi: Don't say my family name in here. In Zahirat somebody is always listening.
  elif gld_hall == 3
    cmp_saffi: The notice board is a tree, and the notices are pinned up with thorns. It's pretty, but they keep falling off. Nobody will let me fix it.
  elif gld_hall == 7
    cmp_saffi: The steward says the floor is "mostly" floor. I asked which parts aren't. He said Mudge finds out when I do.
  elif gld_hall == 8
    cmp_saffi: One: it's cold. Two: fire is my best subject. Three: the steward has asked me to stop "helping" with the fireplace. His eyebrows will grow back.
  elif q.cmp_notes >= 100
    cmp_saffi: I've started writing in my own books, in pencil. Mostly I write "No". It's fun. I see why she did it.
  else
    cmp_saffi: I'm reading. If you need something set on fire, cough twice.

[npc cmp_bookseller]
name = Yusuf the Unbound
sprite = char.merchant
face = face.folk.merchant.1
script:
  if q.cmp_notes == 10
    cmp_bookseller: Books? I have plenty, and I do not ask where they came from. Lot Nine, from the palace sale? Yes, I had it. Old schoolbooks and histories with writing all over them. I sold most of them to sailors.
    cmp_bookseller: I kept one, because I liked the notes in it. "The Calligarchs: A Flattering History." The printed part is full of lies. The pencil notes tell the truth. The price is three hundred gold.
    choice
      "Three hundred. Here." if gold >= 300
        gold -300
        cmp_bookseller: You did not bargain. Then you know what it is worth. Be gentle with it. The paper is old.
        run cmp_notes_two
      "Saffi, have a look at his list of books while I think." if party saffi
        saffi: One: you've spelled "encyclopaedia" wrong. Two: you've mixed up Marwan the Elder and Marwan the Younger. Three: half these prices are out of date. Four...
        cmp_bookseller: Stop! Please, stop! Who is this? ... You write just like her. She was your mother? Oh, I am a fool. Take the book. It belongs to you.
        run cmp_notes_two
      "Not today."
        cmp_bookseller: I will keep it for you. I read a page of the notes every evening. She is very rude about Nasrin the Second. I enjoy it.
  elif q.cmp_notes >= 20
    cmp_bookseller: I miss those pencil notes. Tell the young scholar I will buy any book she has written in.
  else
    cmp_bookseller: I sell old books. I do not ask where they came from. Look as long as you like, but please do not lick your thumb.

[script cmp_notes_two]
script:
  give cmp_book_two
  * You open the book. The printed page says the third Calligarch "ruled with great wisdom". The pencil note beside it says: "He lost two wars and a river. No."
  * Further on there is a picture of a stern girl of twelve, THE PRINCESS NASRIN. The note says: "N. will be Calligarch. She will be good at it, and she will hate it. Please be kind to her, even if she won't let you."
  * There is a note inside the cover, too: "S. asked me today why there is no writing on the sky. I told her there is, but we can't read it yet. She said, 'Then I'll learn.'"
  if party saffi
    saffi: (quiet) I don't remember asking that. But I remember the answer. I've told people that for eleven years. I thought I'd made it up.
  cmp_bookseller: There was one more book, a child's first reader with even more notes in it. A pawnbroker from Port Sable took it to settle a debt. Her name is Ines. She has a shop in the Net-loft. Look for three brass balls.
  quest cmp_notes 20

[npc cmp_pawnbroker]
name = Three-Ball Ines
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.cmp_notes == 20
    cmp_pawnbroker: The child's book, with the scribbles? You can HAVE it. I don't want any money. I just want it out of my shop.
    cmp_pawnbroker: The pencil is disappearing. Every page was full of it when the book came in. Now the back pages are bare, and it gets worse every month. It scares me. Take it away.
    give cmp_book_three
    * "A Child's First Glyphs." It has big letters and bright pictures. The front half is full of pencil notes. The back half is clean and white, and the notes in the middle are very faint.
    if party saffi
      saffi: That's my book. I learned to read from it. I chewed that corner. ... It's fading, like the villages. They're erasing my mother's writing, and I never even read all of it. I was only NINE...
      saffi: No. Let's make a plan. We need a table and a good lamp. I'll read every word that's left out loud to you, because nobody can make you forget. Come on.
    quest cmp_notes 30
  elif q.cmp_houses == 20
    run cmp_houses_bell
  elif q.cmp_houses >= 30
    cmp_pawnbroker: The bell's paid for and the ticket's torn up. It's very quiet in here without it. The cat keeps looking at the shelf.
  else
    cmp_pawnbroker: I lend money, and I keep your things until you pay it back. Don't tell me your troubles. Everybody has some.

[script cmp_notes_end]
script:
  * Saffi has cleared a table and borrowed the best lamp in the hall. The book is in front of her. She has rolled up her sleeves.
  cmp_saffi: Sit there and listen. I'm going to read you every note that's left. The Fading can't make you forget, so if you've heard them, they're safe. That's the plan. It's a good plan.
  cmp_saffi: Page three. "Kindle. S. drew this on the nursery wall and burned the wall down." Page seven. "Mend: she won't learn this one. She thinks it is for people who make mistakes." ... I did think that. I still can't do it.
  cmp_saffi: Page twelve is Glint, the first light. She wrote: "S., you will read this at twenty-two and think you are too old for it. You are not. Nobody is too old for page twelve."
  cmp_saffi: I'm twenty-two. I only learned Glint this year. ... How did she know THAT?
  * She turns the page. The pencil is so faint here that she has to hold the book close to the lamp.
  cmp_saffi: This is the last one. Page fourteen, at the bottom. "S., when you are grown I should like you to know that I"
  cmp_saffi: That's all. It just stops. ... There was more. I read it when I was nine, and I didn't understand it. Now it's gone, and I can't remember what it said.
  choice
    "You've read so many of her notes. How do they usually end?"
      cmp_saffi: She corrects something, usually. ... And then sometimes, at the very bottom, she says something kind.
    "Then write back to her. There's room underneath."
      cmp_saffi: Write in HER book? ... Yes. She'd say that's what the margins are for.
    "It's gone, Saffi. Write the next line yourself."
      cmp_saffi: That's a horrible thing to say. ... But you're right. All right.
  * She takes a pencil from behind her ear and writes underneath, small and fast.
  cmp_saffi: "Mother. One: you were wrong about page forty. Two: you were right about everything else, which is very annoying. Three: I should like you to know that I"
  * The pencil stops. Saffi looks at what she has written. Then she gives a small laugh.
  cmp_saffi: Oh. I can't finish it either.
  cmp_saffi: (quiet) She wrote "No" on my toast once. In jam.
  take cmp_book_three
  give cmp_mothers_primer
  * There is one more note on the next page, beside the symbol for Hasten: "S. will like this one. Everyone else, look out."
  learn saffi hasten
  give seed_wit
  give seed_ink
  xp 1100
  quest cmp_notes 100
  cmp_saffi: I'm keeping the other two books as well. I want to finish her notes in the history. She missed several mistakes in chapter nine.

# ================================================================ ELOWEN: The Longest Arm

[quest cmp_arm]
name = The Longest Arm
kind = companion
region = Thornwald
level = 15
stage 10 = The writing on Elowen's skin is fading. Next to go are the lines about Alder Fenn, a trapper who died a hundred and fifty years ago. She wants to see his grave before she forgets him. It is on the third level of Harrow Holt, on the southern edge of the Thornwald. Take her there and rub the stone.
stage 20 = Fenn left her a tin of string and a note she had never seen. Speak to Elowen in any Lodge hall.

[npc cmp_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  if q.cmp_arm == 0
    * Elowen is sitting in the corner with her back to the room. She is unlacing her left sleeve. She does not stop when she sees you.
    cmp_elowen: Sit. I am going to ask you for something private, and I would like to do it quickly.
    cmp_elowen: My life is written on my arm. All Sylvar have this. We say that a life must be read by someone else, or it does not count. I would like you to read mine aloud, now, before it fades.
    * She holds her arm to the lamp. The skin round her wrist is bare. Above that, fine green-brown writing goes up her arm.
    cmp_elowen: The bare part was my childhood. I know what was written there, but I cannot remember it now. Start at the edge. Read what will go next.
    * You do not know the Sylvar language. But when you look at the lines, you find that you can read them.
    * "In the year of the red acorns she guarded the south woods, and met there a man who set snares badly. She told him so. He laughed, and she liked it. She guarded the south woods for thirty years."
    cmp_elowen: His name was Alder Fenn. He was a human, a trapper. He lived for fifty-one winters, and I knew him for thirty of them. There are only four lines about him. I never thought I would need them to remember him.
    cmp_elowen: They will be gone by midsummer. I made his gravestone myself. It is in Harrow Holt, where his cabin was. I would like to stand there once more while I still know who he was. Will you come with me?
    choice
      "Of course. And I'll remember him afterwards."
        cmp_elowen: You never met him. ... No, I see. You will remember him for me. Thank you.
      "A human who couldn't set a snare. You do like hopeless humans."
        cmp_elowen: I have liked one hopeless human in two hundred and ten years. ... Perhaps two.
      "Then we should go before midsummer."
        cmp_elowen: Yes. My people never hurry. But this time I must.
    quest cmp_arm 10
  elif q.cmp_arm == 10
    cmp_elowen: Harrow Holt is where the Thornwald meets the fen. Look for an arrow and his letters, cut into an oak at the edge. The grave is on the third level. Take me with you, please.
  elif q.cmp_arm == 20
    run cmp_arm_end
  elif gld_hall == 3
    if jars_kept
      cmp_elowen: My mother walked past this window this morning. She was smiling, and she did not know me. They tell me it was her choice. I am trying to accept it.
    elif jars_smashed
      cmp_elowen: My mother shouted at me this morning about my boots. She has not done that for forty years. I had forgotten how much I disliked it. I have left them muddy.
    else
      cmp_elowen: I hung my first token on that branch a hundred and sixty years ago. Tamsel says it is still there. The tree has grown over it.
  elif gld_hall == 1
    cmp_elowen: Humans build such low ceilings. I keep hitting my head.
  elif gld_hall == 5
    cmp_elowen: Somebody planted every leaf in this city by hand. I have been watering the violets on the steward's desk. He thinks it is a miracle. I have not told him.
  elif gld_hall == 6
    cmp_elowen: I sat by the sea for an hour this morning. It was very restful. I miss the trees.
  elif gld_hall == 8
    cmp_elowen: Nothing grows here. I looked. I found one small patch of lichen on the north wall. I told it that it is doing very well.
  elif q.cmp_arm >= 100
    cmp_elowen: I waxed his bowstring last night. It did not need it. I like to do it anyway.
  else
    cmp_elowen: I am resting. Go on. I will be here when you come back.

[script cmp_holt_scene]
script:
  if cmp_holt_won or q.cmp_arm != 10
    end
  set cmp_with 0
  if party elowen
    set cmp_with 1
  if !cmp_with
    scene visit gld_room_clearing A
    scene foes 8,7 faded_warden faded_warden thorn_knight
    * This is Alder Fenn's grave. Three grey figures with bows are guarding it. Elowen should be here for this. Bring her with you.
    scene back
    end
  scene visit gld_room_clearing A
  scene foes 8,7 faded_warden faded_warden thorn_knight
  scene hero 8,11
  * There was a cabin here once. Three grey figures are guarding a low stone covered in moss. Two of them are Sylvar, and the skin of their arms is completely bare.
  elowen: That is Ysmeine. She guarded the south woods after me. And that is Corrow, who could never learn to whistle. They have forgotten everything except that they must guard this place. They do not know why.
  elowen: Look at them, {wren}. That will happen to me. It is very quiet. I thought it would look more like a fight.
  * The grey wardens turn and raise their bows.
  battle faded_warden faded_warden thorn_knight
  if won
    set cmp_holt_won
    scene fall faded_warden
    scene hero 8,9
    * The wardens lie still. Elowen kneels and laces up Ysmeine's open sleeve.
    elowen: She would not want anyone to see her arm like this. ... Read me the stone, {wren}. I cut it deep, but now it is covered in moss. I am afraid that his name is gone. I do not want to be the one to find out.
  scene back

[script cmp_fenn_grave]
script:
  if q.cmp_arm == 10 and !cmp_holt_won
    run cmp_holt_scene
  if q.cmp_arm != 10 or !cmp_holt_won
    * The moss here looks odd. There may be something under it, but you leave it alone for now.
    end
  scene visit gld_room_clearing B
  * You lay paper on the moss and rub. Neat Sylvar letters appear: "ALDER FENN. FIFTY-ONE WINTERS. HE SET SNARES BADLY AND WAS LOVED WELL. E. A. CUT THIS."
  * There is more writing lower down. It is a human's untidy writing, scratched with the point of a knife.
  * "El. When you've forgot me, as you'll have to, there's string in the tin. It's good string. Use it. A. F."
  * There is a hollow under the stone. Inside is an old green tin, and in the tin is a bowstring, still dry and strong.
  if party elowen
    elowen: ...
    elowen: He wrote that after I cut the stone. He was dying then. He could barely lift a cup. He must have crawled here.
    elowen: He knew that I would forget him one day, because I will live so much longer. He knew it a hundred and fifty years ago. And he was not angry. He left me string.
    elowen: I have been so afraid of being forgotten. He was not afraid. He only wanted me to have something useful when he was gone.
    choice
      "He loved you."
        elowen: Yes. He did. He was never any good at saying it.
      "He planned ahead better than a Sylvar."
        elowen: He did. He would never let me forget it. ... I wish he were here to tell me so.
      "Then use it. He told you to."
        elowen: Yes. He did not even say please. He never did.
    * She takes the old string off her bow and puts on Alder Fenn's. She pulls it back to her ear and lets it down again.
    elowen: It is still good, after a hundred and fifty years. Human lives are so short. I used to feel sorry for you. Today I do not.
    give cmp_fenn_string
    quest cmp_arm 20
  else
    * You put the tin back where it was. Elowen should be the one to open it. Bring her here in the party.
  scene back

[script cmp_arm_end]
script:
  * Elowen is in the corner again, holding her arm to the lamp. The bare skin has crept a little higher. The four lines about Alder Fenn will go next.
  cmp_elowen: Please read them once more, aloud. I know we cannot keep them. I would like to hear them before they go.
  * You read. "In the year of the red acorns she guarded the south woods, and met there a man who set snares badly." The hall goes quiet. A wayfarer by the board takes off his hat.
  * As you finish the fourth line, it fades away. Elowen does not move. She is looking at her shoulder.
  cmp_elowen: {wren}. There is something new, high up. I felt it appear.
  * She turns to the lamp. High on her shoulder, far above the bare skin, there is a new line of writing. It is dark green.
  cmp_elowen: "In the last spring of the forgetting she was read aloud by one who could not be read, in a hall of loud people, and was not afraid."
  cmp_elowen: I did not write that. We do not choose what the arm says, and it cannot lie. ... "Was not afraid." How strange. I thought I was terrified.
  choice
    "It's a good line. And it's a long way up."
      cmp_elowen: Yes. There is a lot of room below it. I mean to fill it.
    "'A hall of loud people.' That's us."
      cmp_elowen: It is. Now everyone who reads my arm will know what company I kept. I do not mind.
    "It'll take the fading a long time to get up there."
      cmp_elowen: Yes. And if it does, I still have his string.
  cmp_elowen: I want to learn something new, and I would like you to watch. My people have a song that calls back someone who has only just died. It works only if the singer remembers them well. I was never brave enough to try it.
  learn elowen remember
  give seed_haste
  give seed_luck
  xp 1000
  rep wardens 3
  quest cmp_arm 100
  cmp_elowen: Lace up my sleeve, would you? My hands are shaking. Please do not mention it.
