# The Oasis of Tamar: its people and its two quests.
# Owner: the Qasreth writer. Prefixes tmr_ zah_ slt_ qas_.

[npc tmr_clerk]
name = Tariq, Clerk of Customs
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if has_writ and !tmr_clerk_met
    set tmr_clerk_met
    tmr_clerk: Halt. Form of Entry. No? Then a Form of Application for a Form of Entry, which I can issue on presentation of a Form of Entry.
    choice
      "Will a Royal Writ of Caldermark do?"
        tmr_clerk: A... (He takes it. He reads it. He reads the seal. He sits down slowly.) This opens every border in Aumeren. There is no box for it. It is larger than my whole form.
      "You've been in the sun a while, haven't you."
        tmr_clerk: Eleven years. It is a responsible post. (He sees the Writ in your hand.) What is that? Is that a seal? Is that a ROYAL seal?
      "Stamp something and let us through."
        tmr_clerk: One does not "stamp something". One stamps the correct thing. What is that you are holding?
    tmr_clerk: I shall enter you as "Miscellaneous, Exalted". Welcome to the Sunscript Dominion. Do not drink from the pool. Zahirat is two days south-east by the caravan road. Next.
    * There is nobody next.
  elif !has_writ
    tmr_clerk: Form of Entry? No. Then you may rest at the oasis, buy at the oasis, and be told at every door south of here to go back to the oasis. The Dominion is not closed. It is merely thorough.
  elif tmr_wells_truth
    tmr_clerk: Since the Warden's announcement I have had to create a new form: "Declaration of Shovels". Everyone is digging. I approve. It is very countable.
  elif q.mq04 >= 100
    tmr_clerk: I have you in the book as "Miscellaneous, Exalted". I am told you should now be "Friend of the Calligarch". I have applied for the box. It is pending.
  else
    tmr_clerk: "Miscellaneous, Exalted." I have underlined it. Nobody at head office will believe me.

[npc tmr_guard]
name = Dominion Spearman
sprite = char.qasrethi_guard
face = face.folk.qasrethi_guard.3
script:
  if q.mq04 == 70 or q.mq04 == 75
    tmr_guard: Smoke in the south-east since yesterday. Too big for a caravan. I've sent a rider. I've a bad feeling and no form to put it on.
  elif library_burned
    tmr_guard: The Library. I never went. I always meant to. It was the sort of place you assumed would wait.
  else
    tmr_guard: Road south-east to Zahirat. Keep to it. Off the road it's scorpions the size of dogs and raiders in jackal masks, and the sand devils, which we don't discuss.
    tmr_guard: North's Caldermark. Green, I'm told. Rains for no reason. Can't picture it.

[npc tmr_ostler]
name = Yasmin the ostler
sprite = char.farmer
face = face.folk.farmer.7
script:
  if q.tmr_wells == 100
    tmr_ostler: Forty mules watered and gone. The yard's quiet. I miss the noise and I don't miss the smell, and that's my whole report.
  else
    tmr_ostler: Forty mules of Idris Bey's in my yard, drinking by the dipper because the Warden won't open the sluice. A mule knows when it's being rationed. They've started looking at me.

[npc tmr_waterboy]
name = Navid
sprite = char.child_m
face = face.folk.child_m.2
move = wander
script:
  if tmr_wells_truth
    tmr_waterboy: We're digging by the grove! The lizard man walked round and round with his eyes shut and then said HERE and it was damp at two spades! I've got my own spade. It's a spoon.
  else
    tmr_waterboy: I'm a dipper-boy. One dipper a person, two for a mule. If you want three you have to cry. I don't make the rules. I just know them.

[npc tmr_washer]
name = Mahsa
sprite = char.villager_f
face = face.folk.villager_f.0
script:
  if tmr_wells_truth
    tmr_washer: She stood up at the pool and read out the true levels, three years of them. You could have heard a date drop. Then old Samira said, "Well, I knew that, the washing's been taking twice as long," and everybody laughed, and that was the panic.
  elif q.tmr_wells == 100
    tmr_washer: The caravan's gone and the Warden's opened half a sluice. She's looking better. She was getting to be all eyes.
  else
    tmr_washer: See the stone step at the pool's edge? I've washed on that step twenty years. This spring I have to kneel a step lower. The Warden's ledger says the level's the same. I don't argue with a ledger. I just kneel lower.

