# Quire 8: Asterane-Beneath, the ghost-text capital, and the Hall of Drafts.

[shop ast_halcyon_shop]
name = Mistress Halcyon's
items = staff_7 robe_7 light_7 knife_7 ring_wit ring_will dusk_ward dawn_ward blank_ward clear_lens wakeful_pin

[shop ast_pear_shop]
name = Remembered Fruit
items = well_water strong_tea lozenge burn_balm eyewash travel_bread

[script ast_city_enter]
script:
  if !ast_arrived
    set ast_arrived
    * Asterane-Beneath. It stands where Highcalder stood, the other way up: towers of pale stone you can see the dark through, avenues ruled like lines on a page, a river running politely toward its own spring.
    * The people are translucent, and unhurried, and bow as you pass. They have been expecting company for two thousand years and have kept the good cups out.
    if mari_joined
      vrs_mari: My city. It is thinner than it was. One can see through the Treasury now, which the Treasurer would have found very distressing.
      vrs_mari: They will be courteous to you. They do not know how to be anything else. We edited the rest away, a little at a time, and each time it seemed such a sensible thing to cut.
    if party corwin
      corwin: Nobody's looking at my sword. Every town I've ever walked into, somebody looks at the sword. It's unnerving.
    if party saffi
      saffi: Late Asteranean inscriptions on every lintel and they are ALL still legible. I'm going to need more paper. I'm going to need a cart.
    if party brakka
      brakka: You can see the joins through the walls. Look at that vaulting! No mortar. They wrote the stones into place. That's not building. That's ... all right, it's building. It's very good building. I hate it.

# ---------------------------------------------------------------- the avenues

[npc ast_herald]
name = Herald of the North Gate
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_herald: Be welcome to Asterane, city of the unfading. The news of the day is as follows.
  ast_herald: The Empress has reviewed the fountains. The Third Legion has returned from the Giant Marches with honour and few edits. Rain has been proposed for Thursday and is under consideration.
  ast_herald: ... You will forgive me. I am aware the news is not recent. It is the last there was. One does not like to greet a guest with nothing.
  if mari_joined
    ast_herald: Serenity. You are walking with the living. Shall I announce it? I should so like to announce something.
    vrs_mari: You may announce it, Herald.
    ast_herald: HEAR, ASTERANE: THE PRINCESS-SCRIBE HAS COMPANY. ... Thank you. That will last me some centuries.

[npc ast_lampwright]
name = Lampwright Sorrel
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_lampwright: You carry a lamplighter's knife. A colleague! We do it otherwise here. Our lamps burn dark, and one lights them by taking the light away. The effect is much the same. One still has to go out in the evening.
  ast_lampwright: Your man in the town of the scraped came down the south road, his first week, and asked to borrow a ladder. I had not been asked for anything in nineteen hundred years. I gave him four.

[npc ast_vespers]
name = Lord and Lady Vesper
sprite = char.ghost
face = face.folk.ghost.5
script:
  ast_vespers: My lady wife maintains that the fountain was moved three paces east in the reign of the fourth Empress.
  "Lady Vesper": It was moved, my lord. I was there. You were also there. You were looking at a bird.
  ast_vespers: We have been discussing it since the afternoon of the Scraping. We had just reached the matter of the bird when the knife fell.
  "Lady Vesper": We do not raise our voices. We removed the capacity. It has made the quarrel a great deal longer.
  choice
    "Has it occurred to you to pace it out?"
      ast_vespers: ... Pace it out.
      "Lady Vesper": Measure. With the feet.
      ast_vespers: Stranger, you must understand: if we settled it, what should we talk about? No, no. A marriage needs one good unanswered question. Do not pace it out.
    "It sounds like a happy marriage."
      "Lady Vesper": It is, rather. Do not tell him.

