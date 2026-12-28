# The Marginals: three dens, ten jobs, and the question of who signs with an asterisk.

# ================================================================ Highcalder: Loose Leaves

[npc gld_ibid]
name = Ibid Crane
sprite = char.scholar
face = face.folk.scholar.1
script:
  if !gld_met_ibid
    set gld_met_ibid
    gld_ibid: The shop is in front. This is the back. People who come to the back have generally been told about it by someone, q.v., or have opened the wrong door, in which case: good day.
    gld_ibid: Crane. They call me Ibid, because I say a thing once and thereafter refer you to it. Loose Leaves, Bookbinder. We rebind what has come apart. Books. Fortunes. Occasionally the truth.
  elif hesper_erased
    gld_ibid: The city is burning at the edges and I have forty-one people in my cellar who are not, officially, anywhere. As I said on a previous occasion (ibid.): the margin is where one goes when the text catches fire.
  elif gld_footnote_known
    gld_ibid: You have met the Footnote. No, do not tell me. I have run this den for sixteen years on the strict understanding that I do not know, and I find the not-knowing structural.
  elif gld_marginal
    gld_ibid: {wren}. Close the door; the draught turns pages, and some of these pages are confessions.
  else
    gld_ibid: Still here? Then either you want something bound or you want something unbound. The second is dearer.
  choice
    "Is there a job?"
      run gld_jobs_hcl
    "What have you to sell?" if gld_marginal
      gld_ibid: Odds and ends that fell off the main text. Prices as marked. Provenance: see above, which is to say, do not ask.
      shop gld_shop_fence_hcl
    "Who are the Marginals?"
      gld_ibid: Every page has two parts. The text is the middle: kings, laws, prices, who owns what. The margin is the white round the edge, where nobody important writes. We live there. We write small.
      gld_ibid: Three rules. One: we steal from the text, never from the margin; nobody robs a washerwoman under this roof. Two: thirds. A third to the hand that did it, a third to the den, a third to the margin, by which we mean the widows' box and its cousins. Three: Nix gets the first coin of every take, dropped in the first puddle.
      gld_ibid: And over all of us, the Footnote. Whom nobody has met. Orders come on a slip, signed with an asterisk. One does as the slip says. It has not once been wrong, which I find, professionally, unnerving.
    "Nothing."

