# Quire 7, The Candle Gutters: the cellar, the Under-Calder, the bridge, the well.

[script fal_shelter_enter]
script:
  if !fal_shelter_seen
    set fal_shelter_seen
    scene here fal_rosalind 9,12
    * The cellar of the Gutter Lamp. Sixty people are sitting close together. Nobody is talking.
    scene walk fal_rosalind 9,6
    * There is no room to kneel, so a man takes off his hat. Then everyone does.
    fal_rosalind: Put those back on, it's cold. Who's keeping count? ... You, the bell-ringer? Good. Write down every name twice, and give one copy to somebody else. Then we'll know if anyone is erased.
    fal_rosalind: {wren}. The sewer door is behind the big barrel. When you're ready, we'll go down, and these people will follow in groups of ten. Take the time you need first.
    quest mq07 60

[npc fal_hob]
name = Hob Gutteridge
sprite = char.innkeeper
face = face.folk.innkeeper.2
script:
  if q.fal_candle == 30 and has fal_second_candle
    fal_hob: What's in the ... Aumra's eye. That's a coronation candle! You can't burn that. They'd lock you up in the Keep for it.
    fal_hob: ... But there's no Keep now, is there? And there's sixty people down here in the dark.
    * Hob takes off his hat. He stands the Second Candle in the middle of the floor, where everyone can see it, and lights it.
    take fal_second_candle
    quest fal_candle 100
    set fal_candle_cellar
    scene wait 4
    * At the back, somebody begins to cry quietly.
    rep marginals 5
    give lucky_coin
    xp 500
    fal_hob: Thank you. ...I ought to wash a few cups.
    end
  fal_hob: Hob Gutteridge. This is the Gutter Lamp. We've the worst ale in the Low Wards, but we've still got a cellar.
  choice
    "Can we rest here?"
      fal_hob: Aye, and it's free. Don't tell anyone I said that.
      inn 0
    "I'd like to change who walks with me."
      party
    "How is this place still standing?"
      fal_hob: Ask Maud. She came down three days ago and chalked something over the door. She said, "Don't wash that off, Hob." I never wash anything.
    "Nothing."
  if fal_candle_cellar
    fal_hob: It's still burning, see? And it hasn't got any shorter. I don't know why.

[npc fal_sutler]
name = Sutler Venn
sprite = char.merchant
face = face.folk.merchant.3
script:
  fal_sutler: I carried down all I could, and I'm selling it. Don't look at me like that. It's CHEAP, and the money goes to Hob to buy bread for everyone.
  shop fal_sutler_shop

[npc fal_maud_cellar]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if q.fal_nephews == 0
    fal_maud_cellar: There you are. Sit down, if you can find room.
    fal_maud_cellar: At dusk I sent three of my nephews into the Under-Calder. They were to chalk the way to the Old Bridge, with a white arrow at every fork. They should have been back long ago.
    fal_maud_cellar: You're going down there anyway. If you see them, tell each one, "Maud says the count's short." Then they'll know I sent you.
    quest fal_nephews 10
  elif q.fal_nephews == 10 and fal_nephew_1 and fal_nephew_2 and fal_nephew_3
    fal_maud_cellar: Well? Three went down. How many are coming back?
    if fal_nephew_lie
      choice
        "Two are coming back. Kit's ... guarding the far end."
          fal_maud_cellar: ... Guarding the far end. Our Kit? He'd never manage that.
          fal_maud_cellar: You're a bad liar, love. Never mind. I'll go down for him myself when the cellar's empty. If he's only Faded, he can still be found.
        "Two are coming back. Kit's Faded. He didn't know me, or you."
          fal_maud_cellar: ... Ah.
          fal_maud_cellar: No, you did right to tell me. I have to get all these people out of the city. I need to know the truth.
          fal_maud_cellar: He's Faded, but he's not gone. I'll go down for him when the cellar's empty. I know all his hiding places.
    else
      fal_maud_cellar: All three? Kit as well? Thank heaven.
    quest fal_nephews 100
    rep marginals 8
    gold 400
    give boots_swift
    xp 500
    fal_maud_cellar: Here, these are for you. And lamplighter: if you ever need to get in somewhere that's locked, ask for a footnote. Any flower-seller will know what you mean.
  elif q.fal_nephews == 10
    fal_maud_cellar: Three nephews, with white chalk. Tell them "Maud says the count's short." I'd go myself, but these people need me here.
  else
    fal_maud_cellar: Forty-three. Forty-four with the baby. I'm counting the baby.

