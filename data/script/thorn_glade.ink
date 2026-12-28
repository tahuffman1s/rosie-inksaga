# The Weeping Glade: its mourners, Mother Lacuna's patients, and the last jar. Writer: thorn.

[item thw_jar_hers]
name = Jar: "Mine"
kind = key
price = 0
desc = A small jar, warm from being carried next to someone for years. The label is worn nearly smooth: "Mine. Do not open. Do not open. Do not"

[item thw_shawl_pin]
name = Midwife's Pin
kind = charm
res = 6
hp = 30
resist = dusk
price = 0
desc = A plain brass shawl-pin, found in the earth by a new stone in the Weeping Glade. Resistance +6, HP +30, and it turns dusk magic.

[quest thw_hers]
name = Mine. Do Not Open.
kind = side
region = The Thornwald
level = 16
stage 10 = When Mother Lacuna fled, one small jar rolled out of her shawl: her own. Elder Yew, who keeps the stones in the Weeping Glade, has laid to rest a great many griefs. Ask him what is to be done with this one.

# ----------------------------------------------------------------------
# The keeper and the mourner
# ----------------------------------------------------------------------

[npc thw_yew]
name = Elder Yew
sprite = char.elder_m
face = face.folk.elder_m.0
script:
  if q.thw_hers == 10
    * Elder Yew takes the little jar and holds it up to the light, turning it, as a man might candle an egg.
    thw_yew: Hers. Yes. I thought she must have one. Nobody takes up that trade who has not first tried it on herself.
    if thw_larder_rub_done
      thw_yew: Hannah Lace, you say it was. Midwife, of Thorne by the Pale. Sixty-one children. I have never heard of Thorne. That tells me what became of it.
    else
      thw_yew: I do not know what name she had before "Mother". There will have been one. There was a person there once, before there was a hole.
    thw_yew: You may do one of two things with a grief nobody will claim. You may bury it, here, under a stone, and I will say over it whatever name we have, each evening, with the others. That is what the Glade is for. It will lie quiet.
    thw_yew: Or you may open it, and let it go where it belongs. But she is far away, and has spent years growing round the place where this was. It will not find her. It will find whoever is nearest that it knows.
    * He does not look across the grass to where a small girl in an apron is lining up empty jars by size. He is very careful not to.
    choice
      "Bury it. Let her have one stone, and one person to say her name."
        * Yew digs the place himself, with a trowel worn bright, between two stones so old that their names are only dents. He sets the jar in the earth with the stopper upward, "in case", and firms the turf with his palm.
        if thw_larder_rub_done
          thw_yew: Hannah Lace. Midwife. Sixty-one. She caught every one. There. It is said. I shall say it tomorrow.
        else
          thw_yew: A woman who could not carry it. There. It is said. It is not much of a name, but I have said worse over better.
        * When he stands, there is something in the turned earth that was not in the jar: a plain brass pin, such as fastens a shawl.
        thw_yew: That is the Glade's doing, not mine. It gives back, sometimes. Take it. I think it is thanks, from whoever she was.
        take thw_jar_hers
        add thw_jars_returned 1
        set thw_hers_buried
        give thw_shawl_pin
        xp 700
        quest thw_hers 100
      "Open it. The child should know where she came from."
        * Yew nods slowly, and hands you back the jar, and goes and stands behind the girl with one hand ready, as you would behind someone on a ladder.
        * You draw the stopper. The light does not rise. It goes low across the grass like ground-mist, straight to the child in the apron, and is gone into her.
        * Dilly puts down the jar she was holding. She puts it down very carefully.
        thw_dilly: It was white. Everything went white, from the top of the street, house and house and house. And Mother Hannah had me in her apron and she was running. She kept saying the names. All of them, in order, the way she caught us. She got to sixty and she had no breath, and I said the last one for her. I said "Dilly". I was two.
        thw_dilly: She used to cry at night. Then a gentleman came and she stopped. And whenever *I* cried she would say "come to Mother" and then I wasn't crying and I didn't know why I'd started.
        thw_dilly: I'm going to cry now. I think it's going to be a lot. Is that all right?
        thw_yew: It is the best place in the world for it, child. That is what it was built for. Come and sit by the stones. I shall teach you how it is done; there is an art to it.
        * Elder Yew looks back at you over the girl's head. It is not quite thanks. It is the look of a man who has been handed a heavy thing and finds that he wanted it.
        take thw_jar_hers
        add thw_jars_returned 1
        set thw_hers_opened
        give seed_life
        rep wardens 5
        xp 900
        quest thw_hers 100
      "I'll keep it a while yet."
        thw_yew: Do. But not long. A grief in a pocket is a poor traveller; it gets into everything.
    end
  if q.thw_hers == 100
    if thw_hers_opened
      thw_yew: Dilly has sixty-one stones to set. I told her that one stone would serve for a village. She said, "They weren't a village. They were Tam and Orla and Pip and." So: sixty-one. I am cutting them small.
    else
      thw_yew: Hannah's stone has moss on it already. The Glade is quick with the ones that came late.
    end
  if jars_smashed
    thw_yew: Listen to it. A whole glade of people who have remembered what they came here to forget. It is the worst sound I know. I have missed it more than I can say.
    thw_yew: I have work, now. A year of mourning, all come due in a week. I shall need more stones.
  elif jars_kept
    thw_yew: She is gone and they are still smiling. So. You left the jars. I will not say that you were wrong. I have kept these stones for five hundred years, and I have wished, at one grave or another, that I could put it down.
    thw_yew: But I shall tell you what I see from here. They sit by a mourning pool, and do not know why they came, and cannot leave, because the reason for leaving is in a jar too. That is not peace. That is a waiting-room.
  else
    thw_yew: I am the keeper of the stones. Nine hundred and four names. I say them over, each evening, beginning at the gate. It takes until the moon is up.
    thw_yew: The healer has offered three times to take them from me. "All that sorrow, duck, at your age." I said that I would sooner give her my hands. She laughed, and patted my arm, and I counted my names afterward, twice.
    if party elowen
      elowen: Elder. My grandmother's stone. Is it said still?
      thw_yew: Ashbough the elder, eleventh from the gate, "who never once agreed with anyone". Every evening. I do the voice.