[npc ast_mapmaker]
name = Mapmaker Ilex
sprite = char.ghost
face = face.folk.ghost.2
script:
  ast_mapmaker: I am mapping your world from beneath. One takes sightings on the wells. That bright one is your capital. Was. It went dim three nights ago, and I have had to ink it grey.
  ast_mapmaker: The difficulty is that from here your coasts are all the wrong way round, and your rivers run backward, and your north is a hole. I have marked the hole "pending".
  if party saffi
    saffi: You're triangulating off the wells! That's ... you've got Zahirat a hand too far west. The Great Library's well is the one by the palace kitchens, not the one in the Night Bazaar.
    ast_mapmaker: ... Is it? Is it indeed. Two thousand years, and my first correction. Madam, you have made my century. Would you care to dispute the coastline?

[npc ast_doctor]
name = Doctor Quillane
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_doctor: Physician. I have not had a patient since we abolished ailment. I keep my hand in by taking the pulse of statues.
  ast_doctor: Your companions are the first people I have seen in two millennia with anything wrong with them. Bruises! A cough! Is that one LIMPING? Oh, you are a walking library. Sit down, all of you.
  heal
  ast_doctor: There. I had forgotten the pleasure of it. One cannot mend what was never allowed to break. We ought to have thought of that.

[npc ast_astronomer]
name = Astronomer Peregrine
sprite = char.ghost
face = face.folk.ghost.3
script:
  ast_astronomer: Your people call them stars and wish on them. We called them stars also, and catalogued them. On this side one sees what they are. Wells. Every one a place where the page is thin.
  ast_astronomer: There is a new dark patch in the north, growing a little each month, where the wells are going out one by one. I have named it. One should not name things one is afraid of; it gives them an address. But I am an astronomer. I could not help it.
  ast_astronomer: I called it the Colophon. It is where the book says who made it, and then stops.

[npc ast_twins]
name = The Lantern Twins
sprite = char.ghost
face = face.folk.ghost.2
move = wander
script:
  "First twin": We are nine. We have been nine for two thousand years. We know every game.
  "Second twin": We have played every game eleven thousand times. We know who wins.
  "First twin": Do you know a game we do not know?
  choice
    "One of you is the Plume of Tides, and one is the Plume of Stone, and Stone has to stand still."
      "Second twin": ... That is new. That is NEW. Who wins?
      "First twin": Nobody said. Nobody SAID who wins! Quickly, stand still!
      * They are gone down the avenue, shrieking in whispers. It is possible you have just given Asterane its first surprise since the knife.
    "I'm not much for games."
      "First twin": Nobody is, after eleven thousand times.

[npc ast_pear_seller]
name = Fruiterer Amaranth
sprite = char.ghost
face = face.folk.ghost.5
script:
  ast_pear_seller: Pears. They are remembered pears; I will not deceive a guest. One eats the recollection. It is quite nourishing, if you were ever fond of pears.
  shop ast_pear_shop

[npc ast_auberon]
name = Preceptor Auberon
sprite = char.ghost
face = face.folk.ghost.2
script:
  if mari_joined
    ast_auberon: Serenity. You have not attended a lesson in one thousand nine hundred and ninety-eight years. I have marked you absent each morning. I felt it my duty.
    vrs_mari: Preceptor. I was guarding the gate of the Deep Margin.
    ast_auberon: That is not on the syllabus. ... You have someone with you whom I cannot construe. I look, and the sentence has no subject.
    vrs_mari: Yes. Is it not wonderful?
    ast_auberon: It is very irregular. I taught you better grammar than to be delighted by it. ... Go carefully, child. I have marked you present. Do not make a liar of the register.
  else
    ast_auberon: I was tutor to the Princess-Scribe. She has not attended a lesson in some time. I mark her absent each morning and leave the page open at the place.
    ast_auberon: She was the best pupil I ever had and the only one who argued. One afternoon she asked me why, if we could edit away death, we had not edited away the need to. I had no answer. I gave her extra copying.

[npc ast_gardener]
name = Gardener Linnet
sprite = char.ghost
face = face.folk.ghost.6
script:
  ast_gardener: The Empress's walled garden. Sentinel Nine keeps the gate and requires the word of the day. It is very faithful. It was given the word on the morning of the Scraping and nobody has been able to tell it another.
  ast_gardener: I have not been inside in two thousand years. I prune what I can reach over the wall. The Laureate wrote the daily words; she may recall that one. Pray do not break the Sentinel. It is the only one of us that never doubted.

