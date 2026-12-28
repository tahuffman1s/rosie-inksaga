# People who sell a house, and what goes into one; and those who are at home in it
# (src/game/home.rs). `home buy_x` hands the house over and sets home_own_x.

# ---------------------------------------------------------------- Brindleford: the cottage

[npc home_len]
name = Len Harbin
sprite = char.elder_m
face = face.folk.elder_m.2
script:
  if !home_len_met
    set home_len_met
    * An old man is standing by the door of a small cottage. He has a key in his hand, and he is looking up at the roof.
    home_len: You're not from the tile-maker, are you? No. He said Tuesday. He didn't say which one.
    choice
      "What's wrong with the roof?"
        home_len: It drips. Only in one place, by the left wall. We've had a bucket under it since the wedding.
      "Is this your house?"
        home_len: Forty-one years. I drove a cart, so I wasn't in it much. Berta was.
      "Good day to you, too."
        home_len: Ha. Berta always said I start in the middle.
    home_len: My daughter wants me to come and live with her in Netherby. She has three boys and one spare bed, and I'm told I snore.
    home_len: So it's for sale. Three hundred and fifty gold.
  else
    home_len: He still hasn't come, the tile-maker. Three hundred and fifty, and the bucket stays.
  choice
    "Here. Three hundred and fifty." if gold >= 350
      gold -350
      * He counts it twice. The second time he isn't really counting.
      home_len: That's right. Now, the key. It sticks. You lift the door a bit with your foot, like that, and then it turns.
      * The door opens. He pulls it shut again without looking in.
      home_len: I left the kitchen table. It won't go through the door. I don't know how it ever got in. And that's Berta's geranium. It likes cold tea.
      give home_table_plain
      give home_geranium
      home buy_brf
      * He takes a small bag and walks as far as the bean-field. Then he comes back for his hat.
    "Can I see inside?"
      * One room, with a hearth and two windows. Somebody has swept it. By the left wall there is a bucket with an inch of water in it.
      home_len: That's all there is. You can hear the river at night.
    "Is there anything else wrong with it?"
      home_len: The smith starts at five in the morning, and you hear it over the water. Berta threw a boot at her once. It didn't get across.
    "Not today."
      home_len: No hurry. I'm in no hurry. It's my daughter who's in a hurry.

[npc home_tib]
name = Tib Cole
sprite = char.farmer
face = face.folk.farmer.3
script:
  if home_own_brf and !home_tib_len
    set home_tib_len
    home_tib: You've got Len's cottage? I made that table. I built it in there, one wet week. He's been wondering for forty years how it got through the door.
    choice
      "Did you never tell him?"
        home_tib: He never asked ME.
      "I need a few things."
        home_tib: You need all of it. He took the chairs.
  else
    home_tib: Mind the shavings. Chairs, chests, beds. If it's got legs, I made it.
  choice
    "What have you got?"
      shop home_shop_tib
    "Do you ever make anything without legs?"
      home_tib: Coffins. But I don't put those out on market days.
    "Good day."

# ---------------------------------------------------------------- Highcalder: over the candles

