# Inksaga

A turn-based RPG for Rosie on eros (e-ink). Read `docs/PLAN.md` first: it says how the
project is laid out and who owns which files.

- `docs/WORLD.md`, `docs/STORY.md`: the canon. Content must agree with them.
- `docs/CONTENT.md`: the data formats (maps, people, the script language, quests).
- `docs/ART.md`: the sprite format and style. `docs/BESTIARY.md`: the monsters.
- Check content with `cargo run --bin inkcheck` (0 errors is the bar);
  look at sprites with `python3 tools/sheet.py out.png data/sprites/x.spr`.
- `cargo test` runs the checker over all content and plays through the game headlessly.
- The game logic (`src/game.rs` and below) never touches the device; `src/main.rs` does.
- Build for the device: `cargo build --release --target armv7-unknown-linux-musleabihf`.