[quest ast_golem_q]
name = The Courteous Sentinel
kind = side
region = The Verso
level = 33
stage 10 = Sentinel Nine guards the Empress's walled garden in Asterane and wants the word of the day, a day two thousand years gone. The Laureate wrote the daily words; her house is in the north-east of the city. Or the Sentinel could simply be broken.

[npc ast_sentinel]
name = Sentinel Nine
sprite = char.knight
face = face.folk.knight.3
script:
  ast_sentinel: HALT. THIS IS THE GARDEN OF HER SERENITY THE EMPRESS. STATE THE WORD OF THE DAY.
  if q.ast_golem_q == 0
    quest ast_golem_q 10
  choice
    "'Presently.'" if ast_knows_word
      ast_sentinel: ... THE WORD IS CORRECT. THE WORD HAS BEEN CORRECT FOR SEVEN HUNDRED AND THIRTY THOUSAND DAYS. NOBODY SAID IT.
      ast_sentinel: PASS, FRIEND. I SHALL STAND OVER THERE NOW. I HAVE NEVER STOOD OVER THERE. I AM TOLD THERE IS A VIEW.
      set ast_golem_done
      set ast_golem_spoken
      quest ast_golem_q 100
      xp 700
    "I don't know it."
      ast_sentinel: THEN I REGRET THAT YOU MAY NOT PASS. I REGRET IT SINCERELY. I HAVE HAD A LONG TIME TO PRACTISE THE REGRET.
    "Stand aside or be taken apart."
      ast_sentinel: I UNDERSTAND. I SHALL DEFEND THE GATE. PLEASE KNOW THAT IT IS NOT PERSONAL. NOTHING HAS BEEN PERSONAL FOR SOME TIME.
      battle asteranean_golem asteranean_golem
      if won
        * Sentinel Nine sits down in the gateway in two pieces. The garden is open. Over the wall, somebody with pruning-shears has stopped pruning.
        set ast_golem_done
        quest ast_golem_q 100
        xp 500

[script ast_rub_garden]
script:
  * The garden wall is ghost-text all through, but one stone near the pool was written on by a different hand: quick, young, and not at all formal. A rubbing brings it up.
  * "Mother says I am not to argue with the gods. I asked which ones. She said all six. I said, but the sixth agrees with me. She sent me to bed. M."
  if !ast_rub_garden_done
    set ast_rub_garden_done
    add vrs_rubbings 1
    xp 300
    if mari_joined
      vrs_mari: I was eleven. I had been reading the Editor's marginal notes on the First Writing. They were very severe, and very fair. I thought: here is the only one of them who reads to the end before he judges.

# ---------------------------------------------------------------- Lantern Row and the census

[quest ast_census_q]
name = The Census of Asterane
kind = side
region = The Verso
level = 32
stage 10 = Registrar Thessaly is two thousand years behind with the census. Count three households on Lantern Row, in the south-west of Asterane: House Ammery (the house with the door), the Widow Corisande, and House Tolliver.
stage 20 = The count is done: four at Ammery, one at Corisande's, and House Tolliver stands empty. Report to the Registrar.

[npc ast_registrar]
name = Registrar Thessaly
sprite = char.ghost
face = face.folk.ghost.5
script:
  if q.ast_census_q == 0
    ast_registrar: The Office of the Census. We are presently engaged upon the count for the year of the Scraping. It is a little overdue. The enumerators were all erased, and then so was I, and one loses momentum.
    ast_registrar: You are corporeal. You can knock on a door and be heard the first time. Would you consent to enumerate Lantern Row? Three households. I shall naturally enter you in the census yourself, as a courtesy.
    ast_registrar: Name? ... How curious. The pen will not take it. I write, and the ink declines. I shall put: "One person, unlisted, of good address."
    choice
      "I'll count your three households."
        quest ast_census_q 10
        ast_registrar: Ammery, Corisande, Tolliver. Persons, not opinions. They will try to give you opinions.
      "Another time."
        ast_registrar: Time is the one thing this office has in store.
  elif q.ast_census_q == 10 and ast_c1 and ast_c2 and ast_c3
    quest ast_census_q 20
    run ast_census_end
  elif q.ast_census_q == 20
    run ast_census_end
  elif q.ast_census_q == 10
    ast_registrar: Ammery, Corisande, Tolliver. South-west, on Lantern Row. Persons, not opinions.
  else
    ast_registrar: The count for the year of the Scraping is complete. I have begun upon the following year. Nothing happened in it. It will go quickly.