[quest fal_nephews]
name = Maud's Count
kind = side
region = Highcalder
level = 28
stage 10 = Maud sent three "nephews" into the Under-Calder to chalk the way to the Old Bridge. Find all three in the sewers and tell each one: "Maud says the count's short." Then tell her how many are coming back.

[npc fal_nephew_a]
name = Dob
sprite = char.thief
face = face.folk.thief.2
script:
  if q.fal_nephews == 10 and !fal_nephew_1
    set fal_nephew_1
    fal_nephew_a: "Maud says the count's short"? That's not fair! I've chalked every fork from here to the second weir. I only stopped because of the blots. They come up through the gratings, and when you hit one it splits in two.
    fal_nephew_a: Follow the white arrows. If you see a red one, that's Kit playing a joke. Don't follow it.
  else
    fal_nephew_a: Follow the white arrows. I'm going back up as soon as I've had a rest.

[npc fal_nephew_b]
name = Sprat
sprite = char.thief
face = face.folk.thief.3
script:
  if q.fal_nephews == 10 and !fal_nephew_2
    fal_nephew_b: Careful, I'm hurt on that side. One of the white hounds bit me. They've got no faces. You can hardly see them.
    fal_nephew_b: "Maud says the count's short"? Tell her I'm coming. I've lost a lot of blood.
    choice
      "Hold still. Drink this." if has draught
        take draught
        * Sprat drinks it, swears, and gets a little colour back.
        fal_nephew_b: That's good stuff. Much better than Hob's. Right. I can walk now.
        set fal_nephew_2
        set fal_sprat_mended
      "Can you get back up alone?"
        fal_nephew_b: I got down here alone, didn't I? ... Yes. Slowly. You go on.
        set fal_nephew_2
  else
    fal_nephew_b: I'm going, I'm going.

[npc fal_nephew_c]
name = Kit
sprite = char.faded
face = face.folk.faded.0
script:
  if q.fal_nephews == 10 and !fal_nephew_3
    * A thin boy sits against the sewer wall with a stick of chalk in his hand. He is grey all over. Beside him, on the bricks, is half a red arrow.
    "Kit": I was doing something. It was funny. Somebody was going to be so cross.
    choice
      "Maud says the count's short."
        "Kit": Maud. ... Is that a flower? I can smell violets. And somebody's shouting at me.
        * He smiles. He does not get up.
      "Kit. Your name is Kit."
        "Kit": Is it? I like it. I'll try to remember it.
    * He will not come with you, and he will not let you carry him. He draws the other half of the red arrow. He looks at it, but he can't remember the joke.
    set fal_nephew_3
    set fal_nephew_lie
  else
    * Kit sits by his red arrow. Now and then he laughs quietly.

[npc fal_tess]
name = Tess
sprite = char.child_f
face = face.folk.child_f.4
script:
  if q.fal_cat == 0
    fal_tess: Have you seen a cat? She's black with one white foot, and she's called Comma. She went back to our house. I told her not to.
    fal_tess: Gran says we never had a house. She says we've always lived over the cooper's. But Comma went back to it, so there must be one.
    choice
      "I'll look for her in the Wards."
        quest fal_cat 10
        scene white fal_wards_1 44,2 3x2
        fal_tess: She won't come to "puss". You have to say her name like you're a bit cross.
      "She'll be all right. Cats look after themselves."
        fal_tess: People always say that when they won't help.
  elif q.fal_cat == 10
    fal_tess: Say it like you're a bit cross. "COMMA!" Like that.
  elif q.fal_cat == 20
    * Comma jumps from your arms into Tess's, and starts to wash.
    fal_tess: Where was she? Was she at the house? What was she doing?
    choice
      "She was waiting at a door. I think someone used to live there with you, Tess."
        fal_tess: ... I know a song, and nobody taught me it. Gran says I made it up. But I didn't.
        fal_tess: Somebody sang it to me. Comma knows who it was. I'm going to find out.
        set fal_tess_told
      "She was just being a cat."
        fal_tess: She's good at that. She's the best cat in the Wards.
    quest fal_cat 100
    give seed_luck
    xp 400
  else
    fal_tess: Comma sleeps on the Princess's cloak now. The Princess doesn't mind.

