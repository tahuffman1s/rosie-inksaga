# Inksaga: The Palimpsest Crown

An old-school, turn-based fantasy RPG for [Rosie](https://github.com/tahuffman1s/rosie) on eros
(PocketBook InkPad Lite), made for the page it is played on: crisp, animated pixels in black and white dots,
a serif face for the story, and controls no other screen would suggest.

The world of Aumeren is a manuscript. Magic is writing, death is being read to the end, and
something is scraping the page clean. You are Wren, a lamplighter with no name in the Margin:
the one person who remembers what is erased.

## Playing

| You do | The game does |
|---|---|
| Tap a tile | The company walks there. Tap a person to speak, a chest to open it |
| Swipe on the map | Walk that way to the edge of the page, and turn it |
| **Draw a glyph** over a foe | Cast the spell whose glyph it is; a fair hand strikes harder, and the size of the glyph picks the lesser or greater spell. *Skills* shows every glyph |
| Draw a stroke across a foe | Strike it |
| **Scribble** on a wall | A rubbing: hidden ghost-text shows through |
| **Turn the reader upside down** at a thin place | Pass through the page to the Verso, and play with the reader held that way |
| Page forward | Read on; confirm; in battle, the same orders again |
| Page back | Back; the menu (party, items, quests, map, options) |

The clock and the moon are the real ones: night falls when it does, and the full moon swells
Dusk and Leaf magic. The front light dims in caves (it can be told not to). The game saves at
every door, at inns, and when the reader sleeps.

Ten Quires, seven companions, three guilds, three endings. No network, no sound.

## Building

    cargo test                                   # checks all content, walks the story to its end
    cargo run --bin inkcheck                     # the content checker; `inkcheck story` walks the tale
    cargo run --bin inkshot -- commands.txt      # play without a device, write pictures
    cargo build --release --target armv7-unknown-linux-musleabihf

`docs/PLAN.md` says how the project is laid out; `docs/WORLD.md` and `docs/STORY.md` are the
canon; `docs/CONTENT.md` and `docs/ART.md` are the formats everything is written in. All of
the game's content (maps, people, dialogue, monsters, art) is text under `data/`.

It needs the `raw_touch` hook of the Rosie SDK (`rosie-app`), which follows the finger.

Licence: AGPL-3.0-or-later, like Rosie.