[npc tmr_serrak]
name = Kessh, water-finder
sprite = char.serrak
face = face.folk.serrak.4
script:
  if tmr_wells_truth
    tmr_serrak: The water walked east. Under the palms. I said so, when asked. Nobody asked before. Softskins write to water. They do not listen for it.
  elif q.tmr_wells >= 10 and q.tmr_wells < 100
    tmr_serrak: You went to the old well. Dry. White at the bottom. Yes.
    tmr_serrak: Water does not die. It walks. This spring has walked. I could find where. The Warden will not ask. The Dominion does not ask lizards. It issues them permits.
    set tmr_serrak_met
  else
    tmr_serrak: I trade glass for dates. I sit by the pool. I listen to it. It is quieter than last year.
    set tmr_serrak_met

[npc tmr_dog]
name = A yellow dog
sprite = char.dog
face = face.folk.dog.2
script:
  * The dog lies with its nose an inch from a square of ground that is not sand, nor anything: white, flat, with a frayed edge. A palm should stand here; the row has a gap like a missing tooth.
  * It does not look at you. Its tail moves once, the way a tail moves for someone it is still expecting.
  if party elowen
    elowen: A tree stood there. I cannot tell you its kind, or its age. I can only tell you that the ones beside it lean toward the gap, as kin do at a table.

[npc tmr_samira]
name = Samira the date-grower
sprite = char.elder_f
face = face.folk.elder_f.1
script:
  if tmr_wells_truth
    tmr_samira: They're digging at the end of my rows and I've told them: one root cut and I take the spade to the digger. But it's damp there. I felt it. Forty-one palms will drink this summer.
    tmr_samira: Forty-two. I keep saying forty-one. The deed says forty-two. I've stopped arguing with my own mouth.
  else
    tmr_samira: Forty-one palms. I count them every morning, north to south. The deed says forty-two. My father planted them, and he could count.
    tmr_samira: And that dog. It isn't mine. It lies at the gap in the third row, day and night. I've begun leaving it water. I don't know why I should feel I owe it.
    choice
      "Whose dog is it?"
        tmr_samira: Nobody's. I asked all round. It sleeps at my door as if it had always slept there. I've two bowls in the house, and only ever had the one cat.
      "What was in the gap?"
        tmr_samira: A palm, you'd think. But if I'd lost a palm I'd know it. I know every one of them by its lean. (She looks at the gap for some time.) I'd know it.
      "I'm sorry."
        tmr_samira: For what? Nothing's happened. That's what's so tiring about it.

[script tmr_rub_chair]
script:
  * A table with one stool pulled out and one pushed in. Two bowls on the shelf. A man's sandals by the door, grey with dust, in a house where a woman lives alone. You rub the lintel, where the wood is pale.
  * Notches, such as one cuts to mark a child's height. Beside the lowest, in grey ghost-letters: "Daryush, 3 summers." Beside the highest: "Daryush, taller than his mother, and insufferable about it."
  * There are forty-one palms in the grove. A boy is given a palm when he is born.
  if !tmr_chair_seen
    set tmr_chair_seen
    xp 100
    if party corwin
      corwin: She had a son. And she's out there counting trees and coming up one short. ...Come away. If we tell her she'll only look at us.