[npc home_wax]
name = Horace Wax
sprite = char.noble_m
face = face.folk.noble_m.3
script:
  if !home_wax_met
    set home_wax_met
    * A thin man is coming down the stairs with a box of ledgers. He puts it down, and it is clear that he will not pick it up again soon.
    home_wax: Wax. I'm the other half of the sign. She makes them, and I count them. I live upstairs. Well, I did, until Friday.
    choice
      "Why are you moving out?"
        home_wax: Smell my sleeve. Go on.
        * It smells of beeswax, tallow and rose oil.
        home_wax: Twenty-two years. I can't smell it any more. But I'm getting married in the autumn, and she can.
      "Do you and Mistress Wicke get on?"
        home_wax: We haven't agreed on anything since the price of wick went up. It's a very good business.
      "Do you want a hand with that box?"
        home_wax: Would you? Just to the door. ...Thank you. You're the first one today who asked. Tam only watched.
    home_wax: The rooms are for sale, if you hear of anyone. Two of them, three windows, twelve hundred gold.
  else
    home_wax: Fourteen boxes so far. I didn't think I owned fourteen boxes of anything. The rooms are twelve hundred, if you want them.
  choice
    "I'll take them. Twelve hundred." if gold >= 1200
      gold -1200
      * He writes it down in one of the ledgers before he touches the money.
      home_wax: There. The third step from the top is loose, and so is the banister. If you have hold of one, don't trust the other.
      home_wax: These two are from the shop. She'll say I stole them. I'm in the books for half of it, so I stole one.
      give home_candle 2
      home buy_hcl
      * You carry the last box to the door with him. He is out of breath, and he is whistling.
    "What's wrong with them?"
      home_wax: The smell. I said. And when she pours, the floor gets warm. In January you'll thank her. In August you'll sleep on the roof.
    "That's a lot of money."
      home_wax: It's Highcalder. A man on King's Hill pays that for a place to keep his hats.
    "Good luck with the boxes."
      home_wax: Ten more. No. Eleven. There's the cheese.

[npc home_garrod]
name = Anselm Garrod
sprite = char.innkeeper
face = face.folk.innkeeper.5
script:
  if home_garrod_met
    home_garrod: Beds and tables with me. Paper and paint with Minna. If you want both, we'll have to talk to each other.
  else
    set home_garrod_met
    home_garrod: Garrod. That's my daughter over there. We're not speaking.
    home_minna: We are speaking. He said the rose paper won't sell. I've sold eleven rolls since Monday.
    home_garrod: To one woman.
    home_minna: She has a big house.
  choice
    "Show me what you have."
      shop home_shop_garrod
    "Why aren't you speaking?"
      home_garrod: She wants to paint the sign. It says "Garrod and Daughter". She wants it the other way round.
    "Another time."

[npc home_minna]
name = Minna Garrod
sprite = char.villager_f
face = face.folk.villager_f.4
script:
  if home_minna_met
    home_minna: Don't lean on that wall. It isn't dry.
  else
    set home_minna_met
    home_minna: Careful, wet paint. No, the other side. Oh. Never mind, it'll brush off.
    * It does not brush off.
  choice
    "What's on the walls these days?"
      shop home_shop_minna
    "Did you really sell eleven rolls to one woman?"
      home_minna: She started in the hall and couldn't stop. She did the inside of the cupboards. Her husband sleeps at his brother's now.
    "I'll be careful."

# ---------------------------------------------------------------- Port Sable: the loft

[npc home_ebba]
name = Ebba Strand
sprite = char.elder_f
face = face.folk.elder_f.4
script:
  if !home_ebba_met
    set home_ebba_met
    home_ebba: You there. You've got good eyes. Is that gull sitting on my ladder?
    choice
      "Yes. And he's looking at you."
        home_ebba: I know that. It's always the same one. I only wondered if he'd brought his wife.
      "There's no gull."
        home_ebba: No? Then it's a rag. I've been talking to a rag all morning.
      "Do you need help up there?"
        home_ebba: I need new knees. Have you got any?
    home_ebba: I made nets up in that loft for thirty-eight years. Now I can't see the knots, and I can't get up the ladder. So there it sits, and the gulls think it's theirs.
    home_ebba: It's the biggest room on the harbour. Twenty-four hundred, and I won't haggle, because I don't enjoy it.
  else
    home_ebba: Is that you? The one with the eyes? Twenty-four hundred, and the loft's yours.
  choice
    "Twenty-four hundred it is." if gold >= 2400
      gold -2400
      * She runs her thumb over every coin. It takes a while.
      home_ebba: All good. Now listen. There are two doors up there. One has a ladder behind it. The other one is for the hoist, and there's nothing behind it.
      home_ebba: My brother mixed them up once. He's fine. It was a Friday, so he landed on cod.
      give home_lamp_ship
      home buy_psb
      home_ebba: And feed that gull something, or he'll knock on the glass.
    "What's it like up there?"
      home_ebba: It smells of tar and fish. When the wind's in the south the whole floor moves. You'll sleep like a baby, or you'll be sick.
    "Where will you go?"
      home_ebba: Two streets up, to my niece. Ground floor. I've been wanting to live on a ground floor since I was sixty.
    "I'll think it over."
      home_ebba: Think away. Mind the gull.