[script gld_jobs_hcl]
script:
  if q.gld_t01 == 0
    gld_ibid: One does not join. One is cited. Here is your first citation, if you want it.
    gld_ibid: There is a collector called Gant working the Low Wards stalls for "the Chancellor's lamp-tax". There is no lamp-tax. There is only Gant, a cudgel, and a little black book of who has paid and who is due a visit.
    gld_ibid: I want the book. How you separate it from Gant is a matter of style. He drinks at the Tun and Gavel, by the wall. You will know him by the hat.
    quest gld_t01 10
  elif q.gld_t01 == 10
    * The Tun and Gavel. Gant is at the corner table, a thick man in a bad hat, with the book open in front of him and a friend the size of a cupboard at his elbow. He is ticking names.
    choice
      "Buy him drinks till the book slides off the table. (30 gold)" if gold >= 30
        gold -30
        * It takes four rounds and a song about a goose. By the last verse Gant is asleep in his hat and the book is in your coat. The cupboard-sized friend is crying about his mother.
        set gld_gant_quiet
        quest gld_t01 20
      "Brush past, and let your hand do what it likes."
        if rand < 55 or party nib
          * Your sleeve crosses the table. When it has finished crossing, the table has a ring of ale on it and no book.
          if party nib
            nib: Nib wishes it noted that Nib did that. The big one's hand was only there for cover. It was a GOOD hand, for cover.
          set gld_gant_quiet
          quest gld_t01 20
        else
          * Your hand closes on the book. Gant's hand closes on your wrist. He has quicker hands than his hat suggests.
          battle toll_bully toll_bully
          if won
            * The book is yours. So, briefly, is the attention of the entire Tun and Gavel. Somebody at the back applauds.
            quest gld_t01 20
      "Tell him the lamp-tax has been repealed. With your fist."
        battle toll_bully toll_bully
        if won
          * Gant sits down among the stools. You take the book out of his coat and, since you are there, straighten his hat.
          quest gld_t01 20
      "Not tonight."
  elif q.gld_t01 == 20
    gld_ibid: Let me see. ... Forty-three names. Cobblers, a pie-woman, two laundresses, a man who sells one kind of nail. And what each has paid. He kept good books, I will give him that; it is the only good thing he kept.
    if gld_gant_quiet
      gld_ibid: And nobody saw. He will wake and think he lost it. He will go on thinking that, right up until every one of these forty-three gets their money back in an envelope. From his own strongbox. Keel is seeing to the strongbox.
    else
      gld_ibid: Loudly done. He will know it was taken. Well: let him know. Every one of these forty-three will get their money back in an envelope, out of his own strongbox, and he can wonder who is next.
    gld_ibid: That is what we are for, {wren}. Not the taking. The putting back. You are cited.
    set gld_marginal
    rep marginals 5
    gold 60
    give knife_2
    give smoke_bomb 2
    xp 200
    quest gld_t01 100
    * A slip of paper has appeared on the table by the violets. Nobody put it there. It says only: "*Good. See below." Below, there is nothing. The asterisk has five points, slightly rounded, like petals.
  elif q.gld_t02 == 0
    gld_ibid: A slip came. "*The poet. Retrieve it. See note." The note is longer than the order, which is the Footnote all over.
    gld_ibid: A young man named Alaric Fenwick sold his life's work, an ode, to Hobday and Daughter, Printers, for a pint of mild. He has sobered up and wants it back. Hobday will not sell. It is in the drawer of her desk on Binders' Row, and she keeps two dogs that drip.
    quest gld_t02 10
  elif q.gld_t02 == 10
    * Binders' Row, after the lamps. Hobday and Daughter is dark. Through the keyhole: a desk, a drawer, and two black shapes asleep on the mat, each in its own small puddle.
    choice
      "In through the window. Deal with the dogs."
        battle inkhound inkhound
        if won
          * The drawer is not even locked. Inside, tied with ribbon: four hundred lines, in a hand that slopes uphill with enthusiasm.
          give gld_poem
          quest gld_t02 20
      "Knock. Ask Mistress Hobday for it, like a person."
        * A window goes up. Mistress Hobday, in a nightcap, looks at you for a long moment. "The ode? You WANT the ode? Wait there."
        * The manuscript comes down on a string. "Read it," she says, "before you do anything with it. That is all I ask." The window shuts.
        give gld_poem
        set gld_hobday_asked
        quest gld_t02 20
      "Come back later."
  elif q.gld_t02 == 20
    * You have read it. All of it. The moon is compared to a cheese, a coin, a mother, and a turnip. In line three hundred it is asked, directly, why it will not answer. You find you are on the moon's side.
    gld_ibid: You have the look. I had it too, at about line ninety. Hobday did not buy that poem to print it. She bought it so that nobody would. She knew his mother. It was the kindest pint ever stood.
    gld_ibid: The slip says: "*Either ending acceptable." So. Fenwick is waiting in the front shop, wringing his hat.
    choice
      "Give it back to him. It's his, turnip and all."
        take gld_poem
        gld_ibid: He will print it at his own expense, and they will laugh, and it will either cure him or make him. I have seen both. Nix loves a fool who signs his name.
        set gld_poem_returned
      "Tell him the Crown suppressed it. Too dangerous to print."
        take gld_poem
        gld_ibid: Oh, that is wicked. He will dine out on it for forty years. "My ode? Banned, sir. The moon has friends at court." I shall put the manuscript back in Hobday's drawer myself. The Footnote's note says this ending is funnier. As usual: correct.
      "Keep it. Somebody should own a copy who knows what it is."
        gld_ibid: A collector. Well. It is the only copy, so you now hold the complete works. I shall tell him it was lost in a fire. He will like that; fires are romantic.
    gold 80
    give seed_luck
    rep marginals 3
    xp 260
    quest gld_t02 100
  elif q.gld_t03 == 0
    gld_ibid: A slip. "*Crale's weights. Not his money. His weights."
    gld_ibid: Osbert Crale, corn-factor, Lanternmarket. His pound weighs fourteen ounces. Everyone suspects; nobody can prove it, for he keeps the false set under the counter and the true set for the inspector.
    gld_ibid: Keel has cast a set that looks like his false ones and weighs true. Go in tonight and exchange them. Tomorrow he will sell an honest pound to all comers at his dishonest price, and by noon his own tally will not add up, and he will not be able to say why without saying why. He has two night-men. Hired; do not be too hard on them.
    quest gld_t03 10
  elif q.gld_t03 == 10
    * Crale's warehouse: sacks to the rafters, a smell of dust and mice. Two men with a lantern and a bow between them are playing cards on a barrel, badly.
    battle road_bandit bandit_archer
    if won
      * Under the counter, in a felt-lined box: seven brass weights, each a little light. You lift them out and set Keel's in their places. They sit in the felt as if born there.
      * Beside the box is Crale's strongbox. It is the kind of lock that Osric used to open with a lamp-hook when he had lost the key to the oil-cupboard.
      choice
        "The job is the weights. Leave the box."
          * You leave it. It is surprisingly hard. Somewhere, you feel sure, someone has just made a small tick on a list.
        "Open it. He stole every coin in there." 
          gold 200
          set gld_took_crale
          * Two hundred, in a bag. It weighs more than the weights did.
      quest gld_t03 20
  elif q.gld_t03 == 20
    gld_ibid: It is done. By noon Crale was eleven sacks short on his own count and screaming at his clerk. By two the Market Reeve was weighing his weights. By four he was weighing the other set. A good day's reading.
    if gld_took_crale
      * The slip on the table says: "*I count too." Under it are two violets and a neat sum: 200, less a third, less a third. The remaining third has been underlined.
      gld_ibid: Ah. You opened the box. The order said: not his money. I will take the two thirds now, please. The Footnote does not punish. The Footnote merely always knows, which I assure you is worse.
      gold -133
      rep marginals 1
    else
      * The slip on the table says: "*You left the box. Noted." A violet is pressed under the word "Noted", carefully, like a seal.
      rep marginals 4
      give seed_luck
    gold 120
    give light_3
    xp 340
    quest gld_t03 100
  elif q.gld_t04 == 0
    gld_ibid: Now. A larger page. The slip reads: "*The Chancellery laundry. Thursday's cart. The parcel that is not linen."
    if pryce_exposed
      gld_ibid: Yes, the Chancellor is gone, exposed, fled, as you have cause to know. And yet his laundry cart still runs on Thursdays, with an escort. One asks: whose shirts? The Footnote asks first, as always.
    else
      gld_ibid: Chancellor Pryce sends his linen out by cart on Thursdays, like any great man. Lately the cart has an escort. One does not guard shirts.
    gld_ibid: It comes down Tanners' Hill at dusk. Stop it, find the parcel, bring what is in it. Not the shirts. The Footnote was quite specific about the shirts.
    quest gld_t04 10
  elif q.gld_t04 == 10
    * Tanners' Hill at dusk. The cart comes down with its wheels locked, a carter who will not look left or right, and beside it three walkers: one in a bad hat, two in hoods with something pale under them.
    battle redactor_acolyte redactor_acolyte toll_bully
    if won
      * The carter runs. Under the hampers of linen, a tailor's parcel, corded and sealed. Inside, nested like bowls: forty masks of white felt, without eyes. And the tailor's bill: "As before. To the account of the Royal Archive, V.E.V., opened 1188."
      quest gld_t04 20
  elif q.gld_t04 == 20
    gld_ibid: Forty. "As before." And an account opened eleven years ago in the name of an archivist who vanished from court. So the masks have a tailor, and the tailor has a ledger, and the ledger has a patron. That is a paragraph somebody in this city would pay a very great deal to read.
    * The slip is already on the table. "*Not for sale. Leave it where the Princess's maid buys her flowers. She will know what it is."
    choice
      "Do as the slip says."
        gld_ibid: The Lanternmarket corner, then. I shall have Passim drop it in the right basket. Do you know, I have never asked how the Footnote knows where a princess's maid buys flowers. One develops a feeling for which questions are load-bearing.
        rep marginals 4
        rep crown 3
        gold 150
      "Sell it. The Lodge, the Order, the Crown: let them bid."
        gld_ibid: I can get four hundred by morning. And I will, since you ask, and you will have your third. But mark me (ibid., rule one): that parcel was going to hurt the text and help the margin, free. Now it will help whoever pays. The Footnote will note it.
        rep marginals -2
        gold 133
        set gld_sold_masks
      "Burn the masks. Send the bill."
        gld_ibid: Forty fewer faces for them to wear. I like it. It is not what the slip says, but it rhymes with it. I shall see the bill reaches the right basket.
        rep marginals 3
        rep crown 2
        gold 150
    give knife_3
    xp 420
    quest gld_t04 100
    gld_ibid: That is all I have for a hand at your level. But Op Cit, who keeps our den under the Night Bazaar in Zahirat, has written asking for "a foreign face, not stupid". I have sent your description. I left out the second clause, to manage expectations.
  elif q.gld_t08 >= 100 and q.gld_t09 == 0
    gld_ibid: Close the door. Bolt it. ... A note was taken off a dead-drop at the Tanners' pump last night. Not one of ours. It reads: "The Footnote's true name, for a clean page. The binder's, at the new moon."
    gld_ibid: Someone is selling the Footnote. To the masks. "A clean page" is their coin; they pay in forgetting. And "the binder's" is HERE. So it is one of this den. There are three of us who have been here long enough to be worth suspecting: Wat, Passim, and (ibid.) myself.
    gld_ibid: I cannot investigate my own den; I am a third of the evidence. Talk to each of us. Then tell me whom you believe. And {wren}: I shall abide by it. Even if it is me.
    quest gld_t09 10
  elif q.gld_t09 == 10
    if gld_ask_wat and gld_ask_passim
      gld_ibid: You have spoken to Wat and to Passim. Now me. Ask.
      gld_ibid: Do I know the Footnote's name? No. Sixteen years. I have a drawer of slips and I have never once held one up to the light for a watermark. Not from virtue. From terror. A man who knows that name is a man worth taking apart.
      gld_ibid: Could I guess? ... I have had thoughts. I have chained them up. It is rather like keeping the Index, I imagine. Now. Whom do you believe?
      choice
        "Wat. Nine fingers, and a tenth he'd sell."
          gld_ibid: Wat. ... He taught me locks. Very well. I said I should abide.
          set gld_accused 1
        "Passim. Whichever one of them it is."
          gld_ibid: Passim carries every slip. If anyone has had the chance... Very well.
          set gld_accused 2
        "You, Ibid. Nobody else is clever enough."
          gld_ibid: ... I asked for that. I did say. Very well; I shall sit here with my hands on the table until the new moon and you may watch me.
          set gld_accused 3
        "None of you. You can't sell what none of you has."
          gld_ibid: None of... Hm. HM. Wat does not know. Passim does not know. I have arranged with some care not to know. Then the note offers a thing its writer does not possess. Which is either a fool, or bait.
          set gld_accused 0
      gld_ibid: The new moon is tonight, as it happens. As it always seems to be, when one is dreading it. Wait with me in the front shop. If a buyer comes, we shall at least learn who is buying.
      quest gld_t09 20
    else
      gld_ibid: Wat is by the pillar, counting. Passim is wherever Passim is; try the bed. Speak to both, then to me.
  elif q.gld_t09 == 20
    * The front shop, the dark of the moon. The bell over the door does not ring; the door simply is open, and three white faces without eyes are standing among the half-bound books.
    "Scraper": We have come for a name. We were told it would be here. We have brought payment: one clean page each, for the seller. All griefs out. You will not even remember being poor.
    battle redactor_scraper redactor_scraper redactor_expurgator noflee
    if won
      * They fall like dropped laundry. In the largest one's glove, the note: the same note Ibid showed you. And down from the rafters, turning, a slip. It lands face up on the cutting-table.
      * "*I wrote the note. I wished to see who would come to buy me. And I wished to see whom you would blame. See below."
      * Below, there is no writing. There is a pressed violet, and under it a second line, very small: "*Ibid. will now have a headache. Tell him it was necessary."
      quest gld_t09 30
  elif q.gld_t09 == 30
    gld_ibid: Bait. We were bait. I was bait! In my own shop! I have a headache. ... It was necessary, was it. It is always necessary. Sixteen years of "see below".
    if gld_accused == 1
      gld_ibid: And Wat sat in that corner all night with his nine fingers flat on the table because you named him. I have apologised. You might. He will say it does not matter. It matters.
      rep marginals -1
    elif gld_accused == 2
      gld_ibid: And Passim has been named a traitor, which I am told caused a family argument of some complexity. You might say a word there.
      rep marginals -1
    elif gld_accused == 3
      gld_ibid: And for the record, you accused ME. I have decided to be flattered. "Nobody else is clever enough." I shall have it embroidered.
    else
      gld_ibid: You were the only one in the room who read it right. "You can't sell what none of you has." The Footnote will have marked that. I certainly did.
      rep marginals 4
    gold 700
    give seed_luck
    give smoke_bomb 3
    xp 1500
    quest gld_t09 100
    gld_ibid: There is one more slip. It came while you were wiping your blade. It is addressed to you by name, which has never happened to anyone. I have not read it. Ask me when you are ready; I need to sit down first.
  elif q.gld_t09 >= 100 and q.gld_t10 == 0
    gld_ibid: The slip. Here. ... Well? I am not asking what it says. I am asking in a general spirit of inquiry what it says.
    * "*{wren}. You have earned the bottom of the page. Come and see me. You know where footnotes are kept: look down."
    gld_ibid: "Look down." At what? The floor? The cellar? There are forty-one refugees in my cellar and none of them is the master of a guild, I have asked.
    quest gld_t10 10
  elif q.gld_t10 == 10
    gld_ibid: "The bottom of the page." I have turned the slip upside down. I have looked under the table. I am a learned man and I am baffled, and I do not care for the combination.
  else
    gld_ibid: Nothing at present. See above (ibid.): the margin provides, but not on demand.
    if q.gld_t04 >= 100 and q.gld_t05 == 0
      gld_ibid: Op Cit in Zahirat is expecting you. The door is in the Night Bazaar. It is shabbier than ours, which he considers a point of pride.
    elif q.gld_t06 >= 100 and q.gld_t07 == 0
      gld_ibid: Short Sal at Port Sable has work, I hear. The Net-loft, by the quay. Do not remark on her height. Men have been keelhauled for less, and she does not even have a ship.