[script ast_census_end]
script:
  ast_registrar: Ammery, four, one of whom is resting. Corisande, one, and a drawing of a cat, which I shall enter under "chattels". And Tolliver?
  ast_registrar: Empty. "Gone up", the neighbour says. Written upward, through the page, onto your side, where they walk a house in your capital as apparitions and frighten the tenants. I have no column for that.
  choice
    "Put them down as abroad. They're only on the other side."
      ast_registrar: "Abroad." Yes. That has a return in it. One may come home from abroad. I shall hold their line open.
      set ast_tolliver_abroad
    "Put them down as lost. A count should be honest."
      ast_registrar: "Lost." ... It is the first time that word has been written in an Asteranean census. We did not lose people. We had removed the means.
      ast_registrar: It looks very plain on the page. I find I respect it. Thank you. I think we were owed one true entry.
      set ast_tolliver_lost
  quest ast_census_q 100
  gold 600
  give seed_luck
  xp 800
  ast_registrar: Your fee, at the rate fixed by the fourth Empress. I am afraid it has not kept pace with anything.

[npc ast_under_clerk]
name = Under-clerk Fennimore
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_under_clerk: I file the returns. There have been no returns. I file the absence of returns, by date. It is very nearly the same work and a good deal lighter.

[npc ast_ammery_f]
name = Master Ammery
sprite = char.ghost
face = face.folk.ghost.2
script:
  if q.ast_census_q == 10 and !ast_c1
    ast_ammery_f: The census! At last. I have had our particulars by heart for two thousand years. Four persons. Myself; my wife; our daughter Clemency; and my wife's mother, who is resting.
    ast_ammery_f: She lay down on the afternoon of the Scraping and has not seen fit to rise. We do not disturb her. Count her, please. She would be mortified to be left out.
    set ast_c1
  else
    ast_ammery_f: Four persons. One resting. We are a very regular household; you will find nothing to remark.

[npc ast_ammery_m]
name = Mistress Ammery
sprite = char.ghost
face = face.folk.ghost.7
script:
  ast_ammery_m: Will you take something? We have the recollection of tea. Clemency, a cup for our guest. The good recollection.
  ast_ammery_m: You must excuse the house. We have had the same Tuesday in it for some time. One does try to vary the flowers.

[npc ast_ammery_d]
name = Clemency Ammery
sprite = char.ghost
face = face.folk.ghost.7
script:
  ast_ammery_d: Are you really from the front of the page? Is it true you get OLDER? On purpose?
  choice
    "Not on purpose. It just happens."
      ast_ammery_d: It just HAPPENS. And nobody stops it. I have been sixteen for two thousand years. I should give anything for one bad Wednesday at seventeen.
    "It's overrated."
      ast_ammery_d: You only say that because you've got it. Father says the same about weather.

[npc ast_ammery_g]
name = The grandmother, resting
sprite = char.ghost
face = face.folk.ghost.5
script:
  * An old, pale lady lies on the day-bed with her eyes closed and her hands folded. She is the only person in Asterane who looks tired.
  "Grandmother Ammery": I am not asleep. I am waiting for the day to be over. It has been a very long day. Tell them I am resting. It saves discussion.

[npc ast_corisande]
name = The Widow Corisande
sprite = char.ghost
face = face.folk.ghost.6
script:
  if q.ast_census_q == 10 and !ast_c2
    ast_corisande: One person. Myself. And a cat, which is strictly speaking a drawing of a cat; my husband made it, the week before he chose to be read to the end.
    ast_corisande: Oh yes. A few did, even here. He said a book with no last page was only a pile of paper. They called it an illness. I am the only widow in Asterane. I am rather a curiosity. Put "one".
    set ast_c2
  else
    ast_corisande: They pity me, the neighbours, in their courteous way. They need not. I am the one house on the Row where something happened.

