# Quire 7, The Candle Gutters: the cellar, the Under-Calder, the bridge, the well.

[script fal_shelter_enter]
script:
  if !fal_shelter_seen
    set fal_shelter_seen
    * The cellar of the Gutter Lamp: barrels, a hearth, and sixty people sitting very close together in the kind of quiet that is made of everyone listening for the same thing.
    * When the Princess comes down the steps with a candlestick in her hand, nobody kneels. There isn't room. A man takes off his hat. Then all of them do.
    fal_rosalind: Put those back on, it's cold. Who's keeping the count? ... You, the ringer? Good. I want every name written down twice and one copy carried by somebody else. If we lose a list, I want to know we've lost it.
    fal_rosalind: {wren}. The sewer door is behind the big tun. When you're ready, we go down, and I send these after us in tens. Not before you're ready. I'd rather be late than be a lesson.
    quest mq07 60

[npc fal_hob]
name = Hob Gutteridge
sprite = char.innkeeper
face = face.folk.innkeeper.2
script:
  if q.fal_candle == 30 and has fal_second_candle
    fal_hob: What's in the ... Aumra's eye. That's a crowning candle. You can't burn that. That's a year in the Keep cells just for looking at it.
    fal_hob: ... There's no Keep. Is there. And there's sixty people down here who've not seen anything lit on purpose all night.
    * Hob sets the Second Candle on the big tun and lights it from the hearth with a spill, with his hat off. It burns tall and steady and smells of summer. Somebody at the back begins, quietly, to cry, and it is the good kind.
    take fal_second_candle
    quest fal_candle 100
    set fal_candle_cellar
    rep marginals 5
    give lucky_coin
    xp 500
    fal_hob: That's off my slate, that is. I've sold a lot of bad ale under this roof. I reckon that's the one honest light it ever had.
    end
  fal_hob: Hob Gutteridge. The Gutter Lamp. Worst ale in the Low Wards, and tonight the only roof that's sure of its own cellar, so mind what you say about the ale.
  choice
    "Can we rest here?"
      fal_hob: Free. Don't tell anyone I said the word. It'll get about.
      inn 0
    "Change who's walking with me."
      party
    "How is this place still standing?"
      fal_hob: Ask Maud. She came down three days back and chalked something on the lintel and said, "Don't wash that off, Hob." I never wash anything. So.
    "Nothing."
  if fal_candle_cellar
    fal_hob: Still burning, see. Hasn't gone down a hair. I don't ask.

[npc fal_sutler]
name = Sutler Venn
sprite = char.merchant
face = face.folk.merchant.3
script:
  fal_sutler: I carried down what I could carry, and I'm selling it, and before you look at me like that: I'm selling it CHEAP, and the money's going in Hob's hat for bread. A person can be a merchant and still be a person. It's just more work.
  shop fal_sutler_shop

[npc fal_maud_cellar]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  if q.fal_nephews == 0
    fal_maud_cellar: There you are. Sit. No, don't, there's nowhere. Lean.
    fal_maud_cellar: I sent three of my nephews down into the Under-Calder at dusk to chalk the turnings for the Old Bridge. A white arrow at every fork. They were to be back by the second bell and there hasn't been a second bell, there's been one and it was for the King.
    fal_maud_cellar: You're going down regardless. If you see them: tell each one "Maud says the count's short." They'll know it's from me. Nobody else would put it so rudely.
    quest fal_nephews 10
  elif q.fal_nephews == 10 and fal_nephew_1 and fal_nephew_2 and fal_nephew_3
    fal_maud_cellar: Well? Three went down. Give me the count.
    if fal_nephew_lie
      choice
        "Two coming back. Kit's ... holding the far end."
          fal_maud_cellar: ... Holding the far end. Kit. Who can't hold a tune or a job or his drink.
          fal_maud_cellar: You're a kind liar and a bad one. Don't take it up professionally. Thank you for trying it on me. I'll go down for him myself when the cellar's empty. Faded isn't gone. I've decided.
        "Two coming back. Kit's Faded. He didn't know me, or you."
          fal_maud_cellar: ... Ah.
          fal_maud_cellar: No, don't soften it. I've a rule: a short count is a short count. You can't steer forty people out of a city on a comfortable number.
          fal_maud_cellar: Faded isn't gone, though. He's somewhere in himself. I'll go down for him when the cellar's empty. I know every drain he ever hid in.
    else
      fal_maud_cellar: All three walking? Kit as well? Somebody up there's had a word with Nix.
    quest fal_nephews 100
    rep marginals 8
    gold 400
    give boots_swift
    xp 500
    fal_maud_cellar: Here. Off a gentleman who'd no further use for running. And lamplighter: if you ever need a door opened that isn't, strictly, a door, ask for a footnote. Any flower-seller will know what you mean.
  elif q.fal_nephews == 10
    fal_maud_cellar: Three nephews, white chalk, "Maud says the count's short." Go on. I'd go myself, but somebody has to stand here and look as if this was planned.
  else
    fal_maud_cellar: Forty-three. Forty-four with the baby, and I'm counting the baby, she's done more than some.

