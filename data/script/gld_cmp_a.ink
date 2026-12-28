# Companion quests, first half: Corwin (The Struck Name), Saffi (Marginal Notes), Elowen (The Longest Arm).
# Each companion has a "camp" self in every Lodge hall; gld_hall says which hall this is.

# ================================================================ CORWIN: The Struck Name

[quest cmp_struck]
name = The Struck Name
kind = companion
region = Caldermark
level = 14
stage 10 = Corwin believes someone came south out of Harrow's Ford the night it was erased. The Highcalder Lodge keeps a day-book of everyone through its door. Speak to Corwin in the Highcalder hall.
stage 20 = Twelve people "from the north" were homed by the Lodge in 1190. One, Wenna, cooks for the Gravenhold hall. Speak to Corwin there.
stage 40 = Dame Isolde carried twelve people over the bridge at Harrow's Ford, and cut something into its rail. The ford lies in the north march, west of Greywatch. Cross the bridge with Corwin in the company, and rub the rail.
stage 50 = Her name is still there, under the line. Speak to Corwin in any Lodge hall.

[npc cmp_corwin]
name = Corwin
sprite = char.corwin
face = face.corwin
script:
  if q.cmp_struck == 0 and has_writ
    * Corwin is standing at the wall of hooks with a cup in his hand. He is not drinking from it, which in Corwin is a sign of weather.
    cmp_corwin: Every hall has one of these. A name on a hook, and they turn it to the wall when you don't come home. Tidy. Nobody has to make a speech.
    cmp_corwin: I made a speech. Nine years back. Calder Keep chapel, an empty coffin, her shield on the lid. I said Isolde Kerr was the best of us. Turns out I said it to her face. She was standing at the back.
    cmp_corwin: She's alive, lamplighter. Alive, in their colours, with her own crest scored through. And Isolde never did a thing in her life without a reason; she'd no patience for it.
    cmp_corwin: She had the rearguard at Harrow's Ford. I took the column south, as ordered. The rearguard never came in, and nobody asked after it, because by morning no man but me remembered there'd been a ford to guard.
    cmp_corwin: But I've been thinking. If anything walked out of that village, it walked south, and the first open door south is the Lodge at Highcalder. Bram writes down every soul that crosses his step. I want to read the book for 1190. I find I'd rather not read it by myself.
    choice
      "Then we'll read it together."
        cmp_corwin: Hm. You say that as if it were a small thing. I've known men swear fealty with less in it.
      "You, asking for help? Shall I fetch a physician?"
        cmp_corwin: Fetch a bottle; it's cheaper and it doesn't talk. ... No. Don't. That's rather the point.
      "You should have looked nine years ago."
        cmp_corwin: I should. I was busy. I had a great deal of forgetting to do, and I was doing it by hand.
    quest cmp_struck 10
  elif q.cmp_struck == 10
    if gld_hall == 2
      run cmp_struck_daybook
    else
      cmp_corwin: The Highcalder hall. Bram's day-books go back to the founding; he reads them the way other men read scripture. I'll be by his wall. Trying not to count the hooks.
  elif q.cmp_struck == 20
    if gld_hall == 4
      run cmp_struck_wenna
    else
      cmp_corwin: Gravenhold. A cook called Wenna, who salts everything twice. I've rehearsed what I'll say to her. It comes out differently each time and it's never any good.
  elif q.cmp_struck == 40
    cmp_corwin: The ford's north, in the march, west of the grey keep. I know the road. I could walk it blind. I've walked it most nights for nine years, one way or another. Put me in the line when we go, lamplighter. That bridge is mine to cross.
  elif q.cmp_struck == 50
    run cmp_struck_end
  elif gld_hall == 1
    if isolde_spared
      cmp_corwin: I've been watching that door. She'd never come to a place like this. Too many people who know how to mind their own business. She'd not know what to do with them. ... I watch it anyway.
    else
      cmp_corwin: Brindleford. I can see the Speckled Hen from this window. Nine years I sat in it. Hobb still has my slate chalked up behind the bar. I asked him to wipe it. He said he's keeping it for the tourists.
  elif gld_hall == 2
    if aldric_dead
      cmp_corwin: He was a gentle king and I handed him my spurs and he said "I shall keep them warm for you, Hale." A thumb of candle. I should have come back sooner. That's all. That's the whole of it.
    else
      cmp_corwin: Bram and I were at the Keep the same years. He left to do good by the day. I stayed to do it by the regulation. Look which of us has the wall of names and which the hangover.
  elif gld_hall == 4
    cmp_corwin: Dvarrin ale. You could tar a roof with it. I've had two. I've had worse. I've had worse this week.
  elif gld_hall == 6
    cmp_corwin: I don't hold with boats. A horse you can reason with. A boat just has opinions and a man shouting them.
  elif gld_hall == 8
    cmp_corwin: Cold enough to crack a vow. I mended fences for nine years so I'd never have to stand a post like this again. And here I am, and do you know, lamplighter, the damnable thing? It's the first time my knees have felt useful.
  elif cmp_struck_name_done
    cmp_corwin: "Don't brood." Hm. I'm not. I'm oiling a strap. A man can oil a strap without it meaning anything.
  elif !has_writ
    cmp_corwin: A hall full of people who fight for coin and admit it. Honest trade. More than I can say for some I've done under a banner. Go on, lamplighter. I'm only keeping this bench from blowing away.
  else
    cmp_corwin: Sitting this one out. Don't thank me; thank the chair. It's doing the work.