[quest gld_t01]
name = Below the Line
kind = guild
region = Caldermark
level = 8
stage 10 = A collector called Gant is shaking down the Low Wards for a tax that does not exist. Ibid wants his little black book. Ask Ibid for the job again to go to the Tun and Gavel.
stage 20 = You have Gant's book. Take it to Ibid Crane at Loose Leaves.

[quest gld_t02]
name = Ode to an Unresponsive Moon
kind = guild
region = Caldermark
level = 9
stage 10 = A poet sold his ode to a printer for a pint and wants it back. It is in a desk on Binders' Row. Ask Ibid for the job again to go there after dark.
stage 20 = You have the ode. You have, unfortunately, read it. Decide with Ibid what becomes of it.

[quest gld_t03]
name = Weights and Measures
kind = guild
region = Caldermark
level = 10
stage 10 = Swap the corn-factor Crale's false weights for a true set, so that he cheats himself for a day. The Footnote says: his weights, not his money. Ask Ibid for the job again to go to the warehouse.
stage 20 = The weights are swapped. Report to Ibid.

[quest gld_t04]
name = The Chancellor's Laundry
kind = guild
region = Caldermark
level = 11
stage 10 = The Chancellery laundry cart has an escort, and a parcel that is not linen. Ask Ibid for the job again to wait for it on Tanners' Hill.
stage 20 = Forty blank masks and a tailor's bill to the Royal Archive. Bring them to Ibid.