[npc fal_gran]
name = Gran Marlow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  fal_gran: I've never spent a night outside the Wards in seventy years. Now I'm in a tavern cellar with the Queen! I told Tess to remember this.
  if q.fal_cat == 100 and fal_tess_told
    fal_gran: Tess asked me about a song. I told her she made it up. ... But I can't get it out of my head. And I know the second verse. Now where did I learn that?
  else
    fal_gran: It's only the two of us, me and the child. It always has been. I don't know why I keep setting out three bowls.

[npc fal_ringer]
name = Hal the ringer
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.fal_bell == 0
    fal_ringer: I ring the bell of the Low Wards. I've rung everyone home at dusk for thirty years. Tonight I got scared and ran.
    fal_ringer: There are still people up there in the alleys. They'd come to the bell, even the Faded ones. They always have. But the Queen told me to keep the count, so I can't leave.
    choice
      "I'll ring it."
        quest fal_bell 10
        fal_ringer: It's at the crossing, in the middle of the Wards. Pull long and let her swing. But be careful. Everything that hears it will come.
      "The bell will bring the Redactors down on you."
        fal_ringer: Aye, it might. I keep thinking about that. I don't know what's right.
  elif q.fal_bell == 10
    fal_ringer: The bell's at the crossing. Pull long and let her swing.
  elif q.fal_bell == 20 and fal_bell_rung
    fal_ringer: I heard her! She was out of tune. They've erased her name, haven't they? But she rang, and people came. Eleven so far. Most of them are grey, but they walked down the steps by themselves.
    * In the corner, a grey man stands up. All night nobody has known who he is. He turns his head to listen.
    fal_quiet_man: That's the dusk bell. That's ... Hal's late. He's never late. Mother will be angry.
    fal_ringer: ... Jem? Jem! That's my brother. I've sat next to him all night, and I didn't know him. JEM!
    quest fal_bell 100
    set fal_jem_named
    give ring_guard
    gold 300
    xp 500
    fal_ringer: Please take this. It was our father's ring. Jem would want you to have it too.
  elif q.fal_bell == 20
    fal_ringer: You didn't ring her. ... No, I won't blame you. I ran away from that bell myself.
    quest fal_bell 100
    gold 150
    xp 250
    fal_ringer: This is for going up there at all. I'll ring her myself one day.
  else
    fal_ringer: Sixty-three, by the Queen's count. I've written it down twice.

[npc fal_quiet_man]
name = The quiet man
sprite = char.faded
face = face.folk.faded.3
script:
  if fal_jem_named
    fal_quiet_man: Jem. They tell me my name's Jem. It sounds right.
  else
    * A grey man sits with his hands on his knees. Somebody has put a blanket round him. Nobody here knows who he is.

[npc fal_wounded_guard]
name = Guardsman Tam
sprite = char.guard
face = face.folk.guard.0
script:
  fal_wounded_guard: I looked in at an open door. I thought there might be somebody inside. It was all white. There was nothing there at all.
  fal_wounded_guard: It didn't look horrible. It looked peaceful. I had one foot over the step.

[npc fal_scholar_cellar]
name = Magister Oonagh
sprite = char.mage
face = face.folk.mage.4
script:
  fal_scholar_cellar: I was on the bottom step of the hall with my lamp, as I said I'd be. I heard everything.
  fal_scholar_cellar: She didn't do it for money. Vael was her favourite pupil, and he showed her a world where her child was alive. I don't know if I could have said no.
  if party saffi
    saffi: She told me to do as I was told. She's never said that before, not once. I should have KNOWN.
    fal_scholar_cellar: Safiya, she was trying to get you to the stairs.

