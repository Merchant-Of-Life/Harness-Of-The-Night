# Harness of the Night!


A 2D top-down wave survival game built in **Godot 4.7.2** (GDScript, Compatibility renderer)

**[Play on itch.io](https://merchant-of-life.itch.io/harness-of-the-night)** *(HTML5, requires WebGL2)*

| Title Screen | In-Game | Game Over |
| :---: | :---: | :---: |
| <img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/ff5779af-26a3-4fa4-8425-f97a4fcb1111" /> | <img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/38e052ea-3c42-4ad3-afda-f60d65b46438" /> | <img width="1920" height="1080" alt="image"  src="https://github.com/user-attachments/assets/c90428a5-571d-4127-aa09-dcda61aa1ba1" /> |

## Controls

| Action | Input |
| :--- | :--- |
| Move | `W` `A` `S` `D` or Arrow Keys |
| Aim | Mouse |
| Cast | Left Mouse Button (click or hold) |
| Recharge | `R` (auto-recharges at `0`) |
| Dash | `Space` |
| Pause | `Esc` |

## What's in the Game

- **Modes:** **Quick** (10 min), **Standard** (20 min), and **Endless** (You Survive As Long as you can <img width="20" height="20" alt="image" src="https://github.com/user-attachments/assets/36926cfe-9d2d-4b5b-a923-b4e0b6dba6ce" />).
- **Orbiting book:** magic book orbits 360° around the Huntress toward the cursor, firing 6-charge fireballs (`0.25s` cooldown) with a `1.2s` close/open recharge.
- **Darkness & Infinite Map:** `CanvasModulate` keeps the graveyard pitch-dark outside your `PointLight2D` lantern, fireballs, and Soul Shards. Ground tiles and Y-sorted obstacles (trees, gravestones, obelisks, coffins, pillars) generate infinitely around you and clean up when far off-screen.
- **Enemies:**
  - **Bats** fly over obstacles straight at you and self-destruct on contact (`10` HP → `20` HP at `4:00`).
  - **Reapers** spawn from `2:00` onward, collide with obstacles, stop at range, and fire crimson bolts (`20` HP → `50` HP by `6:00`).
- **23 Double-Edged Skills:** Defeated enemies drop magnetized Soul Shards. Leveling up opens *"Choose Your Light"* with 3 cards from 6 branches (**Pyromancy**, **Grimoire Mastery**, **Lantern & Soul**, **Shadow Step**, **Blood & Vitality**, **Abyssal Pact**) and every upgrade has a trade-off.

## Project Layout

```text
res://
├── addons/godot_super-wakatime/   # Wakatime tracking plugin
├── assets/                        # Pixel art sprites, tilesets & fonts
├── scenes/                        # main, player, enemy base class, bat, reaper, projectiles, SoulShard
├── scripts/                       # GameData autoload & SkillData (23-skill pool)
└── ui/                            # main_menu, signal-driven HUD, pause, level_up, game_over, victory
```

- `Bat` and `Reaper` extend `Enemy` (`scenes/enemy.gd`) for shared HP, Burn/Curse status effects, knockback, death, and Soul Shard drops.
- `ui/hud.gd` updates strictly via `Player` signals (`hp_changed`, `ammo_changed`, `xp_changed`).

## AI Disclosure
**AI** Was only used for **Research** and as a **Tutor**

## Roadmap

- [x] Dark night arena, infinite graveyard, Huntress movement/dash, iframes & 360° grimoire
- [x] Animated title menu, Quick / Standard / Endless modes, HUD, Pause, Game Over & Victory
- [x] Soul Shards, `"Choose Your Light"` level-up cards, Bats, Reapers & 23-skill trade-off pool
- [x] **Build Cap & Fusions:** 6-slot skill cap, ~subskills, and combo fusions~
- [ ] **Boss Arenas & Enemies:** More ground enemies and timed lockdown boss fights (`5:00` & `7:00` in Quick)
- [ ] **Character & Weapon Select:** Redraw the Main Player and The Book
- [ ] **Redraw the whole game:** pain and suffering from redrawing the whole game
- [ ] **Add Teto:** make Teto and make her shoot baguette <img width="48" height="20" alt="image" src="https://github.com/user-attachments/assets/c6ed2ac7-22b0-42a3-8862-410fd96013ab" />
- [ ] **Add Chests:** Treasure chests that either eat you or give you souls
- [ ] **Add achievements:** I got no idea yet what achievements to make
- [ ] **Story?:** I guess the Player get isekai'd from the real world
- [x] **~Polish~& Audio:** ~Spell particles, enemy hit flashes, screen shake~, SFX, ~and music~
- [ ] **Desktop Exports:** Linux and Windows builds alongside HTML5