[quest gld_t09]
name = See Below
kind = guild
region = Caldermark
level = 24
stage 10 = Someone in the Highcalder den is offering to sell the Footnote's name to the Redactors. Speak to Nine-Fingers Wat and to Passim in the den, then tell Ibid whom you believe.
stage 20 = The buyer comes to the binder's at the new moon. Ask Ibid for the job again to keep watch in the front shop.
stage 30 = The note was bait, written by the Footnote. Speak to Ibid.

[quest gld_t10]
name = The Footnote
kind = guild
region = Caldermark
level = 26
stage 10 = "You have earned the bottom of the page. You know where footnotes are kept: look down." The Footnote is somewhere in the Highcalder den.

[npc gld_fingers]
name = Nine-Fingers Wat
sprite = char.thief
face = face.folk.thief.3
script:
  if q.gld_t09 == 10
    set gld_ask_wat
    gld_fingers: Sell the Footnote? Me? With what? I don't know the name. I'll tell you what I know. I know the slips come on paper that's been round a posy; you can smell it. I know whoever it is can't climb, because there's never been a slip left anywhere higher than a table.
    gld_fingers: And I know that when I lost this finger, in the Calder Keep kitchens, there was a jar of ointment on my bunk before I'd got home to bleed on it. Nobody knew but the cook and the cat. You don't sell somebody like that. You'd not know what to do with the money. You'd feel watched spending it.
  elif gld_accused == 1 and q.gld_t09 >= 30
    gld_fingers: Doesn't matter. ... It does a bit. I'd have suspected me too. I've a suspicious hand. It's the gap.
    choice
      "I was wrong, Wat. I'm sorry."
        gld_fingers: Said like you mean it. That's rarer than a clean lock. We're square. Go on, before I get sentimental and teach you something.
        set gld_accused 0
      "It was a fair guess."
        gld_fingers: It was a fair guess. Fair guesses hang people. That's the thing to learn.
  elif gld_footnote_known
    gld_fingers: You've a look. Like a man who's read the last page first. Don't tell me. I like not knowing. It's the only thing I've never stolen.
  elif gld_marginal
    gld_fingers: Nine. Count 'em. People think it's a hindrance. It's not. A lock's built for ten fingers; it never sees the ninth coming.
    gld_fingers: Tip, free: when a slip says "see below" and there's nothing below, that's the Footnote laughing. You get so you can hear it.
  else
    gld_fingers: Bookbinder's back room. We bind books. That's a book. That's another. I'm holding this one for a friend.

[npc gld_passim]
name = Passim
sprite = char.thief
face = face.folk.thief.1
script:
  if q.gld_t09 == 10 and gld_den == 1
    set gld_ask_passim
    gld_passim: Do I know the Footnote's name? I carry every slip in three cities. Think about that. If I knew, I'd be the most valuable person on the continent, and I'd never get a moment's peace. I pick them up where I'm told to pick them up.
    gld_passim: Where's that? Different each time. Under a loose cobble. Inside a hymn-book. Once, in the bottom of a basket of violets, tucked under the wet moss. I thought that was a nice touch. Kept them fresh.
    gld_passim: And before you ask how I'm in Zahirat and Port Sable the same week: I walk fast.
  elif gld_accused == 2 and q.gld_t09 >= 30 and gld_den == 1
    gld_passim: You named me. I heard. All of me heard. There was an argument about which of us you meant, and then we realised that was rather giving the game away.
    choice
      "I'm sorry. To each of you."
        gld_passim: To each of... there is only one Passim. One. But the apology is accepted, thrice. Once.
        set gld_accused 0
      "How many of you ARE there?"
        gld_passim: One. I walk fast. We've been over this.
  elif gld_den == 1
    gld_passim: Passim. It means "here and there". I'm the one who's here. And there. Messages, parcels, the odd slip of paper with a star on it.
    if q.gld_t05 >= 10
      gld_passim: Saw you in Zahirat, didn't I? Under the Bazaar. You were sweating. No, I wasn't. I never sweat. That must have been... me, on a different day.
  elif gld_den == 2
    gld_passim: Passim. Yes, the same Passim. I got here before you. I walk fast, and I know a short cut through a mountain.
    if library_burned
      gld_passim: I ran slips for the Library porters once. They'd hide notes in the catalogue: "see also". All ash. I keep reaching for a drawer that isn't there.
    else
      gld_passim: The Highcalder den? Lovely, if you like damp. I'm told. I mean: I remember. Damp. Books. Ibid saying "ibid". My hair is a different colour here because of the sun.
  else
    gld_passim: Passim! Here and there, and at present: here. You look as if you're counting something. Don't. It's rude to count a person.
    if q.gld_t08 >= 100
      gld_passim: I ran the word to Highcalder myself, about the masks and Keel's ledger. Got there the same night. No, not by boat. I walk VERY fast.
    else
      gld_passim: Sal says I'm three people. Sal says a lot of things. If I were three people, would I have only the one hat? ... We have a rota for the hat. I have a rota. Singular.