[npc thw_mourner]
name = A Mourner
sprite = char.sylvar_m
face = face.folk.sylvar_m.2
script:
  * A Sylvar man kneels at the edge of a patch of white ground between two stones. He has flowers in his hand and nowhere to put them.
  thw_mourner: There was a stone here. I am certain. I have come to it every year at leaf-fall for a century; my knees know the way. And I have the grief. Here. Whole.
  thw_mourner: I have not the name. I do not know who I am grieving. I do not know if it was wife, or brother, or child. Only the size of it.
  choice
    "Then say that. The sign says: if you've forgotten the name, say that."
      thw_mourner: "I have forgotten your name. I have not forgotten you." ... Yes. That can be said. That is true, and so it can be said here.
    "The healer would take that off you in a moment."
      thw_mourner: I know. I have stood at her door. But it is all I have left of them, whoever they were. If I give her the grief there is nothing to show that they lived at all.
    "I'm sorry."
      thw_mourner: Thank you. It helps, strangely, to have it witnessed by someone who can remember having seen me here.

[script thw_well_rub]
script:
  * You rub the old stone of the well-head. Letters rise, cut by many hands over many years, one line under another like the script on an arm:
  * "DRINK AND SAY THE NAME." "I DRANK AND SAID IT." "I DRANK AND COULD NOT; MY SISTER SAID IT FOR ME." "SAID." "SAID." "SAID, AND WILL COME AGAIN."
  * And at the bottom, fresh, in a round kindly hand: "Or come inside for a nice cup of tea and never mind."
  if !thw_well_done
    set thw_well_done
    give well_water 3
    xp 200

# ----------------------------------------------------------------------
# The patients
# ----------------------------------------------------------------------