[quest fal_nephews]
name = Maud's Count
kind = side
region = Highcalder
level = 28
stage 10 = Maud sent three "nephews" into the Under-Calder to chalk the way to the Old Bridge. Find all three in the sewers and tell each: "Maud says the count's short." Then bring her the count.

[npc fal_nephew_a]
name = Dob
sprite = char.thief
face = face.folk.thief.2
script:
  if q.fal_nephews == 10 and !fal_nephew_1
    set fal_nephew_1
    fal_nephew_a: "Maud says the count's short." Oh, she never. I've chalked every fork from here to the second weir! I only stopped because of the blots. They come up through the gratings. You hit one and it's two.
    fal_nephew_a: Arrows are white. Follow the white. If you see a red one, that's Kit having a joke, and it's not funny, and don't.
  else
    fal_nephew_a: White arrows. I'm going back up when my legs remember how.

[npc fal_nephew_b]
name = Sprat
sprite = char.thief
face = face.folk.thief.3
script:
  if q.fal_nephews == 10 and !fal_nephew_2
    fal_nephew_b: Don't come round that side. That's the side with the hole in it. One of the white hounds. I never saw it; you can't, they've no ... there's nothing to see, only the outline.
    fal_nephew_b: "Maud says the count's short"? Tell her it's shorter by about a pint of me.
    choice
      "Hold still. Drink this." if has draught
        take draught
        * Sprat drinks, swears with great invention, and gets a little colour back.
        fal_nephew_b: That's the good stuff. That's not Hob's. Right. I can walk. I can walk if it's downhill, and sewers generally are.
        set fal_nephew_2
        set fal_sprat_mended
      "Can you get back up alone?"
        fal_nephew_b: I got down alone, didn't I. Ask a silly question. ... Yes. Slowly. Go on, I'm only bleeding to be sociable.
        set fal_nephew_2
  else
    fal_nephew_b: Going. I'm going. I'm a going concern.

[npc fal_nephew_c]
name = Kit
sprite = char.faded
face = face.folk.faded.0
script:
  if q.fal_nephews == 10 and !fal_nephew_3
    * A lanky boy sits against the sewer wall with a stick of chalk in his fingers. He is grey to the roots of his hair. On the brick beside him is half a red arrow.
    "Kit": I was doing a thing. It was funny. Somebody was going to be so cross.
    choice
      "Maud says the count's short."
        "Kit": Maud. ... That's a flower. Is that a flower? There's a smell goes with it. Violets and being shouted at.
        * He smiles at the smell. He does not get up.
      "Kit. Your name is Kit."
        "Kit": Is it? It's short. I like it. I'll keep it till somebody wants it back.
    * He will not come, and he will not be carried. He draws the other half of the red arrow, carefully, and looks at it, and cannot think what the joke was.
    set fal_nephew_3
    set fal_nephew_lie
  else
    * Kit sits by his red arrow. Once in a while he laughs, quietly, at nothing he can find.