[npc gld_maud_den]
name = Maud
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if q.gld_t10 == 10
    run gld_footnote_reveal
  elif q.gld_t10 >= 100
    if aldric_dead
      gld_maud_den: Forty-one in the cellar here, sixty at the Lodge, and a baker's dozen under the Athenaeum stair that Ottoline doesn't know I know about. The text is burning, dear. So we write very small, very fast, in the margins, and we get them out.
    else
      gld_maud_den: Sit down, dear. Not there; that's where I can't see the door. I've a slip half written for Port Sable and I can't think of a polite way to say "stop it". Violets?
    choice
      "A posy. Tuppence."
        if gold >= 2
          gold -2
        give gld_violet
        gld_maud_den: There. Same price for you as for a duchess. That's the whole secret of retail, and of the other thing.
      "How do you run three cities from a stool?"
        gld_maud_den: The same way you run a flower stall. Know what's fresh. Know what's turned. Never be the tallest thing on the corner. And always, always have change.
      "I'll leave you to it."
        gld_maud_den: Mind how you go. I say that to everyone. Hardly anyone asks me how I'd know.
  elif q.gld_t09 == 10
    gld_maud_den: Ooh, there's an atmosphere in here today. You could stand a spoon in it. Has someone died? No? Then it's only men being suspicious of each other; it passes, like wind. Violets?
  elif gld_marginal
    gld_maud_den: Don't mind me, dear. I do the table flowers. Thieves like a nice table, bless them; it's the only tidy thing most of them have. Mister Crane lets me rest my feet. Tuppence a posy, and I never hear a word that's said.
    choice
      "A posy."
        if gold >= 2
          gold -2
        give gld_violet
        gld_maud_den: There you are. You've a good face for this trade. Nobody will ever remember it. I mean that kindly.
      "Aren't you afraid, sitting here?"
        gld_maud_den: Of this lot? I've known Wat since he had all ten. They wipe their feet. It's the ones in the front of the shop I'd worry about: the ones with money.
      "No, thank you."
        gld_maud_den: Suit yourself. They'll be cheaper by evening. Everything is.
  else
    gld_maud_den: Just the flower-woman, dear. Resting my feet. The binder's very kind. Violets? Tuppence. No? Well, you've an honest sort of look. That'll wear off.

[script gld_footnote_reveal]
script:
  * The den. Ibid is at the desk turning a slip of paper round and round. Wat is counting. And by the door, on the low stool, at the bottom of the room where nobody looks, an old woman is tying violets into bunches with a thumbnail and a bit of thread.
  * A jar of them on this table. A cup of them under the Night Bazaar. A mug of them in the Net-loft. Forty-one small bunches on a wall of names. An asterisk with five rounded points.
  gld_maud_den: Violets, dear?
  choice
    "... It's you."
      gld_maud_den: Of course it's me. Keep your voice down; Mister Crane has a system and I'd hate to spoil it for him.
    "An asterisk is a little star. Or a little flower."
      gld_maud_den: There, now. Sixteen years that man has been staring at my signature and it took a lamplighter. I did think it might. You people are trained to look at small lights.
    "I'll take a posy. And an explanation."
      gld_maud_den: Tuppence for the first. The second's free, since you've paid for it already, one way and another.
  give gld_violet
  gld_maud_den: Sit by me. Low down; that's it. See how the room looks from here? Everyone's knees. You'd be amazed what you can tell from knees.
  gld_maud_den: Forty years on the corner of the Lanternmarket. A flower-seller stands still, dear, and the whole city walks past her, and nobody lowers their voice, because who lowers their voice for the flowers? I knew which bailiff was coming for whom before the bailiff did.
  gld_maud_den: It started small. A Mrs Garrow was to be put out on the street on the Tuesday. So on the Monday I had the bailiff's list off him, in the crush, while he bought his wife a bunch of stocks. He couldn't find the house. He couldn't remember the name. She's still there. Her grandson's a cooper.
  gld_maud_den: Well, one thing leads to another. You find a boy who's good with locks and going bad, and you give him somewhere better to aim. Then two. Then a binder's back room. Then someone in Zahirat writes to ask how it's done. And one morning you wake up and you've a man in the Calligarch's laundry and you still have to be at the stall by six.
  choice
    "Why 'the Footnote'?"
      gld_maud_den: Because nobody reads them, dear, and that's where the truth is. The big print says "the King's Peace". The little print at the bottom says "*except in the Low Wards". I'm the little print.
    "Why tell me?"
      gld_maud_den: Because I'm seventy-three, and my knees have opinions, and there's a great white nothing eating the world from the top down. If it takes me, nobody will remember there was a Footnote. The slips will just stop. I wanted one person to know who can't be made to forget. That's you. I asked about.
    "Does the Princess know her maid buys from a spymaster?"
      gld_maud_den: Rosalind? Bless her, she comes herself, Thursdays, in a hood she thinks is a disguise. Buys stocks. Tells me things "in confidence". I've never had the heart to tell her I'm why half of them are true.
  gld_maud_den: Now. This is yours. I had Wat's nephew make it; he thinks it's for a christening.
  give gld_asterisk_pin
  give knife_7
  give lucky_coin
  gold 1000
  rep marginals 15
  xp 2000
  set gld_footnote_known
  gld_maud_den: A star, if anyone asks. A flower, if I ask. And one more thing, and then I must get on, these won't tie themselves.
  gld_maud_den: What you do with my name is yours to choose. I've never forced a hand in my life; I only ever arranged for people to notice things. So?
  choice
    "It stays at the bottom of the page."
      gld_maud_den: Good. That's where it does its work. You'll make somebody a fine footnote yourself one day; you've the gift of not being looked at.
    "If the Fading takes you, I'll say it. Out loud. Every market day."
      gld_maud_den: ... Well. Now you've made an old woman drop her thread. "Maud, who sold violets." That'll do. Don't add anything. The rest was only what needed doing.
    "Ibid deserves to know."
      gld_maud_den: He does. And he'd be wretched. That man has built a whole cathedral out of not knowing. Tell him on my deathbed, dear, and not a day before; give him something to be cross about at the funeral.
  quest gld_t10 100
  * She goes back to her bunches. Across the room Ibid looks up, sees you sitting on the floor by the flower-woman, frowns as if at a misprint he cannot quite find, and looks down again.

# ================================================================ Zahirat: under the Night Bazaar