# ---------------------------------------------------------------- the Under-Calder

[script fal_rub_sewer]
script:
  * The sewer bricks are laid over older stone, and the older stone is carved. You take a rubbing. It shows a stair going down, and at the bottom an empty circle.
  * Beside the circle, in Asteranean: "HE SAID NO. REMEMBER THAT HE SAID NO."
  if !fal_rub_sewer_done
    set fal_rub_sewer_done
    add fal_rubbings 1
    xp 250
    if party saffi
      saffi: "He said no." Who did? And no to what? In the vision we saw five gods erase Asterane. But there are six gods. I've been trying not to think about that for a month.

[script fal_sewer_boss]
script:
  if !fal_sewer_cleared
    scene here fal_aldous 8,17
    scene here fal_hound_a 8,15
    scene here fal_hound_b 8,19
    scene here fal_redactor_a 10,16
    scene here fal_rosalind near
    * You can smell the river. The way up is ahead. The hounds have no faces. The grey knight still wears the King's badge.
    fal_rosalind: That's Ser Aldous. He taught me to ride. ... Don't hold back because of me. He wouldn't want that.
    battle faded_knight blank_hound blank_hound redactor_expurgator noflee
    set fal_sewer_cleared
    xp 700
    scene hide fal_hound_a fal_hound_b fal_redactor_a
    scene fall fal_aldous
    scene walk fal_rosalind 7,18
    * The Princess puts her cloak over him.

# ---------------------------------------------------------------- the Old Bridge

[script fal_gate_scene]
script:
  if !hesper_erased and q.mq07 >= 60
    if day
      time until 21
    scene here fal_rosalind near
    * The yard of the Old Gate. The only way out is the bridge. It is narrow, and people are still climbing out of the sewer.
    scene here fal_redactor_a 1,6
    scene here fal_redactor_b 1,7
    scene here fal_redactor_c 1,8
    scene face hero 1,7
    scene face fal_rosalind 1,7
    * Behind you the city gate stands open. Redactors are coming down the Keep road with their brushes.
    fal_rosalind: We can't get them all across in time. {wren}, we can't.
    scene here fal_hesper 2,7
    scene walk fal_hesper 8,7
    * It is Hesper. She has run all the way.
    fal_hesper: I can move my hands again. I've come to help.
    if party saffi
      saffi: Archmagister ...
      fal_hesper: Safiya. You were the best student I ever taught, better than Vael. And you were right about the Third Almanac. Now stand BACK.
    choice
      "Come with us. There's still time."
        fal_hesper: There isn't, dear. And somebody has to hold the gate. Let me do this, {wren}. Please.
      "Why did you come?"
        fal_hesper: Because this is my fault. I taught Vael, and I gave him the Plumes. Aldric died while I was doing it. For six weeks I looked at that page of his, and I never asked who else would be hurt.
      "Then hold the gate."
        fal_hesper: Yes. Thank you. I will.
    scene walk fal_hesper 6,7
    scene face fal_hesper 1,7
    * She draws one symbol in the air, as tall as the arch.
    scene put stet 4,7
    scene troop fal_redactor_a 3,6 fal_redactor_b 3,7 fal_redactor_c 3,8
    scene shake
    * The Redactors push, but it holds.
    fal_hesper: This symbol is a Stet. It means "let it stand". I learned it from Osric. It will hold as long as I do.
    fal_hesper: {wren}. Catch.
    give fal_well_key
    fal_hesper: That's the key to the oldest well in the city. It's over the bridge, on the green. The well doesn't go down to water. It goes through to the other side of the world. Vael can't follow you there. He doesn't know about that door.
    fal_hesper: Find Osric. He'll be down there, looking after everybody. Tell him ... no. He'll know.
    scene troop fal_redactor_a 2,5 fal_redactor_b 2,6 fal_redactor_c 2,8
    scene here fal_dele 1,7
    scene walk fal_dele 3,7
    * The Redactors make room for a man in black and white motley. He is twirling something long, and he waves.
    "Mister Dele": Archmagister! You're in my way again! Stet, stet, stet ...
    fal_hesper: Dele.
    "Mister Dele": ... Oh, you've said it for me! Thank you.
    * He draws a line in the air. It goes through her symbol, and through her.
    scene erase who fal_hesper quill
    * Hesper is gone. For a moment the Stet still stands there without her.
    scene lift stet
    scene hide fal_dele fal_redactor_a fal_redactor_b fal_redactor_c
    scene erase fal_bridge 1,3 4x9
    * The gate is gone too, and the road, and the city behind it. Hesper's key is still warm in your hand. Nobody else here remembers her.
    set hesper_erased
    fal_rosalind: Why have we stopped? {wren}, who were you talking to? ... Why am I crying? I'm not hurt.
    if party saffi
      saffi: Whose key is that? I had a teacher. I know I had a TEACHER. I remember all the lessons, but I can't remember who gave them.
      choice
        "Her name was Hesper Lune. Say it."
          saffi: Hesper Lune. Hesper Lune. Hesper Lune. I'm going to keep saying it until I remember.
        "I'll remember her for both of us."
          saffi: I want to remember her myself. Tell me again tomorrow. And the day after. Promise.
    if party corwin
      corwin: I know that look, lamplighter. Somebody was erased just now, and only you remember. Who was it?
      corwin: Tell me later, when we're safe. I'll believe you.
    quest mq07 70
    xp 800