[npc fal_tess]
name = Tess
sprite = char.child_f
face = face.folk.child_f.4
script:
  if q.fal_cat == 0
    fal_tess: Have you seen a cat? She's black with one white foot and she's called Comma because she's little and she makes you stop. She went back. I said don't and she went back to the house.
    fal_tess: Gran says we haven't got a house, we've always lodged over the cooper's. But Comma went back to it. So.
    choice
      "I'll look for her in the Wards."
        quest fal_cat 10
        fal_tess: She won't come to "puss". You have to say her name like you're a bit cross.
      "Cats look after themselves."
        fal_tess: That's what people say when they aren't going to help.
  elif q.fal_cat == 10
    fal_tess: Like you're a bit cross. "COMMA." Like that.
  elif q.fal_cat == 20
    * Comma goes from your arms to Tess's without touching the floor between, and at once begins to wash, to show that nothing has happened.
    fal_tess: Where was she? Was she at the house? What was she doing?
    choice
      "She was waiting for someone. At a door. I think someone lived there with you, Tess."
        fal_tess: ... There's a song I know and nobody taught me. I asked Gran and she said I made it up. You can't make up a song with a tune that old.
        fal_tess: Somebody sang it. Comma knows who. I'm going to ask her every day until she tells me.
        set fal_tess_told
      "She was just being a cat."
        fal_tess: She's good at that. She's the best at it in the Wards.
    quest fal_cat 100
    give seed_luck
    xp 400
  else
    fal_tess: Comma sleeps on the Princess's cloak now. I told her it was a princess and she didn't mind.

[npc fal_gran]
name = Gran Marlow
sprite = char.elder_f
face = face.folk.elder_f.0
script:
  fal_gran: Seventy years and never a night out of the Wards, and now it's a tavern cellar with a Queen in it. I've said to Tess: remember this, because nobody will believe you.
  if q.fal_cat == 100 and fal_tess_told
    fal_gran: She's been asking me about a song. I told her she made it up. ... I've had the tune in my head ever since, and I'll tell you a thing: I know the second verse. Now where would I have got that?
  else
    fal_gran: It's only the two of us, me and the child. Always has been. I don't know why I keep setting out three bowls.

[npc fal_ringer]
name = Hal the ringer
sprite = char.villager_m
face = face.folk.villager_m.1
script:
  if q.fal_bell == 0
    fal_ringer: I'm the Low Wards' ringer. Curfew, fire, and feast-days. I've rung them home every dusk for thirty years, and tonight I ran, and left the rope hanging.
    fal_ringer: There's folk still up there in the alleys who'd come to the bell. They always have. They'd not know why, some of them, but their feet would. Only I'm keeping the Queen's count, she's put it on me, and I can't go.
    choice
      "I'll ring it."
        quest fal_bell 10
        fal_ringer: At the crossing, middle of the Wards. Haul long and let her swing. And mind: it'll call everything that can hear. That's what a bell is. It doesn't choose.
      "A bell will bring the masks down on you."
        fal_ringer: Aye. I've thought that. I've thought it both ways about fifty times.
  elif q.fal_bell == 10
    fal_ringer: Haul long. Let her swing.
  elif q.fal_bell == 20 and fal_bell_rung
    fal_ringer: I heard her. Flat as a slate. They've rubbed her name off, haven't they? A bell forgets her note without her name. But she rang. And they came. Eleven so far. Grey, the most of them, but they came down the steps on their own feet.
    * In the corner, the quiet man nobody could put a name to has stood up. He is facing the cellar stair with his head on one side.
    fal_quiet_man: That's the dusk bell. That's ... Hal's late. He's never late. Mother'll have his hide.
    fal_ringer: ... Jem? Jem. That's my brother. That's my BROTHER, I've sat ten feet from him all night and thought, poor soul, whose is he. Jem!
    quest fal_bell 100
    set fal_jem_named
    give ring_guard
    gold 300
    xp 500
    fal_ringer: Take it. It was our father's. Jem'd want you to have it, and if he doesn't I'll tell him he did.
  elif q.fal_bell == 20
    fal_ringer: You left her quiet. ... No. No, I'll not say you were wrong. I ran from that rope myself. It's a hard thing to make a loud noise on a night like this.
    quest fal_bell 100
    gold 150
    xp 250
    fal_ringer: For going up at all. I'll ring her myself one day. When there's a dusk again worth ringing.
  else
    fal_ringer: Sixty-three, the Queen's count. I've written it twice.

[npc fal_quiet_man]
name = The quiet man
sprite = char.faded
face = face.folk.faded.3
script:
  if fal_jem_named
    fal_quiet_man: Jem. They tell me it's Jem. It fits about the shoulders. I'll wear it in.
  else
    * A grey man sits with his hands on his knees. Somebody has put a blanket round him. Nobody here knows whose he is, and nobody has had the heart to put him out.