[npc gld_opcit]
name = Op Cit
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if !gld_met_opcit
    set gld_met_opcit
    gld_opcit: You will be the foreign face from the aforementioned Highcalder. Crane's letter says "not stupid". We shall see. Sit on the rug. Not the aforementioned corner; that corner is a trapdoor.
    gld_opcit: I was nineteen years a clerk of the Calligarchy, Third Bureau of Weights. I was dismissed for accuracy. They call me Op Cit, because everything I say, I have said before, in a report, which was ignored.
  elif library_burned
    gld_opcit: We got out what we could. Eleven hundred scrolls, through the aforementioned trapdoor, on the backs of pickpockets. Nobody will ever thank a thief for it. That is how one knows it was worth doing.
  elif saffi_revealed
    gld_opcit: The Calligarch's niece is travelling with a Marginal. I have written this down, read it back, and burned it. Some sentences are too good to keep.
  else
    gld_opcit: The foreign face. Close the aforementioned door.
  choice
    "Is there a job?"
      run gld_jobs_zah
    "What's on the rug?" if gld_marginal
      gld_opcit: Items which have left their owners by mutual forgetfulness. Prices are fixed. I was a clerk; I do not haggle; it distresses the columns.
      shop gld_shop_fence_zah
    "Dismissed for accuracy?"
      gld_opcit: I reported that the official pound of the Third Bureau weighed less each year. Not by fraud. It was simply... less. As if a little of it had been forgotten. They said brass does not forget. I said, weigh it. They dismissed me instead. It was cheaper.
    "Nothing."

[script gld_jobs_zah]
script:
  if !gld_marginal
    gld_opcit: You are not cited. I do not give work to footloose foreigners. See the aforementioned Crane, at the bookbinder's in Highcalder. He will try you on something small and insulting.
  elif q.gld_t04 < 100
    gld_opcit: Crane has not finished with you. I do not poach. Return when the aforementioned has signed you off.
  elif q.gld_t05 == 0
    gld_opcit: A slip, with the usual flower. I do not know how violets reach Zahirat alive. I have stopped asking; the answer would involve a camel I should have to pity.
    gld_opcit: "*The blank scroll. Do not let the physician have it. Leave him a nothing in exchange for his nothing."
    gld_opcit: Explanation. A dealer in the Night Bazaar is selling "a scroll from the hand of the First Calligarch, left blank in holy humility". The buyer is an agent of the Calligarch's new physician, the pale one with the gloves. He is paying the price of a house. For a blank scroll.
    gld_opcit: Our forger has made a second blank scroll. He says the nothing took him an hour to get right. Go to the sale, tonight, and exchange the aforementioned for the aforementioned.
    quest gld_t05 10
  elif q.gld_t05 == 10
    * The Night Bazaar: a thousand lamps, cumin, brass, a man selling shadows by the yard. At the scroll-dealer's carpet a gloved clerk in bleached linen is counting out gold, and on a cushion between them lies a roll of perfectly empty vellum.
    choice
      "Pay the snake-charmer to lose a snake. (40 gold)" if gold >= 40
        gold -40
        * The snake is lost with great professionalism, directly under the dealer's carpet. In the screaming, one blank scroll becomes another. Yours is slightly whiter. Nobody will ever know, which is the nature of the item.
        quest gld_t05 20
      "Lean in to admire it. Let your sleeve do the rest."
        if rand < 50 or party nib
          * You admire it. You admire it so closely that for a moment there are two scrolls on the cushion, and then one, and it is the other one.
          if party nib
            nib: Nib has stolen many things. Nib has never before stolen NOTHING and left nothing in its place. It is the purest work of Nib's life. Nib may retire.
          quest gld_t05 20
        else
          * The gloved clerk's hand comes down on yours. It is very cold. "The physician," he says softly, "does not like his medicines handled."
          battle jackal_raider jackal_raider censer_priest
          if won
            * In the wreck of the stall, two blank scrolls. You take the one that is cold to the touch and leave the one that is merely empty.
            quest gld_t05 20
      "Snatch it and run."
        battle jackal_raider jackal_raider censer_priest
        if won
          * You have the scroll. The gloved clerk has the forgery, a bruise, and no way of telling the difference.
          quest gld_t05 20
      "Not tonight."
  elif q.gld_t05 == 20
    * Op Cit unrolls it on the rug, weights the corners with four brass ounces, and does what any clerk would: lays a sheet over it and rubs it with charcoal.
    * Writing comes up. Columns. Names, trades, houses, a district heading. It is a page of the city census, and the district is not one Zahirat has.
    gld_opcit: The Potters' Quarter. Between the Dyers and the river. There is no such quarter. There is a wide street there, where the wind turns for no reason.
    gld_opcit: ... My mother was a potter. I have her bowl. I have never once wondered where she made it.
    gld_opcit: So. That is what the physician is buying: the last record that a thing was, so that it may be finished off. And the Footnote knew. The aforementioned always knows. Take your third. I am going to sit with this for a time.
    gold 200
    give seed_haste
    rep marginals 4
    xp 520
    quest gld_t05 100
  elif q.gld_t06 == 0
    gld_opcit: A slip. "*Ibn-Wahab's family are very well provided for. See the tomb."
    gld_opcit: Rashid ibn-Wahab, tax-farmer of the southern wards. He collects ten, remits seven, and banks the difference where no auditor will look: his grandfather's tomb, in the old necropolis, in the niche behind the name-stone.
    gld_opcit: I audited him, in my former life. I found the discrepancy. I could not find the money. It did not occur to me that a man would make his grandfather a clerk. There are guardians; the family paid for good ones.
    quest gld_t06 10
  elif q.gld_t06 == 10
    * The necropolis by moonlight: domes like eggs in sand. The ibn-Wahab tomb is the one with fresh mortar round an old name-stone. As you set your knife to it, the statue by the door turns its polished shield toward you, and the floor begins to click.
    battle mirror_guardian tomb_scarab tomb_scarab tomb_scarab
    if won
      * Behind the name-stone: nine bags, a hundred to the bag, each tagged in a tidy hand with the ward it was squeezed from. Grandfather ibn-Wahab, in his niche, appears to be keeping the ledger.
      quest gld_t06 20
  elif q.gld_t06 == 20
    gld_opcit: Nine hundred. Tagged by ward. He kept ACCOUNTS of it. I could kiss him. No auditor is ever given accounts.
    gld_opcit: Rule two. A third to the hand, a third to the den, a third to the margin; in this case, back to the aforementioned wards, by night, under doors. It is your take. I observe; I do not instruct.
    choice
      "Thirds. As the rule says."
        gold 300
        rep marginals 5
        gld_opcit: Three hundred, three hundred, three hundred. The columns balance. You have no idea how rarely I am allowed to say that.
      "All of it back to the wards. They paid it."
        rep marginals 8
        give lucky_coin
        gld_opcit: The whole nine hundred, under doors. The den takes nothing and you take nothing. That is not the rule. It is better than the rule. Here; this fell out of one of the bags, and I did not see it.
        * A slip is under the coin. "*Soft-hearted. Noted, with approval. Don't make a habit of it; dens need roofs."
      "I opened the tomb. I'll keep what was in it."
        gold 900
        rep marginals -6
        set gld_greedy
        gld_opcit: Nine hundred to the hand. Nothing to the den; nothing to the wards. I shall enter it exactly so. I do not reproach. I record. You will find that is worse.
        * A slip is on the rug when you look down. "*Then you are only a thief. A pity. I had hopes. See below." Below: nothing, not even a flower.
    give boots_swift
    xp 640
    quest gld_t06 100
    gld_opcit: That is the last I have. Short Sal keeps the Net-loft at Port Sable, and has asked Crane for "someone who can carry something heavy and keep their mouth shut". I gather it is a weight. In Port Sable, it would be.
  else
    gld_opcit: Nothing further. The aforementioned margin is quiet. Go and be foreign somewhere else for a while.

