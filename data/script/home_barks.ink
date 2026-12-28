# What is said in a house of one's own, and about it in the street. In the house: those who
# are at home (`home_corwin` ...), to themselves in a bubble or when they are spoken to (each
# line once, until all were heard). In the town: the neighbours. `home_is_<tag>` is set when
# there is such a thing in the house, `home_win_<tag>` when it stands in the window (the tags
# are in data/db/home.db); home_bare and home_many go by how much there is.

[bark home_corwin_any]
who = home_corwin
where = home
script:
  I've sharpened your kitchen knife. It was a disgrace.
  Sleep well? I had the floor. I like the floor. It doesn't creak.
  I checked the lock. A child could open it. I've put a chair behind it at night.
  Somebody's at the door every hour. I tell them you're out.
  I peeled some turnips. That was at noon. I'm still not sure why.
  I had a house once. I gave it to my sister. She painted it yellow.

[bark home_corwin_bare]
who = home_corwin
where = home
when = home_bare
script:
  You could drill a company in here. There's nothing to trip over.
  I've been in cells with more furniture than this.

[bark home_corwin_things]
who = home_corwin
where = home
when = home_is_armour
script:
  Who's the fellow in the corner? I said good morning to him twice.

[bark home_corwin_arms]
who = home_corwin
where = home
when = home_is_weapons
script:
  Those swords are blunt. I tried them on the bread.

[bark home_corwin_chair]
who = home_corwin
where = home
when = home_is_armchair
script:
  I sat down in that armchair to try it. That was yesterday.

[bark home_corwin_cat]
who = home_corwin
where = home
when = home_is_cat
script:
  That cat walked over my shield and lay down in it. I needed it, but I didn't like to ask.

[bark home_saffi_any]
who = home_saffi
where = home
script:
  I counted the floorboards. It's an odd number. I don't mind. I only noticed.
  Is there a system to your cupboards? I have made one. There's a list on the inside of the door.
  At home somebody else shut the windows at night. I've learned how it's done. You push.
  I made tea. It went wrong. Don't look in the pot.
  The people next door have an argument every day at four. She's right, mostly.
  I wrote nine pages this morning, and there's ink on your sill. I'm sorry about the sill.

[bark home_saffi_bare]
who = home_saffi
where = home
when = home_bare
script:
  It echoes. Say something long.
  I made a list of what you need. It's two pages. Number one is "a chair".

[bark home_saffi_books]
who = home_saffi
where = home
when = home_is_book
script:
  I've put your books in order. You had a cookbook next to a prayer book.
  Somebody has written in the margins of your books. Most of it is wrong. I've corrected it.

[bark home_saffi_clock]
who = home_saffi
where = home
when = home_is_clock
script:
  Your clock is nine minutes slow. I've told it.

[bark home_saffi_carpet]
who = home_saffi
where = home
when = home_is_globe
script:
  They've put Zahirat in the sea on your globe. In the SEA.

[bark home_elowen_any]
who = home_elowen
where = home
script:
  The beam over your door was an oak. It is still a little surprised.
  I slept with the window open. A moth came in, and then a drunk man asked me the way.
  I do not dislike walls. I only want to know where the door is.
  I have swept. There was a spider. I have carried her outside twice now.
  Your neighbour asked me how old I am. I told her. She has gone to sit down.
  It rained, and I stood under your roof and listened. I had not done that before.

[bark home_elowen_plant]
who = home_elowen
where = home
when = home_is_plant
script:
  I have moved your plant into the light. You had put it where it looked pretty.
  You have been giving it too much water. It was too polite to say so.

[bark home_elowen_bare]
who = home_elowen
where = home
when = home_bare
script:
  It is a good room. I would put nothing in it. But I am told that people need chairs.

[bark home_elowen_music]
who = home_elowen
where = home
when = home_is_music
script:
  This harp was made by someone I knew. He would be cross about the string.

[bark home_elowen_trophy]
who = home_elowen
where = home
when = home_is_trophy
script:
  You have put a head on the wall. I turn my chair the other way. It is quite all right.

[bark home_brakka_any]
who = home_brakka
where = home
script:
  I fixed your door! It didn't stick because it was broken. It stuck because it was SHY.
  I knocked on all your walls. Two of them are proper walls.
  The fellow from next door came round to complain. We had a lovely talk. He's lending me a saw.
  I broke a cup. I'm telling you now, so that you can't take me to court later.
  Your chimney pulls to the left. I could take it down. Only take a day. Two days.
  I tried the bed. It was a very nice bed.

[bark home_brakka_stove]
who = home_brakka
where = home
when = home_is_stove
script:
  Now THAT is a stove! Look at the door on it! My uncle makes the hinges!

[bark home_brakka_anvil]
who = home_brakka
where = home
when = home_is_anvil
script:
  You put an ANVIL in the house. I've never been so proud of anyone.

[bark home_brakka_bath]
who = home_brakka
where = home
when = home_is_bath
script:
  I had a bath. There's some water on the floor. There's a lot of water on the floor.

[bark home_brakka_bare]
who = home_brakka
where = home
when = home_bare
script:
  Where do you SIT? Dvarrin prisons have a bench!

[bark home_nib_any]
who = home_nib
where = home
script:
  Nib found a loose board. There is nothing under it. There is something under it NOW.
  Nib slept in the drawer. Good drawer. Nib gives it four flies out of five.
  Big folk doors have such big handles. Nib had to jump.
  Somebody left a pie on a windowsill. Not this windowsill. Do not ask Nib about it.
  Nib made a poem about your house. It rhymes with mouse. Then Nib stopped.
  Nib only looked in the cupboards to see if anyone was in there.