[npc tmr_idris]
name = Idris Bey, caravan-master
sprite = char.merchant
face = face.folk.merchant.2
script:
  if q.tmr_wells == 0
    tmr_idris: Forty mules. Eleven tons of paper and salt for Zahirat. And I sit. Do you know why I sit? Because a woman with a brass dipper says the allotment for a caravan of forty "cannot at present be released".
    tmr_idris: She says the old well in the corner is fouled, something nesting in it, and until it's cleared the pool can't spare me. So clear it, I said. She said she'd requisitioned a clearing party. In the spring.
    tmr_idris: You've the look of a clearing party. South-east corner, past my tent. Fifty in gold if I can water my beasts by tomorrow.
    choice
      "We'll look at your well."
        tmr_idris: Not MY well. If it were my well it would work.
        quest tmr_wells 10
      "Fifty. And what's in the well?"
        tmr_idris: If I knew that, I'd be charging admission. Serpents, the guide says. He won't go near. Eighty, then, you thief.
        set tmr_idris_80
        quest tmr_wells 10
      "Not our trade."
        tmr_idris: Nor mine, sitting. And yet here I sit.
  elif q.tmr_wells == 10
    tmr_idris: South-east corner. You can't miss it; it's the only thing in Tamar that nobody's counting.
  elif q.tmr_wells == 20
    tmr_idris: Dry? Not fouled, dry? Then what in Aumra's name has she been... Go and ask her. I'd go myself, but I'd shout, and she writes down people who shout.
  elif tmr_wells_truth
    tmr_idris: I was all for leaving and never routing through this place again. A dry oasis is a grave with palms. Then they started digging, and my drovers took off their coats and joined in, and I found I'd lent them the mules.
    tmr_idris: We leave tomorrow. I'll be back in the autumn. Somebody has to see if it worked.
  elif q.tmr_wells == 100
    tmr_idris: Half an allotment. HALF. "The well was cleared and the pool can now spare a part." I'll make Zahirat with the mules' tongues hanging out. Still, it's moving. Here's your gold. I don't say thank you; I say paid.
  else
    tmr_idris: Paper and salt. The Dominion runs on both, and I carry them. Slowly.

[npc tmr_mule]
name = A mule
sprite = char.horse
face = face.folk.horse.1
script:
  * The mule looks at you, then at the pool, then at you. It has plainly worked out the arithmetic of the dippers and does not care for the answer.

[npc tmr_drover]
name = Bijan the drover
sprite = char.villager_m
face = face.folk.villager_m.3
script:
  if q.mq04 >= 80 and library_burned
    tmr_drover: We were carrying paper to the Library. Eleven tons, blank. Got there to find they needed every sheet. Never had a load so wanted. Never wanted less to be right about one.
  elif q.tmr_wells == 100
    tmr_drover: Moving at last. I'd started to grow roots. Another week and the Warden would have counted me as a palm.
  else
    tmr_drover: Nine days sat here. I've played every man in the caravan at stones and now none of us has any money, we've just passed the same six coins round.

[npc tmr_girl]
name = Laleh-jan
sprite = char.child_f
face = face.folk.child_f.0
script:
  tmr_girl: I know a secret about the pool. If you look in it at noon you can see the sky, but if you look at night there's a different sky. It's got more towers.
  if party saffi
    saffi: That's refraction. And imagination. ...How many towers?
    tmr_girl: Lots. They're upside down. They look sad.

[npc tmr_innkeeper]
name = Zeynab of the Third Cup
sprite = char.innkeeper
face = face.folk.innkeeper.6
script:
  if library_burned
    tmr_innkeeper: Every caravan through here this month has been carrying books. Out of cellars, out of chests. People sending home what they borrowed. I never knew there was so much reading in the desert. Ten for the night.
  else
    tmr_innkeeper: The Third Cup. First cup for thirst, second for pleasure, third goes on the slate. Ten for a bed, and the sand's been beaten out of it this week.
  choice
    "A bed."
      inn 10
    "What's the talk?"
      if q.mq04 < 30
        tmr_innkeeper: Zahirat talk. The Library's got a wasting sickness and the Calligarch's got a new physician, pale as a candle. The caravan men say he looked at their mules and the mules went quiet.
      elif tmr_wells_truth
        tmr_innkeeper: They're digging, and I'm feeding the diggers. First time in my life the whole oasis has sat down at one table. Costs me a fortune. I'd not have missed it.
      else
        tmr_innkeeper: Water. Here it's always water. The pool's low, whatever the ledger says, and my washing-up knows it.
    "Nothing."