[quest gld_t05]
name = A Nothing for a Nothing
kind = guild
region = Qasreth
level = 14
stage 10 = The court physician's agent is buying a blank scroll in the Night Bazaar for the price of a house. Swap it for a forgery. Ask Op Cit for the job again to go to the sale.
stage 20 = You have the true blank scroll. Bring it to Op Cit under the Night Bazaar.

[quest gld_t06]
name = A Tomb Is a Bank
kind = guild
region = Qasreth
level = 16
stage 10 = A tax-farmer hides what he skims in his grandfather's tomb. Ask Op Cit for the job again to go to the necropolis.
stage 20 = Nine hundred gold, tagged by the wards it was taken from. Settle the take with Op Cit.

[npc gld_dalila]
name = Dalila Quickhenna
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.0
script:
  if gld_greedy
    gld_dalila: Nine hundred, and not a copper under a door. I do weddings, friend. I paint the hands of brides in those wards. I know what nine hundred is in bread. Don't sit near me.
  elif q.gld_t05 >= 100
    gld_dalila: The Potters' Quarter. Op Cit told me. I paint henna; I know every courtyard in this city by its brides. And there's a pattern I do, a wheel with a thumbprint in it, and I never knew whose it was. Potters'. It must be.
  else
    gld_dalila: I paint hands. Brides, mostly. You'd not believe what a bride's family says in front of the henna-woman. I hear it all and it goes to the rug. The Marginals of Zahirat are nine parts gossip and one part trapdoor.
    gld_dalila: The Highcalder lot send violets with every slip. Violets! Here! They arrive alive. I've stopped thinking it's a person sending them. I think it's a saint.

# ================================================================ Port Sable: the Net-loft

[npc gld_sal]
name = Short Sal
sprite = char.pirate
face = face.folk.pirate.4
script:
  if !gld_met_sal
    set gld_met_sal
    gld_sal: Duck. Not for the beam; you'd clear the beam. Duck so I can see your face without getting a crick. ... Right. Sal. I keep the Net-loft. Go on, say it. "Short". Get it out of your system. Everyone gets one.
    choice
      "I wasn't going to say anything."
        gld_sal: Liar. But a polite one. You'll do.
      "Short for what?"
        gld_sal: Ha! Short for "Sal". ... That was better than most. Sit.
      "You're short."
        gld_sal: There it is. Honest. That's your one. The next one costs you a kneecap, and I can reach those fine.
  elif has_ship
    gld_sal: A ship of your own. Then you'll want to know who's cheating you on stores. Everyone. That was free.
  elif gld_marginal
    gld_sal: You again. Good. Mind the nets, they're drying, and half of them are somebody's alibi.
  else
    gld_sal: Net-loft. We mend nets. You've got a net? No? Then you've wandered.
  choice
    "Is there a job?"
      run gld_jobs_psb
    "Show me the goods." if gld_marginal
      gld_sal: Fell off a boat. All of it. Some of it while the boat was still in the yard.
      shop gld_shop_fence_psb
    "Nothing."