[npc thw_dilly]
name = Dilly
sprite = char.child_f
face = face.folk.child_f.1
script:
  if thw_hers_opened
    thw_dilly: Tam. Orla. Pip. Little Wat. Big Wat. Sedge-Anne. I'm up to thirty-four. Elder Yew says I needn't do them all in a day. I said Mother Hannah did them all in one run with me under her arm, so.
  elif q.mq02 >= 70 and jars_smashed
    thw_dilly: Everybody's crying. I'm not. I haven't got one to cry about. I looked on all the shelves, before they broke, and there wasn't one that said Dilly. Mother kept mine somewhere else, I think. In her shawl.
    thw_dilly: Elder Yew says I can stop with him. He says the stones need dusting. They don't. He's being kind in a sideways way.
  elif q.mq02 >= 70
    thw_dilly: Mother's gone out and she didn't say when she'd be back. I've done the jars by size and then by colour. I'm going to do them by how sad they hum next.
    thw_dilly: Elder Yew brought me soup. He says I can stop with him till she comes. He doesn't think she's coming. He says it with his eyebrows.
  else
    thw_dilly: Hallo! I'm Dilly. I do the jars. Empty ones go here, in the sun, so they're warm for when Mother needs one. Full ones go down the cellar and I'm not to shake them.
    thw_dilly: I've been with Mother always. Before that I don't know. If I ever get a sad feeling she says "come to Mother" and then it's gone. I must have had ever so many. I never remember a single one!
    if party corwin
      corwin: ... How old are you, girl?
      thw_dilly: I don't know! Isn't that funny?
      corwin: No.

[npc thw_patient_dara]
name = Dara
sprite = char.sylvar_f
face = face.folk.sylvar_f.1
script:
  if jars_smashed
    thw_patient_dara: Her name was Elian. She lived four days. That was two hundred years ago, and I gave it to the healer in the spring, because I was tired, only because I was tired.
    thw_patient_dara: Four days. It is the smallest thing on my whole arm, and the only line I ever read twice. I am going to sit here until I have said her name four hundred times. I am at ninety. Do not wait.
  else
    thw_patient_dara: Isn't it restful? I came for something. A small thing, I believe; a few days out of a long life. The healer said, "Such a little one. Shall we?" And I said yes, and now I sit, and the phlox is out.
    thw_patient_dara: Sometimes my arms feel as if they ought to be holding something. I expect that it is the weather.

[npc thw_patient_ivo]
name = Ivo
sprite = char.guard
face = face.folk.guard.0
script:
  if jars_smashed
    thw_patient_ivo: Greywatch. I was on the north wall when the grey came over it. I watched my sergeant forget how to hold a spear, and then forget what a spear was, and then I ran. I ran until there were trees.
    thw_patient_ivo: I've got it all back. Every yard of that wall. And I'll tell you something: I'm glad. A man ought to know what he ran from. Else how does he know when to stop?
    if party corwin
      corwin: Soldier. Ser Corwin Hale. I was at Greywatch a month gone. There's nothing on that wall now that you could have saved. I looked.
      thw_patient_ivo: ... Commander Hale? They said you'd quit. They said you were drunk in Brindleford.
      corwin: I was. I've had worse. I've had worse this week. When you can walk, the Princess needs men who know what the grey looks like. Tell her I sent you. Tell her I said you ran the right way.
  elif jars_kept
    thw_patient_ivo: Morning! Or evening. I was a soldier, I think; I've the boots for it. Don't know whose. Don't know where. Lovely pool, this.
    if party corwin
      corwin: That's a Greywatch tabard under the blanket. He was on the wall. ... Leave him. It's what we decided. Aumra help me, I half envy him, and that's exactly why I don't trust it.
  else
    thw_patient_ivo: Morning! I've the boots of a soldier and the hands of a soldier and not the least notion what I did with either. The lady says that's the best kind of soldier to be.