[npc fal_wounded_guard]
name = Guardsman Tam
sprite = char.guard
face = face.folk.guard.0
script:
  fal_wounded_guard: I looked in a door. It was standing open and I thought, there might be somebody. It was white inside. Not painted. Not anything.
  fal_wounded_guard: It's not that it was horrible. That's what I can't get across. It was restful. I very nearly went in for a sit-down.

[npc fal_scholar_cellar]
name = Magister Oonagh
sprite = char.mage
face = face.folk.mage.4
script:
  fal_scholar_cellar: I was on the bottom step of the hall with my lamp and my book. I told you I would be. I heard all of it.
  fal_scholar_cellar: She did not sell us. I want that understood by somebody. She was shown a page with her child alive on it, by the one pupil she ever loved like a son. I do not know one of us who would have closed that book. I only hope I'd have had the grace to be ashamed as she was.
  if party saffi
    saffi: She said "do as you're told without the three reasons". She has never once told me to stop giving reasons. I should have KNOWN.
    fal_scholar_cellar: Child, she was trying to get you to the stair. It was the last piece of teaching she had in her.

# ---------------------------------------------------------------- the Under-Calder

[script fal_rub_sewer]
script:
  * The sewer brick here is laid over older stone, and the older stone is carved. A rubbing brings it up: a stair, cut in outline, going down. At its foot, a circle with nothing in it.
  * Beside the circle, in Asteranean: "HE SAID NO. REMEMBER THAT HE SAID NO."
  if !fal_rub_sewer_done
    set fal_rub_sewer_done
    add fal_rubbings 1
    xp 250
    if party saffi
      saffi: "He said no." Who? No to what? The Reading showed us the gods erasing Asterane. Five of them. There are six. I have been not-thinking about that for a month.

[script fal_sewer_boss]
script:
  if !fal_sewer_cleared
    * The last weir. Daylight, or what is left of it, comes down a grating beyond. Between you and it the water is white, and things are standing in the white up to their knees: hounds with no faces, and a grey knight still wearing the King's badge.
    fal_rosalind: That's Ser Aldous. He taught me to ride. ... Don't spare him for my sake. He'd be mortified.
    battle faded_knight blank_hound blank_hound redactor_expurgator noflee
    set fal_sewer_cleared
    xp 700
    * The grey knight goes down on one knee, as if to a lady, and stays there. The Princess touches his shoulder as she passes. Neither of them says anything.

# ---------------------------------------------------------------- the Old Bridge

[script fal_gate_scene]
script:
  if !hesper_erased and q.mq07 >= 60
    * The Old Gate yard. Behind you the gate itself stands open on the city: on the Keep road, and the bunting, and a line of white masks coming down it at a walk, with brushes.
    * They do not hurry. There is nowhere for anyone to go but the bridge, and the bridge is narrow, and sixty people are climbing out of a drain.
    fal_rosalind: We can't get them all across before ... {wren}. We can't.
    * Somebody comes through the gate ahead of the masks. Running badly, as the old run: one hand on the wall. Her robe is chalk to the knee.
    fal_hesper: I can lift my hands now. I thought you'd like to know. It turns out it only wanted something worth doing with them.
    if party saffi
      saffi: Archmagister ...
      fal_hesper: Safiya. Three things. One: you were the best I ever taught, and I include him. Two: you were right about the Third Almanac. Three: stand BACK, child, this is not a doodle.
    choice
      "Come with us. There's time."
        fal_hesper: There isn't, and I shouldn't if there were. Do let me have this, {wren}. I've so little else I can bear to keep.
      "Why did you come?"
        fal_hesper: Because I taught him the knife. Because Aldric's bell rang while my hands were full. Because I looked at the page he showed me for six weeks and never once asked who was missing from yours.
      "Then hold it."
        fal_hesper: Yes. Thank you. That's the tone. I'd forgotten anyone could still take it with me.
    * She turns in the mouth of the gate and writes. One glyph, the height of the arch, in a hand so fair that the lumen stands in the air like wrought iron. The first masks reach it, and stop, and lean on it, and it holds.
    fal_hesper: This is a Stet. Osric's, actually; I never could better it. "Let it stand." It will stand as long as there is someone to mean it.
    fal_hesper: {wren}. Catch.
    give fal_well_key
    fal_hesper: The oldest well in the city. Over the bridge, on the green. It was there before the Athenaeum and we built on top of it and told no one, because it does not go down to water. It goes through. Vael cannot follow you by that road. He can read every door in the world, and that one is not written.
    fal_hesper: Find Osric. He'll be there; he was always going to end up organising something. Tell him ... no. He'll know. He always read my letters upside down before I'd finished them.
    * At the far end of the Keep road a figure in black and white motley strolls out of the masks, twirling something long. It waves.
    "Mister Dele": Archmagister! A late correction! How I do love those. Stet, stet, stet ...
    fal_hesper: Dele.
    "Mister Dele": ... Oh, you've said it for me. That's cheating.
    * The line he draws goes through her glyph and through her. For the space of a breath the Stet stands alone in the gateway with nobody behind it, still meaning what she meant.
    fx flash
    * Then there is no gate. There is a white wall where the Old Gate was, fraying at the edges, with the city shut behind it. And there is a key in your hand, still warm, from someone you are the only person in this yard to remember.
    tile fal_bridge 1,7 %
    set hesper_erased
    fal_rosalind: Why are we stopped? {wren}, who were you talking to? ... Why am I crying? I'm not hurt. I don't cry, I've a schedule for it.
    if party saffi
      saffi: Whose key is that? Why do I know that hand? There's someone I ... I had a teacher. I had a TEACHER. I can feel the shape of every lesson and there's nobody giving them.
      choice
        "Her name was Hesper Lune. Say it."
          saffi: Hesper Lune. Hesper Lune. Hesper Lune. I'm going to say it until it sticks. Don't let me stop.
        "I'll remember her for both of us."
          saffi: That's not good enough. I want to do it myself. Tell me again tomorrow. And the day after. Make it a rule.
    if party corwin
      corwin: You've got the look, lamplighter. Somebody just went, and you're the only one holding the bill. Who?
      corwin: Later. Tell me later. I'll believe you. That's all I've got to offer and it's not nothing.
    quest mq07 70
    xp 800