[script gld_jobs_psb]
script:
  if !gld_marginal
    gld_sal: Not one of ours. Go and see Crane at the binder's in Highcalder. He'll give you something small. Do it well and come back taller. Figure of speech.
  elif q.gld_t06 < 100
    gld_sal: Op Cit's not signed you off. I don't take hands another den's still training. Finish under the Bazaar first.
  elif q.gld_t07 == 0
    gld_sal: Here's the slip. "*The True Pound. Weigh it in public." And here's me, explaining, because the Footnote never does.
    gld_sal: Every scale on this coast is checked against one brass weight in the Harbourmoot Assay House. The True Pound. Fish, flour, rope, nails: all sold by it. And for six years the Assay Master's been letting the test weights run light and pocketing the difference from every merchant who pays him not to notice.
    gld_sal: The real Pound's in his cellars, locked away, because it's the one thing that'd show him up. I want it on the fish quay at noon with a crowd round. There's a trapdoor in the corner there that comes up in his cellar; my grandmother dug it for a different reason. I've had the nails out. Three levels down, back wall, in a cage.
    quest gld_t07 10
  elif q.gld_t07 == 10
    gld_sal: Trapdoor's in the corner, by the sign. Three levels. It's guarded; he's a crook, not a fool. The Pound's a brass lump the size of a loaf with a crown on it. You'll know it; it's the only honest thing in the building.
  elif q.gld_t07 == 20
    * Noon, the fish quay. Sal stands on a barrel, which brings her level with the crowd, and sets the True Pound in one pan of Marrable the fishmonger's scale. In the other she puts Marrable's own stamped, certified, Assay-tested pound.
    * The True Pound goes down like a dropped anchor. There is a silence. Then every fishwife on the quay turns, as one woman, toward the Assay House.
    take gld_true_pound
    gld_sal: Nine parts in ten. They've been paying for a pound and getting nine-tenths for six years. I'd say run, to the Assay Master, but I think he's had the idea already; that was his back door I just heard.
    gld_sal: Good work. Heavy work. Your third, and something from my own shelf: an iron tongue. For keeping a still mouth. You've shown you can.
    gold 600
    give iron_tongue
    give seed_might
    rep marginals 5
    rep flag 2
    xp 1000
    quest gld_t07 100
  elif q.gld_t08 == 0
    gld_sal: Sit. This one's not from a slip. The slip hasn't come; Passim swears there's been none this week, and for once I believe all of them.
    if dele_dead
      gld_sal: A blank-mask came to the loft. Walked in the front, polite as a banker. Put two thousand gold on that table.
    else
      gld_sal: A man in motley came to the loft. Black and white, bells, a grin you could cut yourself on. Speaks in little printer's words. He put two thousand gold on that table and said "stet", and laughed.
    gld_sal: They want Keel's ledger. Keel's our forger. Thirty years of false names: every runaway wife, every debtor, every deserter he ever gave a new self to. Four hundred people on this coast are living under a name out of that book.
    gld_sal: A false name's a second coat. The masks want to know who's wearing two. I don't know why. I can guess. And I've not said no. I've a roof that leaks and nine hands to feed and two thousand's two thousand. Talk me out of it or don't.
    quest gld_t08 10
  elif q.gld_t08 == 10
    gld_sal: Well? They come back tonight for an answer.
    choice
      "Those four hundred live in the margin. Rule one."
        gld_sal: Rule one. Never from the margin. ... I KNOW rule one. I taught it to half this loft. It's easy to know with a dry roof.
        gld_sal: Ah, damn you. No. Damn me. I was going to do it. I'd have done it and called it necessity. That's how it gets you; never as a villain, always as a bill.
        rep marginals 3
      "I'll mend your roof. Five hundred. Say no." if gold >= 500
        gold -500
        gld_sal: You'd... out of your own purse? For four hundred strangers with made-up names? ... Put it in the den box. Not my hand. If I touch it I'll feel bought, and I'd rather feel shamed. Shame's cheaper to keep.
        rep marginals 6
      "Sell that book and I'll tell the Footnote myself."
        gld_sal: Threats. From a hand I trained up a fortnight. ... And it works, is the galling thing. I can face a blank-mask. I can't face a slip that says "see below" with nothing under it.
        rep marginals 1
    gld_sal: Right. Then when they come, the answer's no, and they'll not like no. Stay. Keel's under the table already. He says it's to guard the ledger.
    * They come at midnight: hired blades, harbour muscle, paid in gold that feels too light in the hand. Behind them on the stair, something pale watches and does not come up.
    battle press_ganger corsair corsair smuggler
    if won
      * The pale thing on the stair has gone. On the step where it stood, the wood is clean and new, as if no one had ever trodden there.
      quest gld_t08 20
  elif q.gld_t08 == 20
    gld_sal: They'll come again. Not for me; for the book. Keel wants to hide it in the Assay cellars. I say there's only one safe place for four hundred names nobody should find.
    choice
      "Burn it. The names are safest in nobody's hands."
        gld_sal: Keel's crying. Thirty years of work. Every one of those names was a little masterpiece; he gave a runaway bride the surname "Fairweather" once, out of pure kindness. ... It's burning. He's watching it like a funeral. It is one.
        set gld_ledger_burned
      "Hide it. One day they may need proof of who they were."
        gld_sal: Who they WERE. Huh. I'd only thought about who they are. ... Aye. Keel's gone down the trapdoor with it, hugging it like a baby. If the world ever gets mended, there'll be people wanting their first names back.
      "Give it to me. They can't take from me what they can't read in me."
        gld_sal: You? ... There's something about you that slides off the eye. I noticed the first day. All right. Keel's copying the index in his smallest hand; he'll sew it in your coat. Don't tell me which seam.
        set gld_ledger_kept
    gold 500
    give wakeful_pin
    give seed_haste
    rep marginals 5
    xp 1300
    quest gld_t08 100
    gld_sal: That's my lot. Crane wants you back in Highcalder; Passim brought word, which means it's urgent, or they'd have sent it by post. Something inside the house. He wouldn't write it down.
  else
    gld_sal: Nothing on. Tide's out. Go and be useful somewhere dry.

[quest gld_t07]
name = The True Pound
kind = guild
region = Tidewrit Coast
level = 20
stage 10 = The Assay Master lets every scale on the coast run light. The True Pound that would prove it is caged on the third level of his cellars, reached by the trapdoor in the corner of the Net-loft.
stage 20 = You have the True Pound. Carry it up to Short Sal in the Net-loft.

[quest gld_t08]
name = A Second Coat
kind = guild
region = Tidewrit Coast
level = 22
stage 10 = The Redactors have offered two thousand gold for the forger Keel's ledger of false names. Short Sal has not said no. Speak to her again.
stage 20 = The den said no, loudly. Decide with Sal what becomes of the ledger.

[script gld_vault_boss]
script:
  if gld_vault_done or q.gld_t07 < 10
    end
  * The lowest cellar. A cage of iron bars, and in it, on a velvet pad gone bald, a brass weight the size of a loaf with a crown stamped in its top. Three men are sitting round it playing dice for, by the look of it, fish.
  "Assay guard": Oi. This is a restricted measure. You need a chit from the Master, countersigned, and the Master's told us he's not signing any.
  battle press_ganger corsair_gunner corsair_gunner
  if won
    set gld_vault_done
    * The cage key is on the big one's belt. The True Pound comes up into your arms like a sleeping child, and about as easy to carry up three flights.
    give gld_true_pound
    quest gld_t07 20

[script gld_vault_poster]
script:
  * Behind a rack of test weights, a notice-board, and on it under the dust a Harbourmoot wanted bill. The rubbing brings up what the damp has taken:
  * "WANTED: the person styled THE FOOTNOTE. Sex: not known. Age: not known. Height: not known. Distinguishing marks: none observed. NOTE: three informants independently report 'smelled of flowers'. Dismissed as fanciful."
  * The face on the bill is an empty oval. Somebody has drawn a small star in it. Or a small flower.

[npc gld_keel]
name = Keel
sprite = char.scholar
face = face.folk.scholar.2
script:
  if gld_ledger_burned
    gld_keel: I can still recite some. "Fairweather." "Goodenough." A deserter I called "Standfast", for a joke; he cried. All ash. They're safer. I keep telling my hands that. My hands want the pen.
  elif q.gld_t08 >= 100
    gld_keel: The ledger's safe. I'm not saying where. I visit it. Don't look at me like that; some men have a dog.
  elif gld_marginal
    gld_keel: I do papers. Births, marriages, honourable discharges. A name's only a habit other people have about you. I give folk a better habit.
    gld_keel: Hardest thing I ever forged? A blank scroll, for Op Cit. You try making nothing look old. I went through nine sheets getting the emptiness right.
  else
    gld_keel: I'm a net-mender. These are net-mending inks.
