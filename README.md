# Harness of the Night!

A 2D top-down wave survival game I'm making in Godot 4.8 (at first godot 4.7 but i upgraded) (GDScript, Compatibility renderer).

[Play on itch.io](https://merchant-of-life.itch.io/harness-of-the-night) (HTML5, needs WebGL2)

| Title Screen | In-Game | Game Over |
| :---: | :---: | :---: |
| <img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/ff5779af-26a3-4fa4-8425-f97a4fcb1111" /> | <img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/38e052ea-3c42-4ad3-afda-f60d65b46438" /> | <img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/c90428a5-571d-4127-aa09-dcda61aa1ba1" /> |

## What changed since the last Taiyaki ship

- Added a 6-slot skill cap so you can't become an unstoppable god on accident. You can see all your equipped skills in the pause menu now, and once the 6 slots are full, level-ups just upgrade what you already have.
- Tuned the game to be less brutal: bumped player HP up to 40 (4 hearts), slowed enemies down, increased the spawn timer, and cut reload time from 1.2s to 0.9s.
- Redid the UI with custom fonts (MiniCard and MiniSerif) and one shared theme across the main menu, pause menu, HUD, game over, and victory screens.
- Redesigned the pause menu overlay with skill slot cards and turned the "Choose Your Light" level-up choices into tarot-style cards.
- Wired up a bunch of SFX: hover, confirm, cancel, and open sounds on the pause menu, instant level-up SFX, plus shooting, hitting enemies, reloading, dashing, and enemy death sounds.
- Restored ui/main_menu.tscn from an older commit after it randomly disappeared on me. gen why does it even happen

## Controls

- WASD or Arrow Keys to move
- Mouse to aim
- Left Click (click or hold) to cast
- R to recharge (auto-recharges at 0)
- Space to dash
- Esc to pause

## What's in the game

There are 3 modes: **RUSH** (10 min), **TRIAL** (20 min), and **BOUNDLESS** (survive as long as you can <img width="20" height="20" alt="image" src="https://github.com/user-attachments/assets/36926cfe-9d2d-4b5b-a923-b4e0b6dba6ce" />).

You play with a magic book orbiting 360° around you toward the cursor. It holds 6 fireball charges (0.25s cooldown) and closes/opens in 0.9s to recharge. The graveyard is pitch-dark outside your lantern, fireballs, and soul shards, and the ground and obstacles (trees, gravestones, obelisks, coffins, pillars) generate infinitely around you and clean themselves up once they're far off-screen.

So far there are two enemies:
- **Bats** fly straight over obstacles and self-destruct on contact (10 HP, jumps to 20 HP at 4 min).
- **Reapers** show up at 2:00, bump into obstacles, stop at range, and fire crimson bolts (20 HP, scales up to 50 HP by 6 min).

Dead enemies drop soul Shards. Leveling up pauses the run with "Choose Your Light", giving you 3 cards from 6 branches (Pyromancy, Grimoire Mastery, Lantern & Soul, Shadow Step, Blood & Vitality, Abyssal Pact). There are 23 skills total, and every single one has a down side.

## Project layout
```
res://
├── addons/godot_super-wakatime/   # Wakatime tracking plugin
├── assets/                        # sprites, tilesets, fonts, audio
├── scenes/                        # main, player, enemy base, bat, reaper, projectiles, soul shard
├── scripts/                       # GameData autoload & SkillData (23 skills)
└── ui/                            # main menu, HUD, pause, level up, game over, victory, gothic_theme.tres
```
Bat and Reaper both extend Enemy (scenes/enemy.gd) for shared HP, Burn/Curse, knockback, death, and Soul Shard drops. ui/hud.gd only updates from Player signals (hp_changed, ammo_changed, xp_changed).

## AI disclosure

AI was only used for research and as a tutor.

## Roadmap

* [x] Dark night arena, infinite graveyard, movement/dash, iframes & 360° book
* [x] Animated title menu, Quick / Standard / Endless modes, HUD, pause, game over & victory
* [x] Soul Shards, "Choose Your Light" level-up cards, bats, reapers & 23 trade-off skills
* [x] 6-slot skill cap and pause menu skill slots
* [x] Full UI theme redesign, custom fonts & tarot level-up cards
* [x] Core combat & UI SFX (cast, hit, dash, reload, enemy death, menu & level-up)
* [ ] More ground enemies & timed lockdown boss fights (5:00 & 7:00 in Quick)
* [ ] Loading screen between mode select and starting a run
* [ ] Redraw the player and the book
* [ ] Redraw the whole game (pain and suffering, well it is mostly done lowkey )
* [ ] Add Teto and make her shoot baguettes 
* [ ] Treasure chests that either eat you or give you souls
* [ ] Achievements (still have no idea what to make)
* [ ] Story? I guess the player gets isekai'd from the real world
* [ ] Remaining SFX (shard pickup chime, game over/victory sounds), spooky creapy sounds & soundtrack
* [ ] Linux and Windows builds alongside HTML5