[script fal_isolde_scene]
script:
  if fal_isolde_done or q.mq07 < 70
    end
  * The middle of the Old Bridge. A tall knight in dark plate stands on the crown of it with a long straight sword point-down between her feet. The crest on her breast has a line cut through it.
  * She has been here some time. There is frost on her pauldrons from the river.
  if party corwin
    "Isolde": Corwin. You're on her left. You remembered.
    corwin: Kings on the right, heirs on the left. You drilled it into me with the flat of a blade.
    "Isolde": I did. Stand aside from her.
    corwin: No.
    "Isolde": No. I didn't think so. It's why I asked for this bridge.
  else
    "Isolde": Lamplighter. You've brought the heir. I'd hoped you'd have the sense to bring her another way.
  fal_rosalind: Dame Isolde Kerr. I have your portrait on my stair. Father would not let them take it down. He said a knight who'd died for us could stay on the wall as long as there was a wall.
  "Isolde": There isn't one. I'm sorry for it. He was a good king. I struck my name the year he buried me, so that I'd not have to choose between him and this.
  "Isolde": The Lord Redactor doesn't want her dead. He wants her not to have been. A kingdom grieves a dead queen. It can't grieve a gap.
  choice
    "You don't believe in this. I can hear it."
      "Isolde": Belief isn't in it. I gave my word. I am what's left when you keep one past the point of sense. Ask Corwin; he resigned from the same order.
    "A bridge, a knight, a speech. Is there a toll as well?"
      "Isolde": There is. It's me. Draw.
    "Move, or be moved."
      "Isolde": That one. Good. I can answer that one.
  battle isolde_2 noflee
  set fal_isolde_done
  * Her sword rings on the roadway and slides to the parapet. She is on one knee, one gauntlet on the stone, and the river is loud under all of you.
  if cmp_struck_name_done and party corwin
    "Isolde": Finish it, Corwin. You owe me a clean end. I gave you a good speech at mine.
    corwin: Lamplighter. I've a thing to say to her that I found out this year, and I've no right to ask you for the time to say it. I'm asking.
    choice
      "Say it, Corwin. She lives."
        corwin: Isolde. I found your name. Where you struck it. It's still under the line. You can read it if you tilt the page. A strikethrough isn't an erasure, you stubborn woman. It's a second thought.
        "Isolde": ... You went and looked.
        corwin: I went and looked. Took me a while. I was drunk for nine years; it slows a man.
        * She takes her hand off the stone. She does not take his. But she gets up without the sword, and stands a moment looking at the white wall where the city was, and at the girl with the candlestick.
        "Isolde": Majesty. I can't serve you. I've a word given elsewhere and I'll not break two. But I can fail to have seen you cross this bridge. I'm told I was never here. It's the one use of being struck out.
        * Dame Isolde walks away along the parapet, east, into the river mist. She leaves the sword where it lies. After a moment Corwin picks it up, looks at it, and props it carefully against the stone, hilt upward, where a person coming back for it would see it.
        set isolde_spared
        rep crown 5
      "No. She'd only stand on the next bridge."
        corwin: ... Aye. Your word, then. I asked.
        "Isolde": He's right, Corwin. I would. Don't hold it against the lamplighter. Somebody here ought to be able to finish a thing.
        * She gets to her feet, and steps back, and there is no parapet where she steps. Dame Isolde Kerr goes down into the Calder without a sound, in sixty pounds of plate, and the river closes like a book.
        corwin: I spoke at her funeral once. I'll not do it twice. Walk on.
  else
    "Isolde": Good. That's as it should be. I'd have thought less of you.
    if party corwin
      corwin: Isolde. Give me your hand. There's a way back from this; there has to be, or what have I been doing all year?
      "Isolde": Mending fences, I heard. It suits you. No, Corwin. You don't know where my name is. Nobody does. I made sure.
    * She gets to her feet, and steps back, and there is no parapet where she steps. Dame Isolde Kerr goes down into the Calder without a sound, in sixty pounds of plate, and the river closes like a book.
    if party corwin
      corwin: ... I spoke at her funeral once. It was a good speech. She said so.
  quest mq07 80
  xp 1200