[script fal_isolde_scene]
script:
  if fal_isolde_done or q.mq07 < 70
    end
  scene here fal_rosalind 23,7
  * A tall knight in dark plate. The crest on her armour has a line cut through it. There is frost on her shoulders. She has been waiting for some time.
  if party corwin
    "Isolde": Corwin. You're walking on her left. You remembered.
    corwin: The heir's knight walks on the left. You taught me that.
    "Isolde": I did. Now stand aside from her.
    corwin: No.
    "Isolde": No. I didn't think you would. That's why I asked to hold this bridge.
  else
    "Isolde": Lamplighter. You've brought the heir. I'd hoped you would take her another way.
  fal_rosalind: Dame Isolde Kerr. Your portrait hangs on my stairs. Father wouldn't let them take it down. He said you died for us.
  "Isolde": I'm sorry about your father. He was a good king. I struck out my own name the year he buried me. That way I'd never have to choose between him and Vael.
  "Isolde": The Lord Redactor doesn't want her dead. He wants to erase her, so that nobody knows she ever lived. If people remembered her, they'd fight for her.
  choice
    "You don't believe in this. I can hear it."
      "Isolde": It doesn't matter what I believe. I gave my word, and I keep it. Corwin will tell you.
    "Is there a toll on this bridge as well?"
      "Isolde": There is. You have to get past me. Draw.
    "Move, or we'll move you."
      "Isolde": Good. That's simple. Come on, then.
  battle isolde_2 noflee
  scene fall fal_isolde
  scene put sword 28,6
  * Her sword slides across the bridge. She is down. The river is loud below.
  if cmp_struck_name_done and party corwin
    "Isolde": Finish it, Corwin. You owe me that.
    corwin: Lamplighter, wait. I found something out about her this year, and she ought to hear it. Will you let me tell her?
    choice
      "Tell her, Corwin. She lives."
        corwin: Isolde. I went back to the ford and found your name on the rail, next to mine. You can still read it under the cut. You were never erased, you stubborn woman. You can still come back.
        "Isolde": ... You went and looked for it?
        corwin: I did. It took me a while. I was drunk for nine years.
        scene rise fal_isolde
        * She does not take his hand, but she leaves the sword where it is. She looks back to where the city was, and then at the Princess.
        scene face fal_isolde 23,7
        "Isolde": Majesty. I can't serve you. I gave my word to Vael, and I won't break it. But I can say I never saw you cross this bridge. Go.
        scene walk fal_isolde 33,7
        scene hide fal_isolde
        * Dame Isolde is gone into the river mist. Corwin leaves her sword where it is. She will find it there if she comes back.
        set isolde_spared
        rep crown 5
      "No. She'd only stop us again later."
        corwin: ... Aye. It's your decision. I had to ask.
        "Isolde": The lamplighter's right, Corwin. I would. Don't be angry about it.
        run fal_isolde_falls
        corwin: I spoke at her funeral once. I can't do it twice. Walk on.
  else
    "Isolde": Good. You did what you had to.
    if party corwin
      corwin: Isolde. Give me your hand. You can come back from this. There has to be a way.
      "Isolde": I heard you were mending fences, Corwin. It suits you. But no. You don't know where my name is. Nobody does. I made sure of that.
    run fal_isolde_falls
    if party corwin
      corwin: ... I spoke at her funeral once. She told me it was a good speech.
  set fal_isolde_done
  quest mq07 80
  xp 1200