[npc ast_neighbour]
name = Goodman Lark
sprite = char.ghost
face = face.folk.ghost.0
script:
  if q.ast_census_q == 10 and !ast_c3
    ast_neighbour: Tolliver? Gone up. All five. One night there was a sound like a page turning and their lamps were on the wrong side.
    ast_neighbour: It happens, where the page is thin. A house is written upward, and walks about your world as ghost-text, and your people throw salt at it. Their door is still here. I knock on it now and then. It seems neighbourly.
    set ast_c3
  else
    ast_neighbour: I keep the Tollivers' step swept. If they come back down they will want to find it as they left it.

# ---------------------------------------------------------------- interiors

[npc ast_hospitaller]
name = Hospitaller Benedick
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_hospitaller: The Hospitable Interval. You are our first guests of the present era. The beds have been aired daily since the Scraping. I should not like you to think them damp.
  choice
    "A room, then."
      inn 80
    "Change who's walking with me."
      party
    "What do you charge the dead?"
      ast_hospitaller: We are not dead. We are remaindered. It is a different shelf entirely.
    "Nothing."

[npc ast_guest_a]
name = Senator Oriel
sprite = char.ghost
face = face.folk.ghost.2
script:
  ast_guest_a: I voted for the Crown. I wish that entered somewhere. The motion was: "That Asterane make an instrument by which a people may write itself beyond revision." Carried, ninety to four.
  ast_guest_a: The four said: and if the Scriveners take it ill? We said: they made us able to read. They cannot object to our having learned to write. ... They objected.

[npc ast_guest_b]
name = A traveller, Faded
sprite = char.faded
face = face.folk.faded.2
script:
  * This one is not ghost-text. He is grey, and solid, and sits with a cup he has not touched. One of the half-erased, wandered down from somewhere above, too far gone to stay and not gone enough to arrive.
  "Faded traveller": They're kind here. They keep bringing tea. I can't tell them I can't taste it. It'd hurt their feelings, and they've only got the four.

[npc ast_halcyon]
name = Mistress Halcyon
sprite = char.ghost
face = face.folk.ghost.6
script:
  ast_halcyon: Robes, staves, and tokens of regard. All goods are of the Second Writing and have not gone out of fashion, there having been no fashion since.
  if mari_joined
    ast_halcyon: Serenity. That silk wants taking in. You have grown thinner. I do not mean in the figure.
  shop ast_halcyon_shop

[npc ast_poet_npc]
name = The Laureate, Cassivere
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_poet_npc: I wrote the words of the day. Every gate in Asterane, every morning, one word, never repeated. A small office. I took it seriously. A password is the shortest poem there is.
  if q.ast_golem_q == 10 and !ast_knows_word
    ast_poet_npc: The word for the day of the Scraping? I remember it exactly. I had been up all night with it. I wanted a word for a city that could not end.
    ast_poet_npc: I chose "Presently". As in: we shall attend to that presently. As in: there is no hurry; there will always be time.
    ast_poet_npc: The knife came down at noon. It is the only word I ever wrote that I would take back. Give it to the Sentinel. It is the last soul in this city that still believes it.
    set ast_knows_word
  else
    ast_poet_npc: I have written nothing since. One cannot, without an ending in view. We thought death was the enemy of poetry. It turns out to have been the metre.