[npc home_teague]
name = Cathal Teague
sprite = char.sailor
face = face.folk.sailor.5
script:
  if !home_teague_met
    set home_teague_met
    home_teague: Bunk from the Three Sisters. Lantern from the Three Sisters. That's half her galley you're standing on.
    choice
      "What happened to her?"
        home_teague: Nothing happened to her! She was old. I break up old ships. People hear "ship" and "broken" and they take their hats off.
      "You sell ships in pieces?"
        home_teague: It's the only way anyone can afford one.
  else
    home_teague: I had a figurehead yesterday. A lady with a fish. Somebody bought it for his mother-in-law.
  choice
    "Let me see."
      shop home_shop_teague
    "No, thank you."
      home_teague: That's what you say now. Wait until you've slept in a bunk with a board on it.

# ---------------------------------------------------------------- Zahirat: the blue door

[npc home_firuzeh]
name = Firuzeh
sprite = char.qasrethi_f
face = face.folk.qasrethi_f.3
script:
  if !home_firuzeh_met
    set home_firuzeh_met
    home_firuzeh: Tell me honestly. What colour is this door?
    choice
      "Blue."
        home_firuzeh: Thank you! Blue! Navid says it's green. He painted it himself, and he says it's green.
      "Greenish?"
        home_firuzeh: Did Navid send you?
      "Why do you ask?"
        home_firuzeh: Because four grown people have not talked about anything else since the funeral.
    home_firuzeh: It was our grandmother's house. She left it to all of us, so each of us owns one wall. I have the one with the crack.
    home_firuzeh: Nobody can live in it, because nobody will let the others live in it. So we'll sell. Nineteen hundred.
  else
    home_firuzeh: Still blue? Good. Nineteen hundred, and you own all four walls.
  choice
    "Nineteen hundred. All four walls." if gold >= 1900
      gold -1900
      * She divides it into four piles on the doorstep, and then counts her own again.
      home_firuzeh: There's a pool in the middle of the floor. You'll walk into it once, in the dark. We all have. Grandmother did it with a tray.
      home_firuzeh: Her tea table is yours too. Navid and I both wanted it, so now nobody gets it.
      give home_table_tea
      home buy_zah
      home_firuzeh: You can paint the door if you want. Please send Navid a letter if you do.
    "Is there anything wrong with it?"
      home_firuzeh: The roof is flat, so the whole street dries its washing up there. They'll ask first. No, they won't.
    "What was she like?"
      home_firuzeh: Small, and loud. She sat right here and told people that their shoes were ugly. The street is very quiet now.
    "I have to think about it."

[npc home_cyrus]
name = Cyrus the Carpet-Seller
sprite = char.qasrethi_m
face = face.folk.qasrethi_m.4
script:
  if !home_cyrus_met
    set home_cyrus_met
    home_cyrus: Take your boots off! ...No? Then please walk round it.
    choice
      "Sorry."
        home_cyrus: It's all right. My own son walked over it with a donkey.
      "Why is it on the ground, then?"
        home_cyrus: Because it's a carpet!
  else
    home_cyrus: Ah, the boots! Good evening, boots.
  choice
    "What are you selling?"
      shop home_shop_cyrus
    "I'll walk round it."
      home_cyrus: You see? A polite person.

# ---------------------------------------------------------------- Lastlight: nobody's house