[npc fal_isolde]
name = Isolde
sprite = char.isolde
face = face.isolde
script:
  run fal_isolde_scene

[script fal_isolde_falls]
script:
  scene rise fal_isolde
  scene walk fal_isolde 26,8
  * She gets to her feet and steps back, where the wall of the bridge is gone.
  scene here fal_isolde 26,9
  scene fall fal_isolde
  scene hide fal_isolde
  * Dame Isolde Kerr falls into the Calder in her heavy armour. She does not come up again.

[npc fal_pryce]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  scene here fal_rosalind near
  fal_pryce: Your Highness. And the lamplighter. How tiresome. I had a boat waiting, and a boatman, but it seems your friends in white have erased him.
  fal_pryce: Let me say this first. I never wanted to harm the city. I was promised a new ruler and an orderly handover.
  fal_rosalind: You sent my father's soldiers to Greywatch to be made into the Faded. And you smiled at me across the council table the same afternoon.
  fal_pryce: I smiled at everyone. It was my job. Majesty, do be reasonable.
  choice
    "Stand aside and you can go. Nobody here wants you."
      fal_pryce: Nobody wants me. After thirty years of service! No, I don't think I will stand aside.
    "What did Vael promise you?"
      fal_pryce: That in the new world people would listen to me. For thirty years I gave your King good advice. Every time he thanked me and did the kind thing instead.
    "You're in the way."
      fal_pryce: Yes. I am. And I shall stay in it.
  * He takes a blank white mask from under his arm, frowns at it, and puts it on.
  battle pryce redactor_scraper redactor_scraper noflee
  scene put mask 43,6
  * The mask falls off. Chancellor Pryce looks old and small, and very surprised.
  fal_pryce: But I was right. ... I was always right. Why did nobody ...
  * There is white on his sleeve, where the mask touched it. It spreads.
  scene erase who fal_pryce
  set fal_pryce_done
  fal_rosalind: I wanted to hang him. I had it all planned. ...Leave the mask.
  rep crown 5
  give ring_wit
  xp 900

# ---------------------------------------------------------------- Candlewick Green