[script cmp_struck_daybook]
script:
  * Bram Oakhand brings the day-book for 1190 down from the top shelf, in the crook of the wooden arm, and opens it flat on the desk as if it might bruise.
  gld_bram: Autumn. Here. "Ninth of Leaf-fall. Twelve persons from the north, in a carter's wagon. Seven children, three women, two old men. Wet through. None can say where from. A girl says: a lady in iron carried me."
  gld_bram: I remember them, now I read it. Strange. I'd not have, unasked. They came with a purse, and a note. I pasted the note in.
  * The note is a torn flyleaf. Seven words, in a hand like a row of fence-posts: "Twelve from the north. Find them hearths."
  cmp_corwin: ... She made her letters like a palisade. I had four years of her duty-rosters; I could pick that hand out of a snowstorm. There's no name on it.
  gld_bram: There was. See the bottom edge? Not torn. Cut. With something very sharp and very straight.
  cmp_corwin: Twelve. I marched four hundred men away from that ford in good order, by the book. And she went back in with a rearguard of six and came out with twelve.
  choice
    "Four hundred came home because of you."
      cmp_corwin: Four hundred came home because I can read an order. It's not the same as being right. I've had nine years to study the difference.
    "She always did have to outdo you."
      cmp_corwin: Ha. ... She did. Every drill. Every muster. I never minded; I was the one who could make the men laugh. Somebody has to be.
    "Where are the twelve now?"
      cmp_corwin: Yes. That. Bram?
  gld_bram: We homed them; that's what the purse was for. Farms, mostly, down the Vale. One went north to the Gravenhold hall as cook: a woman called Wenna. Hulda wrote to complain that she salts everything twice. She'll be there yet. The Dvarrin never let a good complaint go.
  quest cmp_struck 20

[npc cmp_wenna]
name = Wenna
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  if cmp_struck_name_done
    cmp_wenna: Isolde. Isolde Kerr. I say it over the stockpot. I can't keep her face yet, but I've the name, and a name's a handle; you can carry a good deal by it. Soup?
  elif q.cmp_struck >= 50
    cmp_wenna: You went. I can see it on him. He's sitting like a man who's put down a sack. Did you count the planks? ... Twenty-two. I knew it. I KNEW I had that right.
  else
    cmp_wenna: Twenty-two planks. If you go, count them for me. It's the one thing I own from before, and I'd like to know it's true.