[npc ast_varro]
name = Strategos Varro
sprite = char.ghost
face = face.folk.ghost.3
script:
  if q.ast_apology_q == 0
    ast_varro: Varro, Strategos of the Third Legion. I stand here because it is where I stood when the knife fell. A soldier holds his post.
    ast_varro: In the last council I moved that the Crown be surrendered to the Scriveners, as the price of mercy. The Princess-Scribe was fourteen. She stood up in the Senate and said that one does not buy mercy from the frightened. I called her a child, before the whole house. That night she took the Crown and was gone.
    ast_varro: She was right. I wrote and told her so. I had no courage to send it; and then there was no post. It will be in the Archive, to the west, with everything else that was never sent. I cannot go. The letters there know their own authors, and mine would not forgive me.
    quest ast_apology_q 10
  elif q.ast_apology_q == 10 and has vrs_letter_varro
    ast_varro: That is my hand. You found it. ... I have faced the giants of the March with less dread than I feel at that small square of paper.
    choice
      "Give it to her yourself. She's standing right here." if party mari
        ast_varro: Serenity. I ... the Strategos begs leave to ...
        mari: Strategos Varro. You called me a child in front of ninety senators.
        ast_varro: I did, Serenity.
        mari: I was one. It was the only accurate thing anybody said in that council. Give me the letter. ... You have underlined "wrong" three times. Twice would have been sufficient. I shall keep it by me.
        set ast_varro_forgiven
      "I'll see that she gets it."
        ast_varro: Then you carry it further than I could. Tell her that the Third Legion held its post. Tell her that it was the wrong post.
      "Keep it. Say it aloud, when you can. A letter was the easy way."
        ast_varro: ... Yes. A soldier's judgement. I wrote it so that I should not have to say it. I shall keep it in my breastplate until I have the words by heart, and then I shall not need the paper.
        set ast_varro_keeps
    take vrs_letter_varro
    quest ast_apology_q 100
    give dusk_ward
    give seed_guard
    xp 800
  elif q.ast_apology_q == 10
    ast_varro: The Archive of Unsent Letters, far to the west. A general's hand, very upright. It will be among the ones that bite.
  else
    ast_varro: I hold my post. It is a lighter post than it was.

[quest ast_apology_q]
name = The Strategos's Apology
kind = side
region = The Verso
level = 33
stage 10 = Strategos Varro of Asterane wrote the Princess-Scribe an apology two thousand years ago and never sent it. It lies in the Archive of Unsent Letters, west of Lamptown. Bring it to him.

# ---------------------------------------------------------------- the palace and the Hall of Drafts

[npc ast_chamberlain]
name = Chamberlain Ammeline
sprite = char.ghost
face = face.folk.ghost.7
script:
  if !mari_joined
    ast_chamberlain: The stair to the Hall of Drafts is closed, by order of the Princess-Scribe, until the Princess-Scribe shall return. She has been a little while. I do not presume to estimate.
    ast_chamberlain: I regret that I must stand precisely here. It is nothing personal. I have stood precisely here since the Scraping, and one grows to fit a place.
  else
    ast_chamberlain: Serenity! The stair is open. I have stepped aside. I should like it noted that I have stepped aside; it is the first new thing I have done in two thousand years, and my knees were against it.
    ast_chamberlain: The Hall is not as you left it. Things have got in from below. Drafts that were abandoned. They are not courteous.

[npc ast_throne_page]
name = Page of the Empty Chair
sprite = char.ghost
face = face.folk.ghost.1
script:
  ast_throne_page: I attend the Empress's chair. The Empress was scraped at noon with her hand on her daughter's shoulder, and did not come through; some did not. The chair came through. One attends what one has.

[npc ast_archivist]
name = Keeper of Drafts
sprite = char.ghost
face = face.folk.ghost.0
script:
  ast_archivist: Below are the three great pages. The world as it was first written. The world as we were written. And a third sheet, blank when we hung it, which has since filled itself in. That one is yours. We have been reading you with interest.
  ast_archivist: You are a cautious draft. Death in the first line. One sees why. One still wishes they had asked us before deciding we were the mistake.

[script ast_rub_drafts]
script:
  * A pillar in the Hall of Drafts. The Asteraneans wrote on it; something later wrote over them, heavily, in a hand that presses through the stone. A rubbing separates the two.
  * The upper text, a list, scratched deep: "DRAFT 1: crude. DRAFT 2: vain. DRAFT 3: afraid. NEXT:" and then nothing. The stone after "NEXT:" has been worn smooth, as if by a thumb, going over and over it.
  if !ast_rub_drafts_done
    set ast_rub_drafts_done
    add vrs_rubbings 1
    xp 350