[script fal_farewell]
script:
  fal_rosalind: So this is the oldest well. I used to play on this green. My nurse told me not to lean over it. I thought it was only deep.
  fal_rosalind: Highcalder is lost. The Keep, the Athenaeum, the Lanternmarket. My father's room. All of it.
  fal_rosalind: I'm taking these people down the east road to Brindleford. It has a bridge and an inn. From tonight it has a court too. I'll be Queen in a room over a tavern. Father would have loved that.
  if has fal_second_candle and q.fal_candle >= 10 and q.fal_candle < 30
    * You still have the box with the Second Candle. You have carried it all this way.
    choice
      "Your father told me to give you this when it was time." if q.fal_candle == 20
        * Rosalind opens the box and runs her thumb down the side of the Second Candle. Then she sets it in the empty candlestick she has carried all night. It fits.
        fal_rosalind: Odile Wickham made this, didn't she? ... I won't light it here. I'll light it at Brindleford, in front of everyone who got out. Thank you, {wren}.
        take fal_second_candle
        quest fal_candle 100
        set fal_candle_queen
        rep crown 10
        give ring_will
        xp 500
      "Odile Wickham made this for him. I never got to him with it." if q.fal_candle == 10
        * Rosalind opens the box and runs her thumb down the side of the Second Candle. Then she sets it in the empty candlestick she has carried all night. It fits.
        fal_rosalind: He would have said no. ...I won't light it here. I'll light it at Brindleford, in front of everyone who got out. Thank you, {wren}.
        take fal_second_candle
        quest fal_candle 100
        set fal_candle_queen
        rep crown 10
        give ring_will
        xp 500
      "(Keep it for the cellar. Sixty people are sitting in the dark.)"
        * You say nothing and keep the box. The people under the Gutter Lamp need the light more.
        quest fal_candle 30
  choice
    "You'll hold them together. You already are."
      fal_rosalind: All I have is a list and a candlestick.
    "A court over a tavern. Corwin will feel at home." if party corwin
      corwin: I owe the landlord some money there. Please don't look into it, Majesty.
      fal_rosalind: I already know about it, and I've paid it. In return, I'd like my knight to stay sober.
    "Hold Brindleford. We'll be back."
      fal_rosalind: Make sure you are.
  fal_rosalind: I don't know what you'll find down there. But Vael has erased a great many people. If you meet them, bring me their names. I want every one of them on my list.
  scene troop fal_rosalind 16,7 fal_refugee_a 11,8 fal_refugee_b 16,8 fal_crowd_a 12,9 fal_crowd_b 14,8 fal_crowd_c 15,6 fal_crowd_d 16,9
  scene hide fal_rosalind fal_refugee_a fal_refugee_b fal_crowd_a fal_crowd_b fal_crowd_c fal_crowd_d fal_maud_green
  * The Queen of Caldermark sets off on the east road with her sixty people. Somewhere in the middle a baby is crying.
  quest mq07 100
  quest mq08 10
  set chapter 8
  xp 1000
  scene hero 9,6
  scene face hero 8,5
  * The well-cover has an iron lock shaped like an open eye. The key turns easily. There is no water below. There is only a pale light, and it is upside down.
  * You drop a pebble in. It falls down, slows, and then falls UP, away from you, out into the light on the other side.

[npc fal_maud_green]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  fal_maud_green: Sixty-three got out, by the Queen's count. I make it sixty-four, because I count the baby. There were eleven thousand people in that city this morning.
  fal_maud_green: Has anyone fed that baby?

[npc fal_captain]
name = Captain Ferrers
sprite = char.knight
face = face.folk.knight.2
script:
  if q.mq07 < 100
    fal_captain: I've nine of the Keep guard. Four have weapons, and one has a kitchen ladle. We'll get Her Majesty to Brindleford. After that, I don't know. I was never trained to fight something like this.
  else
    fal_captain: I'm guarding the well and the bridge. I have a message for you. The court is at Brindleford, over the Speckled Hen, and the Queen wants names.

[npc fal_refugee_a]
name = Wool-factor
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_refugee_a: I came up from Brindleford to see the Fading stopped. Now I'm walking home with a Queen. Nobody at the Fair will ever believe me.

[npc fal_refugee_b]
name = Baker Tully
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_refugee_b: I had four hundred plume loaves in the oven. I keep thinking they'll burn. Then I remember that the oven's gone.
  if !fal_tully_bread
    set fal_tully_bread
    fal_refugee_b: Here, I had some in my apron. Start with the feather end.
    give travel_bread 3

[npc fal_green_keeper]
name = Old Nan Pettifer
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  fal_green_keeper: I look after the green, like my mother before me. She told me three things. Mow round the well. Never draw water from it. And if anybody comes up out of it, be polite.
  if crown_taken
    fal_green_keeper: They say you went down there and came back another way. Well, it's still here if you want it. I've put a bench beside it.
  else
    fal_green_keeper: Nobody has ever come up. But my mother kept a clean cup on the wall for sixty years, just in case, and so do I.