[npc fal_pryce]
name = Chancellor Pryce
sprite = char.pryce
face = face.pryce
script:
  fal_pryce: Your Highness. And the lamplighter. How wearing. I had a boat arranged, and a boatman, and the boatman appears to have been edited.
  fal_pryce: Before anyone does anything memorable: I never wished the city harm. I was promised a transition. Orderly. With minutes taken.
  fal_rosalind: You sent my father's garrison to be made into grey dolls, and you smiled at me across the council table the same afternoon.
  fal_pryce: I smiled at everyone. It was the office. Majesty, be reasonable. That is all I have ever asked of anyone, and nobody has ever once managed it.
  choice
    "Stand aside and you can go. Nobody here wants you."
      fal_pryce: Nobody wants me. Thirty years of service, and that is the summary. Do you know, I believe I'd rather be hated. One can at least put it on a tomb.
    "What did Vael promise you?"
      fal_pryce: That in the next draft I would be listened to. Don't laugh. Have you any idea what it is to be right, in good prose, for thirty years, to a king who thanks you sincerely and does the kind thing instead?
    "You're in the way."
      fal_pryce: Yes. It is the one thing I was ever truly good at.
  * He takes the blank mask from under his arm, looks at it with distaste, and puts it on, as a man puts on a hat he has been told goes with the coat.
  battle pryce redactor_scraper redactor_scraper noflee
  set fal_pryce_done
  * The mask comes off him in two halves. Under it Chancellor Pryce looks older and smaller and a good deal more surprised than he ever let himself look in council.
  fal_pryce: No minutes. ... There'll be no minutes of this. That's the part I can't ...
  * He sits down on the bank with his back to a lamp-post, and does not finish the sentence, and is not, after a while, there to finish it. The white takes its own. It is not grateful.
  fal_rosalind: I wanted to hang him. I had it planned. It seems very small now. Leave the mask.
  rep crown 5
  give ring_wit
  xp 900

# ---------------------------------------------------------------- Candlewick Green