[script cmp_struck_wenna]
script:
  cmp_corwin: The kitchen's through there. I can smell the salt. ... Give me a moment, lamplighter. I've walked up to shield-walls with a lighter step.
  choice
    "Take the moment. I'm next to you."
      cmp_corwin: So you are. Right. Forward.
    "It's a cook, Corwin. The worst she can do is the soup."
      cmp_corwin: You've not had Dvarrin soup. Right. Forward.
    "Nine years is moment enough. Knock."
      cmp_corwin: Insubordinate. Right. Forward.
  * He knocks at the kitchen hatch. An old woman comes out wiping her hands on her apron: human, small, floury to the elbow, with a look that has out-stared quartermasters.
  cmp_wenna: If it's about the salt, the Dvarrin like it. ... Oh. A knight. We don't get knights up here. We get claimants.
  cmp_corwin: Mistress. In the autumn of 1190 you came to Highcalder in a carter's wagon. I'd like to ask where from.
  cmp_wenna: Wouldn't we all. I don't know, ser. None of us did. I'd a wet shawl and a wall in my head. White. Like a room whitewashed with you still stood in it. Before the wall: nothing. After it: a bridge, in the dark, and somebody carrying me. I was fifty-one. I'd not been carried since I was in arms.
  cmp_wenna: A woman, in iron. I'd my face on her shoulder-plate, and it was cold, and she kept saying: "Count the planks, mistress. Count them with me." Twenty-two. I've lost my own mother's name, but I've twenty-two planks, and nobody's having them off me.
  cmp_wenna: She went back over. And again. Twelve times, it must have been. And the last time, there was a man waiting on our bank when she came. Grey coat. A scholar's sort of man. Quiet. He talked to her a good while. I couldn't hear. Then she drew her sword, and I thought, well, that's that. And she held it out to him. Hilt first.
  cmp_wenna: He didn't take it. He nodded at us, the twelve of us sat on the bank like wet washing, and said something. And she looked at us. Just the once. Then she went to the bridge rail with that sword and cut something in the stone. One stroke. I felt it in my teeth.
  cmp_wenna: And after that I couldn't have told you her face. I can't now. I'd know it anywhere; I can't see it. Isn't that queer? A body carries you out of the end of the world and you can't keep her face.
  * Corwin has gone very still. When he speaks it is not to her.
  cmp_corwin: "Ask me when you have something to lose that they can reach." Twelve. She had twelve. She bought them with her word, and then she cut her own name out of the world, so that nobody could ever follow it back to a farm in the Vale and say: serve, Dame Isolde, or we call on Wenna.
  cmp_corwin: Mistress. I had the command at Greywatch that night. The order to fall back was mine to give, and I gave it. I'm the one who left.
  * The old woman looks at him for a long time. Somewhere behind her a pot is boiling over, and she lets it.
  cmp_wenna: Are you. Well. I've wondered what I'd say to that man, if he ever came. I'd a few things by me. ... You look as if you've said most of them already, and harder.
  cmp_wenna: Sit down, you great rusted article. I was a soldier's daughter; I think I was. Somebody had to walk the four hundred home. Somebody had to go back for the twelve. I'd not like to choose which of the two I'd do without. Have some soup. It's salted.
  cmp_wenna: And take this. It came off her arm when she set me down; the strap of her shield, snapped clean. Nine years I've kept it in the flour-bin and not known whose it was. I know now. Even if I can't say the name.
  give cmp_harrowby_strap
  cmp_wenna: The bridge is still there. North march, west of the grey keep, where the road goes down to the river and stops making sense. Nobody goes. Nobody can think why they would.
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
    * The bridge. Twenty-two planks; you count them from the bank. Beyond it there is only white. This is Corwin's to cross. Come back with him walking beside you.
    warp cmp_harrowby_bridge A
    end
  * North of the river there is nothing. Not ruin: ruin has stones. The road runs onto the bridge and off the far end of it into a white like the inside of an eggshell.
  corwin: Harrow's Ford. There was a mill. A bell with nine changes. A woman who sold eggs to the garrison at a price that was an act of war. ... Twenty-two planks. She was right.
  * At the far end of the bridge, three figures in blank masks stand up from a fire that gives no heat. They have been here long enough to wear a path in the stone.
  "Picket": Nobody comes to this bridge. That is the arrangement. Nine years we have kept watch over nothing, in case it should be remembered. And here is the knight who left.
  "Picket": She said you would never come. She was very sure. She said you would rather drink.
  corwin: She's usually right. It's her worst quality. Stand off her bridge.
  battle redactor_censor redactor_acolyte redactor_acolyte
  if won
    set cmp_bridge_won
    * The masks lie on the planks, and there is nobody under them now. Corwin does not look at the white. He is looking at the downstream rail, where the stone is cut with names.
    corwin: Garrison custom. First night you stood the ford watch, you cut your name in the rail. There's two hundred years of Greywatch on that parapet. Mine's there. Hers was next to it. Same night; we shared the chisel. Lamplighter. You've the knack of reading what's been taken off. Would you.

[script cmp_bridge_rub]
script:
  if !cmp_bridge_won
    * The bridge rail is cut with names. Something at the far end is watching you read them.
    end
  if cmp_bridge_rubbed
    * CORWIN HALE, 1171. And beside it, under a single straight cut: ISOLDE KERR, 1171. You can read it if you tilt the page.
    end
  set cmp_bridge_rubbed
  * Your charcoal brings them up in rows: Aldous Marsh, 1050. Three brothers called Tunn. CORWIN HALE, 1171, with a flourish under it that he must have regretted by 1172.
  * Beside his, the stone is smooth: and across the smooth place runs one cut, dead straight, deep as a finger-joint. You lay the paper over it and rub.
  * Under the line, the letters come up grey, like something seen through ice. ISOLDE KERR. 1171.
  * And below, small, scratched afterwards with the point of a sword by someone in a hurry: "C. YOU TOOK THEM HOME. I TOOK THESE. BOTH WERE THE JOB. DON'T BROOD. I."
  if party corwin
    * Corwin reads it. He reads it again. He puts one gauntlet flat on the rail, the way you would steady a horse.
    corwin: "Don't brood." ... Nine years. She left me an order on this rail and I never came to read it.
    corwin: I thought she'd died doing what I ought to have done. That's easy to carry, in its way; you can drink to a dead hero. This is worse. She did the arithmetic. My four hundred and her twelve, one ledger, one job. And then she paid the bill alone, with the only coin she had that they wanted.
    choice
      "She didn't leave you out, Corwin. She left you a message."
        corwin: On the one bridge in the kingdom she knew I'd be too ashamed to cross. That's Isolde. She'd make a man earn a good-morning.
      "It's struck, not erased. You can still read it."
        corwin: So you can. ... So you can. A line through a thing isn't the thing gone. It's somebody thinking better of it. Or worse. But thinking.
      "She gave you an order. You're nine years in breach. Enough."
        corwin: ... Aye. Enough. Hale reporting, Dame Isolde. Late. Sober. Not brooding.
    * He takes the rubbing from you, folds it in four, and puts it inside his breastplate, on the left.
  else
    * Corwin should see this. You fold the rubbing carefully and put it away for him.
  quest cmp_struck 50