[script ast_drafts_scene]
script:
  if ast_truth_known
    end
  * The lowest hall. Three pages hang on the far wall, each the height of a tower, lit from behind by nothing.
  * The first is a world of giants and walking mountains, drawn in a hand like a hammer. It is scored across, once, with a single heavy line; and in the margin, small and exact, a note in a different hand.
  vrs_mari: That is the First Writing. The note is the Editor's. Read it; you will find you can. On this side, his hand is the only one that never fades.
  * "Cruel without knowing it. The strong eat the weak and none of them can say why. Recommend: begin again." It is signed with a small blank circle.
  vrs_mari: He argued for that scraping, and he was right, and it cost him to be right. He was their conscience. The one who read each draft to the end and said what was wrong with it.
  * The second page is Asterane: towers, avenues, a people with script on their hands, growing no older. It is scored across five times, in five different hands, ragged, in haste. One can see where a nib broke.
  * And in the margin, small and exact, the same sixth hand: "No fault found. Let it stand."
  if party saffi
    saffi: "Let it stand." That's a Stet. That's the FIRST Stet. The glyph we all learn in second year is ... it's his. It's the Editor's mark. We've been drawing the Sixth's signature on our homework.
  vrs_mari: We learned to read our own True Names, and to mend them. No age. No grief. The five looked at a people who would never need them and were afraid. Not for the world. For themselves.
  vrs_mari: They brought it to him, as they brought everything. And he read us to the end, and wrote: no fault found. And they took the knife to us anyway. And when he would not lift it, they bound him under the page, among the people they had scraped, so that he should not be able to say what they had done.
  * She says it without heat, as one recites the date of a battle.
  vrs_mari: That is the half the Reading did not show you. The gods erased Asterane. And one god said no.
  if party elowen
    elowen: And he has lain two thousand years among the erased, hearing them.
    vrs_mari: Every one. He cannot stop his ears; he was made to attend. I think that is what has spoiled him. Not malice. He has simply read too much grief with no power to correct it, and he has come to believe that the kindest page is a clean one.
  if party corwin
    corwin: A good officer, given a bad order, who wouldn't carry it out. And they broke him for it. And now he's the one whispering in Vael's ear. Hm. I'd like that to be less familiar.
  if party brakka
    brakka: "No fault found," signed and witnessed, and they overruled it without a hearing? That's not a judgement, that's a MUGGING. I want to see the minutes.
  if party nib
    nib: Nix was one of the five. Nib prays to Nix. Nib is going to have a word with Nix. Several words. Some of them short.
  choice
    "So the voice Vael hears ..."
      vrs_mari: Is a prisoner, talking in his sleep. Vael thinks he has a counsellor. He has an echo from under the floor. It tells him the world is flawed, because it is; and that a clean page would not weep, because it would not. It does not tell him to stop. It has forgotten that it once knew how.
    "And the Crown?"
      vrs_mari: I am coming to that. It is the part where I behave badly.
    "Where is he?"
      vrs_mari: Below. Below everything. Where I put the Crown.
  vrs_mari: The Senate made the Crown so that we might write ourselves past the reach of the knife. It was finished three days too late, and never worn. On the last night my mother the Empress put it in my hands. And I ran.
  vrs_mari: I took it down the stair that has no top, to the one place the five would never look, for shame. I laid it at the feet of the god they had buried. And I sealed the way with a single word, so that no reader could ever open it.
  vrs_mari: Then I did a thing we could do, in those days. I edited the word out of myself. I cannot be made to tell what I do not know.
  if party saffi
    saffi: You redacted your own memory. Deliberately. As a SECURITY MEASURE. That is the most reckless and the most elegant thing I have ever heard and I want it noted I'd have done the same.
  vrs_mari: But first I wrote it down. In a letter to my mother, to be opened when it was safe. I never sent it; by morning there was no one to send it to. And every letter that is written and not sent goes to one place.
  vrs_mari: The Archive of Unsent Letters. It lies a long way west of Lamptown, under the country you call the Tamsin Vale. My letter is there, with my hand on it. I shall know it. I do not at all wish to read it. We must go and fetch it nonetheless.
  set ast_truth_known
  if has vrs_maris_letter
    vrs_mari: ... You have it already. You went to the Archive before I had the courage to send you. I should be vexed. I find I am relieved. Then there is only the door.
    quest mq08 70
  else
    quest mq08 60
  xp 1200
  * The third page hangs beside the others: your own world, crowded, anxious, alive. Near the top edge the writing has begun to go white. As you watch, another line of it is not there.