[npc thw_patient_hesk]
name = Hesk
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.0
script:
  if jars_smashed
    thw_patient_hesk: I was of the first patrol the captain sent to bring these people home. I sat down to ask the healer one question, and she gave me tea. I have been on this bench two months. *Two months*, with my bow under the bench.
    thw_patient_hesk: I am going back to the Post. I shall make my report. It will be short and I shall not enjoy it.
  else
    thw_patient_hesk: I came here on some errand. I had a bow, I think; one feels the want of it in the shoulder. The healer says that errands are a great cause of unhappiness. She may be right. I have not had one in weeks and I have never felt so well.
    if party elowen
      elowen: Hesk. First patrol. You came to bring them home.
      thw_patient_hesk: Did I? How officious of me. They seem quite comfortable.

[npc thw_patient_lune]
name = Mistress Lune
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if jars_smashed
    thw_patient_lune: You're the one that broke the jars.
    thw_patient_lune: I walked here from Brindleford in the winter with two cracked ribs. Twenty years married. She took him out of my head, all twenty, and I had ten weeks by this pool of not flinching when a door went. Ten weeks. And you've put him back.
    choice
      "I'm sorry. I didn't know what was in yours."
        thw_patient_lune: No. You didn't. You thought it was all dead children and lost battles; the noble griefs. Some of us just wanted a bad man gone.
        thw_patient_lune: ... I'll not go back to him. I know that much now, and I didn't before she took it; I had to have him out to see the shape of the hole. So there. That's something. But don't expect thanks.
      "He's still out there, and now you know to keep clear of him. Blank, you'd have walked home."
        thw_patient_lune: I'd thought of that. I'd thought of that every one of those ten weeks, somewhere down under the smiling. Wondering why my feet didn't want to go south.
        thw_patient_lune: All right. You may be right. I still liked it better not knowing. Both of those can be so.
      "Everyone got theirs back. I couldn't pick and choose."
        thw_patient_lune: She could. That was the whole of her wickedness, and the whole of her use.
  elif jars_kept
    thw_patient_lune: I don't know you, do I? No. I don't know anyone. It's lovely. I came from the south, I think, and I shan't go back; something in my feet says not to. I'm going to ask the old stone-keeper if he wants a housekeeper.
    thw_patient_lune: I've a notion that I used to flinch at doors. Fancy.
  else
    thw_patient_lune: Good day! Don't mind me. I'm only sitting. I've not sat still in twenty years, the healer says, and I'm to practise.

# ----------------------------------------------------------------------
# The thorn-nook
# ----------------------------------------------------------------------

[npc thw_briar_nest]
name = The Thorn-Nook
sprite = char.sylvar_warden
face = face.folk.sylvar_warden.2
script:
  * The briars here have grown into a bower, roofed and walled. Inside, in the green dark, three shapes hang upright in the thorns like sleepers in hammocks: Thornwardens, their brooches dull, their faces peaceful, roots grown in at wrist and ankle.
  * Something moves behind them. It is crowned with thorns, and it has been keeping them, as a spider keeps flies, or as a gardener keeps cuttings.
  if party elowen
    elowen: The autumn watch. Bren, Oriel and Hask. They are breathing. She has not fed on them. She has *planted* them.
    elowen: Briar Mother! Those are not yours to grow. Give them up.
    * The crowned head turns. The whole bower turns with it.
  choice
    "Cut them out of there."
      battle briar_mother thornling thornling noflee
      * The Briar Mother comes apart in a rattle of dry cane. All through the bower the thorns loosen, sighing, and the three wardens slide down into the leaf-mould, asleep, as people are asleep who will shortly be very hungry.
      if party elowen
        elowen: Briar-sleep. They will wake in a day, or a season. They will be told that Tamsel ran, and then they will be told that it was Tamsel who sent for them. I should like to hear what Oriel says. She has a tongue like a flaying knife.
      * You unpin their three brooches, to show the captain, and fasten the wardens' cloaks about them.
      give thw_patrol_tokens
      set thw_briar_done
      quest thw_patrol 30
      xp 700
    "Not yet. We're not ready for that."
      * You back out of the nook. The briars close the way behind you, without hurry.