[script cmp_struck_end]
script:
  cmp_corwin: I've had it out a dozen times. The paper's going soft at the folds. I'll have to stop, or there'll be nothing left to show her.
  cmp_corwin: I had a saying, once. A knight is a man who keeps a promise after it stops being convenient. I was one, for a while. She's kept hers to the grey man nine years past convenient and well past sense. I can't ask her to break it. I'd think the less of her, and she'd know.
  cmp_corwin: But I can tell her this. That there's a rail in the north with ISOLDE KERR cut in it, the same night as mine, and the line she put through it hasn't taken. That I've read it. That you have. And you can't be made to forget; so it's in the world now for good, whatever she intended.
  cmp_corwin: We'll meet her again with steel out. We will; she's the one he'd send. When we do, put me in front. Not to win. I never could beat her. To say it.
  choice
    "You'll be in front. My word on it."
      cmp_corwin: Your word. Hm. That's good coin. I've seen what you do with it.
    "And if she takes your head off mid-sentence?"
      cmp_corwin: Then it'll be a short speech, and my best. She always said I ran long.
    "Say it well. You'll get one try."
      cmp_corwin: One's what a knight gets. I've wasted a few. Not this.
  cmp_corwin: Here. Watch my feet. This is her guard: weight low, shield high, and you decide, quite calmly, that you live here now. She drilled it into every squire at Greywatch with the flat of a blade. I've not stood it since the night I left. It turns out the legs remember.
  learn corwin iron_vow
  give seed_guard
  give seed_life
  xp 900
  rep crown 2
  set cmp_struck_name_done
  quest cmp_struck 100
  cmp_corwin: Don't thank me. Thank the armour; it did the standing. ... And, lamplighter. For coming to read it with me.

# ================================================================ SAFFI: Marginal Notes