[bark home_nib_bath]
who = home_nib
where = home
when = home_is_bath
script:
  You have a POND! In the HOUSE! Nib takes back everything.

[bark home_nib_lily]
who = home_nib
where = home
when = home_is_flowers
script:
  Nib sat beside the flower for a bit. It was nearly like something.

[bark home_nib_chest]
who = home_nib
where = home
when = home_is_chest
script:
  Nib did not open the chest. Nib knows the lock is a Number Four, but Nib did not open it.

[bark home_nib_fish]
who = home_nib
where = home
when = home_is_fish
script:
  The fish on the board looks like Nib's landlord. Nib owes him money.

[bark home_mari_any]
who = home_mari
where = home
script:
  A boy threw a ball at the window and then said he was sorry. Is that a custom?
  I have eaten bread with butter. Why did nobody tell me about butter?
  It has rained for an hour. I went out to look at it, and then I went out again.
  I tried to light the fire. I believe I have now met everyone in the street.
  In Asterane our houses had no kitchens. I see now what was wrong with us.
  Somebody asked me if I live here. I said I was not sure. They gave me an egg.

[bark home_mari_cat]
who = home_mari
where = home
when = home_is_cat
script:
  It sat down on me. I have not moved since ten o'clock. I did not want to be rude.

[bark home_mari_mirror]
who = home_mari
where = home
when = home_is_mirror
script:
  I can see the bed through myself in your mirror. It needs making.

[bark home_mari_horse]
who = home_mari
where = home
when = home_is_horse
script:
  I rode the small horse. It does not go anywhere. I stayed on for quite some time.

[bark home_mari_books]
who = home_mari
where = home
when = home_is_book
script:
  Two of your books are about my country. In one of them we had wings.

[bark home_isolde_any]
who = home_isolde
where = home
script:
  Quiet house. Good.
  I took the bed by the door. Habit.
  The woman opposite waves at me. I waved back. I don't know what happens now.
  I cooked. There's some left.
  Two ways in. I'd brick up the window.

# ---------------------------------------------------------------- the cat (told, not spoken)

[bark home_cat_any]
who = home_cat
where = home
how = home
script:
  The cat looks at you, and then at its dish. The dish is not empty. That isn't the point.
  You scratch it behind the ear. It allows four scratches and bites on the fifth.
  It is asleep with one eye open.
  It rolls over and shows you its belly. You know better by now.
  The cat walks to the door. You open it. The cat looks at the weather and walks back.
  There is half a mouse beside it. It has kept you the better half.
  It washes one leg with great care and forgets the other three.
  It has been in the flour. There are white paw prints as far as the bed.
  It is purring. You haven't done anything yet.
  It stares at the empty corner of the room. You look too. There's nothing there.

[bark home_cat_basket]
who = home_cat
where = home
how = home
when = home_is_basket
script:
  It sits next to the basket you bought for it.
  It is in the basket at last. When you look, it gets out again.

[bark home_cat_fish]
who = home_cat
where = home
how = home
when = home_is_fish
script:
  It is looking up at the fish on the wall. It has been looking up all day.

# ---------------------------------------------------------------- the neighbours

[bark home_street_any]
who = folk child elder
where = brf hcl psb zah lst
how = near
when = home_here
script:
  You've bought the empty place, haven't you? I saw you carry a table.
  You're the new neighbour. Your chimney smokes. I'm only saying.
  Somebody has post for you. I told him to put it on the mat.
  I looked in at your window. I wasn't being nosy. I was being tall.
  My boy says you've got a sword in there. Is that right?
  You were away a long time. I took your shutters in when it blew.

[bark home_street_bare]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_here and home_bare
script:
  I looked in at your window. There's nothing in there. Have you been robbed?

[bark home_street_plant]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_win_plant
script:
  That's a nice plant in your window. It wants turning round now and then.
  What do you give that plant? Mine just sits there and hates me.

[bark home_street_lamp]
who = folk elder guard
where = brf hcl psb zah lst
how = near
when = home_win_lamp and night
script:
  I can see your lamp from the end of the street. I find my own door by it now.

[bark home_street_armour]
who = folk elder child
where = brf hcl psb zah lst
how = near
when = home_win_armour
script:
  There's a knight standing in your window. He's been there all week. Is he all right?

[bark home_street_chest]
who = folk rogue
where = brf hcl psb zah lst
how = near
when = home_win_chest
script:
  You've put your chest right behind the window. I'd move that, if I were you.

[bark home_street_book]
who = folk elder learned
where = brf hcl psb zah lst
how = near
when = home_win_book
script:
  All those books in your window! Have you read them, or did they come with the shelf?

[bark home_street_bath]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_win_bath
script:
  You've put the bath under the window. We're all being very good about it.

[bark home_street_bed]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_win_bed
script:
  Your bed's under the window, isn't it? You talk in your sleep. Something about lamps.

[bark home_street_curtain]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_win_curtain
script:
  Nice curtains. You can't see a thing through them. I tried from both sides.

[bark home_street_horse]
who = child
where = brf hcl psb zah lst
how = near
when = home_win_horse
script:
  You've got a horse in your window! Can I have a go? I'll only have one go.

[bark home_street_clock]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_win_clock
script:
  I set my day by the clock in your window. I've been late for everything since.

[bark home_street_anvil]
who = folk elder
where = brf hcl psb zah lst
how = near
when = home_is_anvil and home_here
script:
  Was that you, hammering? My plates walked off the shelf.

[bark home_street_cat]
who = folk elder child
where = brf hcl psb zah lst
how = near
when = home_is_cat and home_here
script:
  Is that your cat? It has breakfast at ours. And at the house next to ours.