[script fal_farewell]
script:
  fal_rosalind: This is the place, then. The oldest well. I played on this green. Nurse said the well was "not for leaning", and I thought it was only deep.
  fal_rosalind: Highcalder is lost. I'll say it once, aloud, so that I've heard myself say it. The Keep, the Athenaeum, the Lanternmarket. My father's room.
  fal_rosalind: I'm taking these people down the east road to Brindleford. It has a bridge, an inn and a cattle fair, and as of tonight it has a court. I shall be Queen in a room over a taproom. Father would be delighted.
  if has fal_second_candle and q.fal_candle >= 10 and q.fal_candle < 30
    * The box. You have carried it through the Wards and the sewers, and it is somehow not even dented.
    choice
      "Your father said to give you this. 'When it's time.'"
        * Rosalind opens the box and looks at the Second Candle for a long while. Then she takes the empty candlestick she has carried all night out of the crook of her arm, and sets the candle in it. It fits.
        fal_rosalind: Odile Wickham. Of course it was. ... I won't light it here. I'll light it at Brindleford, in front of everyone who walked out, and they can read how long they've got me for. Thank you. That's the first thing tonight that anyone has given me rather than taken.
        take fal_second_candle
        quest fal_candle 100
        set fal_candle_queen
        rep crown 10
        give ring_will
        xp 500
      "(Keep it for the cellar. Sixty people are sitting in the dark.)"
        * You say nothing, and keep the box. The people under the Gutter Lamp have nothing lit on purpose. A Queen has a kingdom to be going on with.
        quest fal_candle 30
  choice
    "You'll hold it together. You already are."
      fal_rosalind: I'm holding a list and a candlestick. But it's a start. Kingdoms have been started on less; I've read the histories and most of them began as somebody refusing to sit down.
    "A court over a taproom. Corwin will feel at home." if party corwin
      corwin: I've a slate there. I'd take it kindly if the Crown didn't look into it.
      fal_rosalind: The Crown has seen it. The Crown has paid it. The Crown would like its knight sober on Thursdays.
    "Hold Brindleford. We'll be back."
      fal_rosalind: See that you are. I'm not sentimental. I simply can't spare you.
  fal_rosalind: You have a key and no idea where it goes. I've neither, so I shan't advise you. Only: whoever is down there, whoever he has rubbed out of this world, bring me their names. I want every one of them on my list. I want it written twice.
  * The Queen of Caldermark gathers sixty people, two cats and a watered-ale merchant, and takes the east road in the dark. She does not look round. Because you are watching, you know what that costs.
  quest mq07 100
  quest mq08 10
  set chapter 8
  xp 1000
  * The well-cover has an iron lock shaped like an open eye. The key turns as if it had been oiled yesterday. Below, there is no water. There is a pale light, the wrong way up.
  * (A thin place. Stand at the well, and turn the page over.)

[npc fal_maud_green]
name = Maud
sprite = char.villager_f
face = face.folk.villager_f.1
script:
  fal_maud_green: Sixty-three out, by the Queen's count. Sixty-four by mine; I count the baby. There were eleven thousand in that city this morning.
  fal_maud_green: Don't do the sum. I've done it. It doesn't come out any better for being done twice.

[npc fal_captain]
name = Captain Ferrers
sprite = char.knight
face = face.folk.knight.2
script:
  if q.mq07 < 100
    fal_captain: I've nine of the Keep guard, four with weapons, one with a kitchen ladle he will not put down. We'll get Her Majesty to Brindleford. After that, you tell me. I'm a soldier. I was trained to fight things with edges.
  else
    fal_captain: I'm left to watch the well and the bridge. If a lamplighter comes up out of the ground, I'm to say: the court sits at Brindleford, over the Speckled Hen, and the Queen wants names.

[npc fal_refugee_a]
name = Wool-factor
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_refugee_a: I came up from Brindleford to see the Fading stopped. Now I'm to walk home to Brindleford with a Queen. I shall never get anyone at the Fair to believe a word of it.

[npc fal_refugee_b]
name = Baker Tully
sprite = char.merchant
face = face.folk.merchant.0
script:
  fal_refugee_b: I'd four hundred plume loaves in the oven. I keep thinking, they'll be burning. They won't be burning. There's no oven. It's a strange thing to be relieved about.
  if !fal_tully_bread
    set fal_tully_bread
    fal_refugee_b: Here. Out of my apron. Eat the feather end first.
    give travel_bread 3

[npc fal_green_keeper]
name = Old Nan Pettifer
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  fal_green_keeper: I keep the green. Have done since my mother. We were always told: mow round the well, never draw from it, and if anybody comes up out of it, be civil.
  if crown_taken
    fal_green_keeper: You went down and came back another way, they say. Well. It's still here if you want it. I've put a bench by it. Be civil when you get there, that's all I ask.
  else
    fal_green_keeper: Nobody ever has come up. But my mother kept a clean cup on the wall for sixty years in case, and so do I.