[npc tmr_scholar]
name = Bahram
sprite = char.elder_m
face = face.folk.elder_m.4
script:
  if q.tmr_overdue == 0
    tmr_scholar: You are going to Zahirat. Everyone who sits at that table is going to Zahirat. I have watched them for forty years and never once had the courage to ask.
    tmr_scholar: I was a student there. I borrowed a book. "On the Proper Margins of Rivers." It was due at the end of term. I meant to finish it. Then my father fell ill, and I came home to the dates, and the term ended.
    tmr_scholar: That was forty years ago last spring. Do you know what the Library charges, by the day? I worked it out once, at twenty years. I had to lie down. I have not worked it out since.
    choice
      "Give it here. I'll take it back for you."
        tmr_scholar: You would? You would walk up to that desk? (He produces it from inside his robe; it has plainly never been further from him than that.) The Office of Overdue Accounts. Do not give them my name. ...No. Give them my name. I am too old to be chased.
        give tmr_overdue_book
        quest tmr_overdue 10
      "Forty years. Did you ever finish it?"
        tmr_scholar: Eleven times. It is very dry. I am extremely fond of it. Will you take it?
        give tmr_overdue_book
        quest tmr_overdue 10
      "You should take it yourself."
        tmr_scholar: I should. I have known that every day for forty years. It has not once helped.
  elif q.tmr_overdue == 30
    tmr_scholar: Well? What is the sum? Tell me quickly, and then pour me the third cup.
    choice
      "The fine is commuted. They want you to come and read it aloud."
        tmr_scholar: To... read it? To the copyists? Stack Nine is gone? And mine is the... (He takes off his spectacles. He puts them back on.) I kept it because I was a coward. And because I was a coward, it lived.
        tmr_scholar: I shall go. I shall go with the next caravan. I shall walk in at the front door. I have a river-margin joke on page ninety that I have been waiting forty years to read to someone.
      "You owed more than the value of Saltreach. Now you owe one afternoon."
        tmr_scholar: (He laughs until Zeynab comes to see what is wrong.) One afternoon! I have had the Dominion's largest debt and never knew it. I ought to have been insufferable.
    give seed_wit
    gold 200
    xp 300
    rep calligarchy 3
    quest tmr_overdue 100
  elif q.tmr_overdue == 100 and tmr_book_sold
    tmr_scholar: Sold. To a collector. ...Then it will not be fined, and it will not be read. I suppose I am free. I had thought it would feel different from this.
  elif q.tmr_overdue == 100 and library_burned
    tmr_scholar: I read it to the copyists, all of it, the week before the fire. Three of them had fair copies done. One copy was out on loan when the Library burned. A borrowed book. You see how it goes on.
  elif q.tmr_overdue == 100
    tmr_scholar: I read it to them. Four afternoons. They laughed at page ninety. An entire room of copyists laughed at a joke about a river-margin. I may now die, though I should prefer not to.
  else
    tmr_scholar: You have it safe? Keep it dry. I know there is no rain. Keep it dry.

[npc tmr_merchant]
name = Gorgin, a paper-factor
sprite = char.merchant
face = face.folk.merchant.2
script:
  if library_burned
    tmr_merchant: I sell blank paper. I have never had such a year, and I would give every dirham of it back. You don't want to get rich that way. It gets into the bread.
  else
    tmr_merchant: Paper to Zahirat, by the ton. The Library copies itself every hundred years; did you know? The whole thing, shelf by shelf, before the old ink goes. Lately they've doubled the order. They're copying faster than they can read. Something's chasing them.

[npc tmr_storekeeper]
name = Farouk
sprite = char.merchant
face = face.folk.merchant.2
script:
  tmr_storekeeper: Farouk's. Exact change only. I do not give change; change is how errors get in. If you have a ten and the price is eight, you will find you also need a lozenge.
  if party brakka
    brakka: A shopkeeper who won't round. I could weep. Uncle would adopt him.
  shop tmr_general