[npc home_ottmar]
name = Ottmar Reik
sprite = char.elder_m
face = face.folk.elder_m.5
script:
  if !home_ottmar_met
    set home_ottmar_met
    * A man in a fur hat is trying keys in the door of a small house. He has about forty of them on a ring.
    home_ottmar: Not that one either. I look after the keys of the town. This house isn't in my book. I didn't know it was here until I walked into it.
    choice
      "Whose is it?"
        home_ottmar: Somebody paid the chimney tax on it for thirty years. I have every receipt. Where the name should be, the paper is white.
      "Is anyone inside?"
        home_ottmar: No. I looked through the window. The table's laid for two.
    * The next key fits.
    home_ottmar: There was soup on the stove when I found it. Still warm. I ate it. I shouldn't have, but I had been out since four.
    home_ottmar: The council wants it lived in. An empty house draws the white, they say. Nine hundred, and it goes to the lamp fund.
  else
    home_ottmar: It's still standing. I came to check. Nine hundred, for the lamp fund.
  choice
    "Nine hundred, for the lamps." if gold >= 900
      gold -900
      home_ottmar: Thank you. That's oil until spring.
      home_ottmar: One corner of the room is white. Don't put anything there that you're fond of. It hasn't moved since autumn. I measured it with string.
      home_ottmar: And leave a lamp in the window when you go out. I count them at night from the wall. It's easier for me if there's one more.
      give home_lamp_stand
      home buy_lst
      * He takes the key off the ring and writes your name in the book. He blows on it for a long time, until it is dry.
    "What happened to the people who lived here?"
      home_ottmar: I don't know that there were any. That's how it goes, isn't it? I found a child's shoe under the bench. I put it on the shelf in my office. If somebody asks for it, I'll know.
    "Is it warm, at least?"
      home_ottmar: No. By the white corner it's colder than outside. Bring a stove, and a hat.
    "I don't like it."
      home_ottmar: No. Nor do I.

# ---------------------------------------------------------------- the cat

[npc home_cat]
name = The Cat
sprite = char.cat
face = face.folk.cat.1
script:
  if home_cat_met
    home talk
  else
    set home_cat_met
    * There is a cat in the house. The windows are shut, and so was the door.
    * It looks at you as if you were late.
    choice
      "Out you go."
        * You put it outside and shut the door. It does not complain. It sits down on the step.
        home cat_out
      "All right. You can stay."
        * The cat was not asking.
      "How did you get in?"
        * It yawns. It has most of its teeth.

[script home_morning]
script:
  if rand < 20
    * You wake up at seven. For a moment you don't know which bed you are in. Then you do.
  elif rand < 25
    * Morning. You slept on your arm, and now it belongs to somebody else.
  elif rand < 33 and home_is_cat
    * You wake up on the edge of the bed. The cat has the rest of it.
  elif rand < 40
    * It is light. Somebody goes past the window with a handcart and a bad cough.
  elif rand < 50
    * You sleep until seven without waking up once.
  else
    * Seven o'clock. Everyone is rested, and nobody had to pay for the towels.

[script home_evening]
script:
  if rand < 40
    * You lie down with your boots on, only for a minute. When you open your eyes the lamps are lit outside.
  elif rand < 50
    * It is evening. Your hair is flat on one side.
  else
    * You sleep the afternoon away. It is dark when you sit up, and you are hungry.

# ---------------------------------------------------------------- the others, at home

[npc home_corwin]
name = Corwin
sprite = char.corwin
face = face.corwin
script:
  home talk

[npc home_saffi]
name = Saffi
sprite = char.saffi
face = face.saffi
script:
  home talk

[npc home_elowen]
name = Elowen
sprite = char.elowen
face = face.elowen
script:
  home talk

[npc home_brakka]
name = Brakka
sprite = char.brakka
face = face.brakka
script:
  home talk

[npc home_nib]
name = Nib
sprite = char.nib
face = face.nib
script:
  home talk

[npc home_mari]
name = Mari
sprite = char.mari
face = face.mari
script:
  home talk

[npc home_isolde]
name = Dame Isolde
sprite = char.isolde
face = face.isolde
script:
  home talk