[quest cmp_notes]
name = Marginal Notes
kind = companion
region = Qasreth
level = 16
stage 10 = A schoolbook on the Lodge's swap-shelf has Saffi's mother's pencil in the margins. Her annotated books were sold off in lots. The sale-mark leads to a book-fence in the Marginals' den under the Night Bazaar in Zahirat (the shabby door).
stage 20 = The fence says the last book of the lot went to a pawnbroker in the Net-loft at Port Sable (the Marginals' shabby door there).
stage 30 = You have "A Child's First Glyphs". The pencil in it is fading. Bring it to Saffi in any Lodge hall.

[npc cmp_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  if q.cmp_notes == 0
    * Saffi is at the hall's swap-shelf, where wayfarers leave the books they have finished. She has one open and is holding it the way you hold a cup that is too full.
    cmp_saffi: Three things. One: this is "Elements of Glyphic Grammar", fourth edition, which is a bad book. Two: somebody has written in the margins, in pencil. "No." "Wrong; see page 40." "The author has never met a verb."
    cmp_saffi: Three. I know that hand. The tail on the q. The way she underlines twice when once would do. It's my mother's.
    cmp_saffi: She wrote in everything. Four hundred books. She argued with all of them and won. When she died... a fever, an ordinary one, nobody's fault, I checked... the palace cleared her rooms and sold "the defaced volumes" by the lot. My aunt kept the ones written in HER books. The rest went wherever second-hand books go, which is everywhere.
    cmp_saffi: I am not going to cry in a room full of mercenaries. So we are going to discuss logistics. There's a sale-mark inside the cover: Lot Nine, the Night Bazaar. Lots are sold to dealers. Dealers under the Night Bazaar are fences. There is a door there I was never allowed to go near.
    give cmp_book_one
    choice
      "Then we'll go near it."
        cmp_saffi: Just like that? ... Yes. All right. Just like that. Thank you. I had a whole argument prepared and you have wasted it.
      "Four hundred books of 'No'. I think I'd have liked her."
        cmp_saffi: She'd have corrected your posture and then liked you very much. It was the same thing, with her. It took me years to work that out. I may not have finished.
      "It's one lot. We find it, we're done."
        cmp_saffi: It's one lot. Yes. Good. Small. Finite. I can do finite.
    quest cmp_notes 10
  elif q.cmp_notes == 10
    cmp_saffi: The Night Bazaar, in Zahirat. The shabby door. Look for a dealer in books who doesn't ask where they came from, and ask him where they came from.
  elif q.cmp_notes == 20
    cmp_saffi: Port Sable. A pawnbroker. My mother's hand is in a pawnshop between a concertina and somebody's teeth. No, I'm fine. I'm making a list. It's a short list. It says "hurry".
  elif q.cmp_notes == 30
    run cmp_notes_end
  elif gld_hall == 2
    if hesper_erased
      cmp_saffi: I keep starting sentences with "the Archmagister says". And then there's nobody on the end of the sentence. I had a teacher. I know I did; I have her corrections on every essay. I'm going to keep the essays.
    else
      cmp_saffi: I can see the Athenaeum from here. I'm meant to be on porter duty. I've been on porter duty for what the roster believes is eleven weeks. It's the best attendance record I've ever had.
  elif gld_hall == 5
    if saffi_revealed
      cmp_saffi: The steward keeps bowing. Three times, obviously. I've asked him to stop and he bowed to acknowledge the request.
    else
      cmp_saffi: Don't say my family name in here. Don't say anything in here. In Zahirat even the cushions report to somebody.
  elif gld_hall == 3
    cmp_saffi: The board is a tree. The notices are pinned with thorns. It is beautiful and impractical and nobody will let me fix it.
  elif gld_hall == 7
    cmp_saffi: The floor is only "mostly" floor. Mostly. I asked for a percentage. The steward said "Mudge finds out when you do".
  elif gld_hall == 8
    cmp_saffi: One: it's cold. Two: fire is my best subject. Three: the steward has asked me to stop "helping" with the hearth. I am not showing off. This is simply what competence looks like, and it happens to look like no eyebrows.
  elif q.cmp_notes >= 100
    cmp_saffi: I've started writing in my own margins. In pencil. Mostly "No". It's very freeing. I see why she did it.
  else
    cmp_saffi: I'm reading. This is me reading. If you need something set on fire, cough twice.

[npc cmp_bookseller]
name = Yusuf the Unbound
sprite = char.merchant
face = face.folk.merchant.1
script:
  if q.cmp_notes == 10
    cmp_bookseller: Books? I have books the way a river has fish; I do not ask them their histories. Lot Nine, the palace sale. Hm. Yes. I had Lot Nine. Schoolbooks and histories, all scribbled in. "Defaced". I sold most on, to sailors, for ballast.
    cmp_bookseller: I kept one. I should not say this to a customer. I kept it because of the scribbling. "The Calligarchs: A Flattering History." The printed part is flattery. The pencil is the history. Three hundred, and it hurts me to name a price at all.
    choice
      "Three hundred. Here." if gold >= 300
        gold -300
        cmp_bookseller: You did not haggle. Then you know what it is. Take it gently; she presses hard on the down-strokes and the paper is tired.
        run cmp_notes_two
      "Let Saffi look over your catalogue while I think." if party saffi
        saffi: One: "incunabula" is already plural. Two: you have filed Marwan the Elder under Marwan the Younger, who was his own grandson. Three: this price list is in two different calendars. Four...
        cmp_bookseller: Stop. Stop! Mercy. Who is this child? ... The q. She makes the q with the same tail. Oh. Oh, I am a fool and a thief and a fool. Take it. It was never mine. I was only keeping it out of the rain.
        run cmp_notes_two
      "Not today."
        cmp_bookseller: It will keep. I read a page of the pencil every evening. She is very rude about Nasrin the Second. I have come to depend on it.
  elif q.cmp_notes >= 20
    cmp_bookseller: I miss the pencil. My evenings are all print now. Tell the young scholar: if she ever writes in a book and tires of it, I am a buyer.
  else
    cmp_bookseller: Books that have lost their libraries. I ask no questions and I answer few. Browse; do not lick your thumb.

[script cmp_notes_two]
script:
  give cmp_book_two
  * You open it at random. The printed page says the third Calligarch "ruled with wisdom unmatched". The pencil beside it says: "Unmatched by whom? He lost two wars and a river. No."
  * Further in, by a portrait of a stern girl of twelve labelled THE PRINCESS NASRIN: "N. will be Calligarch, and good at it, and will hate every day. Whoever reads this: be kind to her. She won't let you. Do it anyway."
  * And on the flyleaf, dated, in the same hand: "S. asked today why the sky is not written on. Told her it is; we cannot read it yet. She said, 'Then I'll learn.' Light help us all."
  if party saffi
    saffi: (quiet) I don't remember asking that. I remember the answer. I've been telling people the sky is written on for eleven years and I thought I'd made it up.
  cmp_bookseller: There was one more I could not sell even for ballast: a child's primer, scribbled worst of all. A pawnbroker from Port Sable took it against a debt. She keeps shop in a net-loft, among people of my own profession. Ines. Three brass balls and no sentiment.
  quest cmp_notes 20

[npc cmp_pawnbroker]
name = Three-Ball Ines
sprite = char.merchant
face = face.folk.merchant.5
script:
  if q.cmp_houses == 20
    run cmp_houses_bell
  elif q.cmp_notes == 20
    cmp_pawnbroker: The primer? With the scribble? You can HAVE the primer. I'll not charge. I took it against four shillings and I'd pay four more to see the back of it.
    cmp_pawnbroker: It's going. The pencil. When it came in, every margin was full. Now the back pages are bare, and it's creeping forward, a page a month. I don't hold with a pledge that redeems itself. Take it away.
    give cmp_book_three
    * "A Child's First Glyphs." Big letters, bright woodcuts. The front half is thick with pencil. From the middle on, the margins are clean and white, and at the border between, the last notes are pale as breath on glass.
    if party saffi
      saffi: That's my primer. That's the one I learned from. I chewed that corner. ... It's fading. It's being forgotten, like a village. Like a person. They're taking my mother out of the margins a page at a time, and I never even read them all, I was NINE...
      saffi: No. Logistics. We get it somewhere with a table and a good lamp, and I read every word that's left, out loud, to someone who can't be made to forget. That's you. Come on.
    quest cmp_notes 30
  elif q.cmp_houses >= 30
    cmp_pawnbroker: That frog paid in full. I've weighed it since; he overpaid. I'd tell him, but he'd only be insulted.
  else
    cmp_pawnbroker: Pledges taken, pledges redeemed, no stories. Everyone's got a story. I've a drawer of them. They're worth less than the watches.

[script cmp_notes_end]
script:
  * Saffi has cleared a table, borrowed the hall's best lamp, and laid the primer on it square. She has her sleeves rolled, like a surgeon.
  cmp_saffi: Sit there. Listen. Don't help. I'm going to read you every note that's left, and you are going to have heard them, and then they will have been heard, permanently, by the one person the Fading can't reach. That is the whole plan. It's a good plan.
  cmp_saffi: Page three. "Kindle. S. drew this on the nursery wall. Wall no longer with us." Page seven. "Mend: she will not learn this one. She thinks it is for people who make mistakes." ... I did think that. I still can't do it.
  cmp_saffi: Page twelve. It's Glint. The first light. She's written: "S., you will read this at seventeen and think you have outgrown it. You have not. Nobody outgrows page twelve."
  cmp_saffi: I'm seventeen. I learned Glint this year. Off a wall. In the dark. ... She couldn't have known. She just knew me.
  * She turns the page. The pencil here is so faint that she has to tilt the book to the lamp.
  cmp_saffi: Last one. Page fourteen, at the foot. "S., when you are grown I should like you to know that I"
  cmp_saffi: That's all. "That I." It stops. ... It didn't stop. It can't have. She never left a sentence open in her life; she'd have corrected herself from the grave. It had an ending, and I read it when I was nine and didn't understand it, and now it's gone white and I can't remember how it went.
  choice
    "You've read four hundred of her margins. You know how her sentences end."
      cmp_saffi: With a correction, usually. And a page reference. ... And then, sometimes, at the very bottom, small, with something she meant.
    "Then answer it. There's room underneath."
      cmp_saffi: Write in it? In HER book? ... She'd say that's what margins are for. She'd say a book nobody argues with is furniture.
    "It's gone, Saffi. Write the next line yourself."
      cmp_saffi: That's a horrible thing to say. It's also the assignment, isn't it. All right.
  * She takes a pencil from behind her ear. She writes underneath, small and fast, pressing hard on the down-strokes.
  cmp_saffi: "Mother. One: you were wrong about page forty. Two: you were right about everything else, which is insufferable. Three: I should like you to know that I"
  * The pencil stops. Saffi looks at what she has written. Then she laughs: one short breath of it, the way you laugh at a proof that comes out.
  cmp_saffi: Oh. Oh, that's how it ends. It ends THERE. You can't finish that sentence in pencil. She didn't lose her place. She left it open so I'd have to.
  cmp_saffi: (quiet) At home nobody ever told me no. She did. Four hundred books of it. I thought it meant I was a disappointment. It's just how she talked to things she loved.
  take cmp_book_three
  give cmp_mothers_primer
  * On the facing page, by the glyph for Hasten, there is one more note she had missed: "S. will like this one. Light help the rest of you."
  learn saffi hasten
  give seed_wit
  give seed_ink
  xp 1100
  quest cmp_notes 100
  cmp_saffi: Keep the other two for me. No: I'll keep them. I'm going to finish arguing with the Flattering History. She missed several things in chapter nine. I am not showing off. This is simply what being her daughter looks like.

# ================================================================ ELOWEN: The Longest Arm

[quest cmp_arm]
name = The Longest Arm
kind = companion
region = Thornwald
level = 15
stage 10 = Elowen's script is fading toward four lines about a human trapper, Alder Fenn, dead a hundred and fifty years. She wants to stand at his marker once more before she forgets why. It is on the third level of Harrow Holt, on the Thornwald's southern eaves. Take Elowen there and rub the stone.
stage 20 = Fenn left her a tin of string, and a note she had never seen. Speak to Elowen in any Lodge hall.

[npc cmp_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  if q.cmp_arm == 0
    * Elowen has taken the bench in the corner farthest from the fire, with her back to the room. She is unlacing her left sleeve. When she sees you she does not stop, which among her people is a very great deal to not do.
    cmp_elowen: Sit. I am going to ask you something improper, and I would rather do it quickly.
    cmp_elowen: We have a saying. The longest arm is the one another has read. A life no one has read is a short life, whatever its count of years. I should like you to read mine. Aloud. Now, while there is something to read.
    * She turns her forearm to the lamp. From the wrist to a hand's breadth above it, the skin is bare as a peeled wand. Above that the script begins: fine as fern, green-brown, climbing toward the elbow and on.
    cmp_elowen: The bare part was my childhood. I can tell you what was written there; I cannot feel that it happened to me. Begin at the edge. Read what is going next.
    * You have no Sylvar. It does not seem to matter. With her arm under your eyes the lines say themselves, the way a path says where it goes.
    * "In the year of the red acorns she kept the south eaves, and met there a man who set snares badly. She told him so. He laughed. She had not known that one could be laughed at and not diminished. She kept the south eaves for thirty years."
    cmp_elowen: Alder Fenn. A trapper. Human. He lived fifty-one winters and I had thirty of them. It is four lines on my arm. My people would say four lines is generous, for a human. I wrote it small because I did not think I should ever need to look.
    cmp_elowen: It will be gone by midsummer. I cut his marker myself, in Harrow Holt, where his cabin stood. I should like to stand in front of it once more while I still know why I have come. Will you walk there with me?
    choice
      "Of course. And I'll remember him after."
        cmp_elowen: You never met him. ... No. I see. That is not what you are offering. Thank you. That is more improper than what I asked, and kinder.
      "A human who set snares badly. Your type hasn't changed."
        cmp_elowen: I do not have a "type". I have had, in two hundred and ten years, one lapse of judgement and one lamplighter. Do not group yourselves.
      "Then we go before midsummer."
        cmp_elowen: Yes. You say it like a human. As if a season were a deadline. I find, lately, that it is.
    quest cmp_arm 10
  elif q.cmp_arm == 10
    cmp_elowen: Harrow Holt lies where the Thornwald thins toward the fen. There is a blaze on an oak at the edge: an arrow, and his letters. He cut it so that I should not have to track him. He said it was unsporting, how easily I did. The marker is on the third level. Take me in the company, please.
  elif q.cmp_arm == 20
    run cmp_arm_end
  elif gld_hall == 3
    if jars_kept
      cmp_elowen: My mother passed under this window this morning. She was smiling. I am told I must respect it. I am respecting it from here, with my back to the glass.
    elif jars_smashed
      cmp_elowen: My mother shouted at me this morning for the first time in forty years. About my boots. I had forgotten how much I disliked it. I have seldom been so happy.
    else
      cmp_elowen: I hung my first token on that branch a hundred and sixty years ago. Tamsel says it is still there, under the bark. The tree has grown round it. I find that a more comfortable sort of memory than my own.
  elif gld_hall == 1
    cmp_elowen: Humans build their halls so low. One is always aware of the ceiling. I suppose if one lives so briefly it is a comfort to be able to touch the top of things.
  elif gld_hall == 5
    cmp_elowen: There is not a leaf in this city that was not put there by someone. I have been watering the violets on the steward's desk. He thinks it is a miracle. I have not corrected him.
  elif gld_hall == 6
    cmp_elowen: So much water, and none of it remembers anything. I sat on the quay this morning for an hour. It was restful, in the way that talking to a fool is restful.
  elif gld_hall == 8
    cmp_elowen: Nothing grows here. I have looked. I found one lichen on the north wall, the size of a thumbnail. I have told it that it is doing very well.
  elif q.cmp_arm >= 100
    cmp_elowen: I waxed his string last night. It did not need it. One does it anyway. That is apparently the entire secret; I had it explained to me by a tin.
  else
    cmp_elowen: I am resting. It is a thing my people do with great skill. Go; I shall be exactly here, exactly like this, when you return.

[script cmp_holt_scene]
script:
  if cmp_holt_won or q.cmp_arm != 10
    end
  set cmp_with 0
  if party elowen
    set cmp_with 1
  if !cmp_with
    * A clearing, a fallen chimney, and a low stone grown over with moss. Grey figures stand round it with bows unstrung. This is someone's grave, and it is not yours to come to first. Elowen should be walking with you.
    end
  * A clearing where a cabin stood: the chimney is still up, and a rowan has grown through the hearth. Before a low mossed stone, three grey figures keep a watch. Two are Sylvar. Their sleeves hang open, and their arms are as bare as winter boughs.
  elowen: That is Ysmeine. She took the south eaves after me. And Corrow, who could not whistle. They have forgotten everything but that this place was to be guarded. They do not know from what. They do not know for whom.
  elowen: Look well, {wren}. That is what I am becoming. It is very quiet, is it not? I had expected it to look like more of a struggle.
  * The grey wardens turn. They nock without haste. There is no anger in it; they are only keeping a promise whose wording they have lost.
  battle faded_warden faded_warden thorn_knight
  if won
    set cmp_holt_won
    * They do not fall so much as stop. Elowen kneels, and closes Ysmeine's open sleeve, and laces it to the wrist with great care.
    elowen: She is not ashamed. There is no one left in there to be. I am doing it for me. ... The stone, {wren}. I cut it deep. Moss should not have taken it in so few years. Read it to me, if you would. I find I do not wish to be the one who discovers it has gone.

[script cmp_fenn_grave]
script:
  if q.cmp_arm == 10 and !cmp_holt_won
    run cmp_holt_scene
  if q.cmp_arm != 10 or !cmp_holt_won
    * A low stone under moss, in a clearing where a cabin stood. The moss is thick and soft and seems to be holding its breath. It is not yours to disturb, yet.
    end
  * You lay paper on the moss and rub. Sylvar letters come up, cut by a sure hand: "ALDER FENN. FIFTY-ONE WINTERS. HE SET SNARES BADLY AND WAS LOVED WELL. E. A. CUT THIS."
  * And under them, lower, where the moss was deepest, something else: a human scrawl, done with a knife-point, by a man who cannot have had long.
  * "El. When you've forgot me, as you'll have to, there's string in the tin. It's good string. Use it. A. F."
  * Under the foot of the stone, in a hollow lined with slate, is a snuff-tin gone green. Inside, coiled, dry and sound: a bowstring.
  if party elowen
    elowen: ...
    elowen: He cut that after I cut mine. He must have crawled. He could barely lift a cup, that last month.
    elowen: "As you'll have to." He knew. A hundred and fifty years ago he knew that I should outlive him, and then outlive remembering him, because five hundred years is too long an arm for any one line to stay on it. And he was not angry. He left me string.
    elowen: I have been so afraid of never having been. He was not afraid of it at all. He simply made sure that when he was gone from me, I should still have something that worked.
    choice
      "That's what people do for each other. Leave string."
        elowen: Is it? Then your people are wiser than they look. They look, forgive me, like a spilled basket.
      "Fifty-one years old and he out-planned a Sylvar."
        elowen: He did. He would be unbearable about it. ... I should give a great deal to have him be unbearable about it.
      "Then use it. That was the order."
        elowen: Yes. It was not a request. He never did learn to ask me for things properly.
    * She unstrings her bow, there in the clearing, and strings it again with Alder Fenn's gut. She draws once, to the ear, and lets down.
    elowen: It is true. A hundred and fifty years, and it is true. Your people burn so quickly. I find I envy the warmth. I find, today, I am standing in some of it.
    give cmp_fenn_string
    quest cmp_arm 20
  else
    * You put the tin back exactly as it lay. Elowen should be the one to open it. Bring her here in the company.

[script cmp_arm_end]
script:
  * Elowen is in the corner again, sleeve unlaced, arm to the lamp. The bare skin has crept a finger's width higher since you first looked. The four lines are the next to go.
  cmp_elowen: Read them once more. Aloud, as before. Not to keep them; I know now that they cannot be kept. So that when they go, they go from having been said.
  * You read. "In the year of the red acorns she kept the south eaves, and met there a man who set snares badly." The hall has gone quiet round you, in the way halls do; a wayfarer by the board has taken his hat off without knowing why.
  * As you finish the fourth line it fades under your eyes, gently, like breath off a blade. Elowen does not flinch. She is looking at her shoulder.
  cmp_elowen: {wren}. There is something new. High up. I felt it write.
  * She turns to the lamp. On the cap of her shoulder, far above the tide of bare skin, a single line of script has come in, darker than the rest, the green of a leaf just opened.
  cmp_elowen: "In the last spring of the forgetting she was read aloud by one who could not be read, in a hall of loud people, and was not afraid."
  cmp_elowen: I did not write that. One does not choose; the arm writes what is so. We cannot lie on our skin. ... "Was not afraid." Then it must be true. How irritating. I had rather thought I was terrified.
  choice
    "It's a good line. It's a long way up."
      cmp_elowen: It is the longest arm I have ever had. There is a great deal of room between that line and the white. I intend to fill it.
    "'A hall of loud people.' It's got us exactly."
      cmp_elowen: It has. I shall be read by my descendants as someone who kept low company. I find I do not mind.
    "It'll take the fading a while to climb that far."
      cmp_elowen: Yes. And when it does, there is string in the tin. I understand the arrangement now.
  cmp_elowen: I will teach you something. No: I will teach myself something, and you will witness it. There is a leaf-song my people do not sing for the short-lived, because it seemed a waste. It calls back one who has only just gone. It needs someone who remembers them. I had thought that was its weakness.
  learn elowen remember
  give seed_haste
  give seed_luck
  xp 1000
  rep wardens 3
  quest cmp_arm 100
  cmp_elowen: You are not gone while someone remembers you. And after that, it seems, you are string. It is not what I was taught. It is better. Lace my sleeve, would you? My hands are not quite steady. Do not remark on it.