[npc tmr_priest]
name = Brother Jalal
sprite = char.monk
face = face.folk.monk.1
script:
  if library_burned
    tmr_priest: I light a lamp for the Library each dusk. Someone asked me what use a lamp is to a thing already burned. I said: it's not for the Library. It's for the people who have to walk past where it was.
  else
    tmr_priest: A wayside shrine. Aumra's eye is open on travellers. Leave a prayer or a coin; she reads the first, and I count the second.
    tmr_priest: You have come from the north. Is it true, what the drovers say? That there are places gone white, and people who cannot say what stood there? We have a patch in the date grove. A dog guards it. I bless the dog; I do not know what else to bless.
  choice
    "A blessing for the road."
      heal
      tmr_priest: Go seen.
    "Not today."

[npc tmr_rafiq]
name = Rafiq the guide
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.1
script:
  if tmr_wells_truth
    tmr_rafiq: I'm staying on a season. Idris can find another guide. I was born here. If Tamar's going to dig for its life, I'd like to have held a spade.
  elif q.tmr_wells >= 20
    tmr_rafiq: White at the bottom. I knew it. I didn't want to know it, and I knew it. A well doesn't go dry and clean like that. Wells go dry dirty.
  else
    tmr_rafiq: I'm the guide. I've taken Idris's caravan across thirty times. I won't go near that well and I won't take forty mules into the deep road on half-water, and he can dock me for it.
    tmr_rafiq: Something's wrong with this oasis. The pool's sunk a hand and the ledger says it hasn't. When the water and the paper disagree in Qasreth, we're taught to believe the paper. I've a guide's objection to that. Paper's never had to drink.

# ---------------------------------------------------------------- The Third Well

[script tmr_well_scene]
script:
  * The old well. The coping is worn into scallops by a thousand years of rope. No bucket, now; and from the shaft, a dry rustling and a faint cold light.
  * Glass serpents: a nest of them, coiled on the ledges, and a scorpion the size of a calf that has been living on what the serpents leave.
  battle glass_serpent glass_serpent dune_scorpion
  if won
    * You drop a stone down the cleared shaft and count. No splash. A small flat sound, like a stone landing on paper.
    * You lower a lamp. There is no water and no mud. The bottom of the well is white: not salt, not chalk. White like a place where the picture has been rubbed out, and its frayed edge has begun to climb the stones.
    if party saffi
      saffi: That's not fouled. That's blanked. There was a spring here and now there's... not even a dry spring. There's a where-a-spring-was.
      saffi: Fouled wells can be cleared. That's why she said fouled.
    if party corwin
      corwin: Serpents didn't dry this. They only moved in after. The Warden will have looked down here before us. I'd like to hear what she wrote in her book that night.
    xp 250
    quest tmr_wells 20
  else
    * You fall back from the coping. The rustling settles. The well will keep.

[script tmr_rub_well]
script:
  * A boulder by the old well, sand-scoured. You rub where a hand might rest while drawing water, and grey letters come through, in the tall script that is older than Qasreth.
  * "THE WATER HERE IS A GIFT AND NOT A RIGHT. COUNT IT, THAT ALL MAY SHARE. BUT DO NOT MISTAKE THE COUNTING FOR THE WATER."
  if !tmr_well_rubbed
    set tmr_well_rubbed
    xp 100

[script tmr_rub_ledger]
script:
  * A second ledger, kept in the small back room, under a prayer-rug. The public one in the front hall has three years of level entries in a firm hand: all the same figure. You rub the cover of this one, where a thumb has worn it.
  * No ghost-text. Only the oil of one woman's hand, night after night, and inside, the true figures: the pool a finger lower each month, the old well failing, then a single line: "East spring: gone. Not dry. GONE. I looked down and could not remember what I was looking for."
  * And below, smaller: "If I write this in the front book, Tamar empties in a week. If Tamar empties, the Dominion strikes it from the caravan maps. I have seen what happens to places that are struck from maps."
  if !tmr_ledger_seen
    set tmr_ledger_seen
    xp 100

