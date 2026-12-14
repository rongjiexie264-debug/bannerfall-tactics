# Bannerfall Tactics

[![make.fun bounty](https://make.fun/badge/best-turn-based-tactics-game-20261213-1600.svg)](https://make.fun/bounty/best-turn-based-tactics-game-20261213-1600)
[![rank](https://make.fun/badge/best-turn-based-tactics-game-20261213-1600/rongjiexie264-debug/bannerfall-tactics/rank.svg)](https://make.fun/bounty/best-turn-based-tactics-game-20261213-1600)
[![reward](https://make.fun/badge/best-turn-based-tactics-game-20261213-1600/rongjiexie264-debug/bannerfall-tactics/reward.svg)](https://make.fun/bounty/best-turn-based-tactics-game-20261213-1600)

Built for [make.fun bounties](https://make.fun/bounties) — *Make the best
turn-based tactics game*.

A complete, original turn-based tactics campaign for the desktop browser.
Five heroes — **Knight, Swordsman, Archer, Lancer, Mage** — fight across
three hand-built battlefields (a river ford, a mountain pass, and the fallen
Crownfall Keep) against goblins, orc brutes, dark archers, hex shamans, warg
riders and **Warlord Vargh**. Rout every foe on each map before your banner falls.

**One static file, fully offline.** No network requests, no external assets,
no build step: all art is drawn on Canvas and all sound is synthesised with
WebAudio.

## Play

Open `game/index.html` in any desktop browser. That's it.

| Input | Action |
|---|---|
| Click / tap a blue tile | Move the active unit (path preview shown) |
| Click a foe in red range | First click: combat forecast · second click: attack |
| `←↑↓→` / `WASD` + `Enter` | Keyboard cursor + confirm |
| `Space` | Wait (end this unit's activation) |
| `U` | Undo move (before attacking) |
| `P` / `Esc` | Pause |
| `R` | Restart battle |
| `M` | Mute / unmute |
| `H` | Help |

## How a battle works

- **Turn order by speed.** The strip at the top shows every unit in acting
  order (fastest first, with SPD and HP); gold is acting now, dimmed units
  have acted, struck-through units have fallen. Rounds repeat until one side
  is routed.
- **Move & attack ranges.** Selecting the active unit paints its Dijkstra
  move range blue (terrain costs included) and its attack range red. The
  sidebar card lists HP, Move, Attack, Range, Defence and Speed.
- **Terrain.** Forest costs 2 to enter and grants +2 DEF / −15% to be hit;
  mountain costs 3, +3 DEF / −10%; water is impassable; bridges cross rivers.
- **Five classes, five jobs.** Knight (move 6, charge +3 after moving 3+),
  Swordsman (high crit), Archer (range 2–3, cannot counter adjacent foes),
  Lancer (pike range 1–2), Mage (range 1–2, ignores terrain defence).
- **Combat with teeth.** Hit chance, criticals (×1.8), counterattacks when
  the defender's range covers the attacker, and a **combat forecast** panel
  (damage / hit % / crit % / counter) before you commit.
- **Enemy AI** evaluates every reachable tile × target for expected damage,
  kills, counter-risk and cover, prefers fragile heroes, and advances over
  defensive terrain when it cannot strike.
- **Three battles, rising stakes:** Verdant Ford (5 foes) → Ashen Pass
  (7 foes, high ground) → Crownfall Keep (8 foes + boss). Heroes heal
  between battles; score rewards damage, kills, fast wins and survivors.
  Best score, unlocked battle and mute persist in `localStorage`.
- Title, help, pause, victory/defeat and campaign-complete screens;
  animated movement, lunges, floating damage, screen shake, battle log and
  synthesised sound (mutable).

Deterministic scenes for screenshots/demos: append `#shot=play|range|enemy|victory`.
`#selftest=1` runs logic assertions plus AI-vs-AI full battles in-browser.

## Repository layout

```
main.ts                  kit packager: copies game/ + screenshots/, writes dossier.json
vendor/makefun-game.ts   official kit library, verbatim
game/index.html          the whole game — single file, inline CSS/JS
screenshots/             4 staged scene renders (real headless Chrome)
tests/selftest.mjs       offline checks + main.ts packaging end-to-end (37 checks)
tests/runtime-smoke.sh   real-browser self-test (logic + AI-vs-AI battles)
tests/screenshots.sh     retake screenshots with headless Chrome
LICENSE                  MIT
README.md / TESTING.md / SUBMIT-CHECKLIST.md
```

## Validate / package

```sh
MAKEFUN_OUTPUT_DIR=out node main.ts   # copies game/ + screenshots/ to ./out,
                                      # writes out/dossier.json
node tests/selftest.mjs      # 37 checks
bash tests/runtime-smoke.sh  # in-browser SELFTEST PASS
```