[npc tmr_halima]
name = Water-Warden Halima
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.2
script:
  if q.tmr_wells == 20
    tmr_halima: You have been down the old well. Yes. I see it on you. People come up from that well looking as if they had forgotten a word.
    tmr_halima: Sit. I am too tired to be lied to and I find I am too tired to lie.
    tmr_halima: The east spring went in my second year as Warden. Not dry. Erased. Since then the pool has been living on the west spring alone, and the west spring is not enough, and I have written "level: unchanged" in the public ledger thirty-four times.
    tmr_halima: If I write the truth, Tamar empties. An oasis is a promise: that there will be water when you arrive. Break it once, and the caravans route round you, and the Bureau strikes you from the maps, and a place that is on no map and in no one's plans... You have seen the patch in the grove. You know where that road ends.
    choice
      "Tell them. They already know; they've been kneeling a step lower all spring."
        tmr_halima: ...Mahsa. At the washing-step. Yes. (She closes her eyes.) I have been so busy keeping them from the truth that I never noticed they had it. I was the only one in Tamar who believed my ledger.
        if tmr_serrak_met
          tmr_halima: And the Serrak says the water has only walked. That he could find it. I never asked. Three years, and it did not cross my mind that a thing could be asked instead of recorded.
        tmr_halima: Very well. I shall stand at the pool at noon and read out the true book. All of it. If they run, they run knowing. If they stay, we dig.
        set tmr_wells_truth
        give tmr_water_token
        gold 120
        xp 350
        rep calligarchy 3
        quest tmr_wells 100
        * They do not run. It turns out that people who have been quietly kneeling a step lower for a season are mostly relieved to be told why.
      "Keep your secret. But ask the Serrak where the water went." if tmr_serrak_met
        tmr_halima: Ask the... The Dominion does not consult. It surveys. (A long breath.) And the survey has found nothing for three years, and a lizard by the pool has known all along. Very well. Quietly. Tonight.
        tmr_halima: I shall release Idris his allotment and call the well "cleared". If the Serrak finds water, I shall write that the level has risen, and for once it will be true. You are asking me to lie for one more week. I can do a week. I have done three years.
        set tmr_wells_truth
        set tmr_wells_quiet
        give tmr_water_token
        gold 100
        xp 300
        quest tmr_wells 100
      "It's your oasis. I'll tell Idris the well is cleared."
        tmr_halima: You would do that? ...Then I can release him half. The half I do not have, I shall find by cutting the grove's share, and Samira will come and shout at me, and I shall write "level: unchanged".
        tmr_halima: Take this for your silence. I do not like the word. I have not been able to afford a better one.
        gold 200
        xp 200
        quest tmr_wells 100
    if tmr_idris_80
      gold 80
    else
      gold 50
    * Idris Bey's purse, as promised, is waiting at his tent: he pays what he owes, and counts it out twice.
  elif tmr_wells_truth and !tmr_wells_quiet
    tmr_halima: I read out the true book. Thirty-four false entries, aloud, with the whole oasis listening. When I finished, the dipper-boy asked if he should go on using the same dipper. I said yes. He seemed satisfied. I had been dreading that question for three years and it was the only one.
    tmr_halima: We struck damp sand by the grove on the second day. I have entered it. In ink.
  elif tmr_wells_quiet
    tmr_halima: Kessh walked the grove with his eyes shut and stopped at the gap in Samira's third row. We dig there at night. It is damp. I have written "level: rising" and my hand did not shake.
  elif q.tmr_wells == 100
    tmr_halima: "Level: unchanged." Thirty-five, now. You kept your word. I almost wish you had not; I should have had someone else to blame.
  elif q.tmr_wells == 10
    tmr_halima: The old well is fouled. It is in the ledger. If Idris Bey has sent you to dispute the ledger, the forms are in Zahirat.
  else
    tmr_halima: Water-Warden of Tamar. Every dipper drawn from the pool is entered in this book, and has been for nine hundred years. One dipper a head, two for a beast. Do not ask for three. Children cry, and I enter the crying.
    tmr_halima: You are bound for Zahirat? Then you will see the grant: the first Calligarch's own hand, giving Tamar its water "while the spring runs". I have always thought that a comfortable phrase. Lately I read it differently.
