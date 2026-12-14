# Testing — Bannerfall Tactics

Environment: Node v24 (packager is Node 22-compatible, stdlib only),
Playwright `chrome-headless-shell` (real Chromium) for renders and runtime
tests. `/opt/meta-chromium/chrome` refuses to start in this sandbox
("Hatch WebGL domain policy is required"), so the headless shell is used;
screenshots are genuine renders of `game/index.html` at 1400×900, converted
PNG→JPEG q82 to fit the 256 KiB cap.

## Round 1 — build & first verification

- `bash tests/screenshots.sh` — 4 staged scenes rendered (`#shot=play|range|enemy|victory`), each < 256 KiB.
- `node tests/selftest.mjs` — **37/37 pass** (offline/no-network, classes,
  3 maps 12×9, screenshot caps, vendor, owner wallet, `main.ts` packaging →
  `out/dossier.json`).
- In-browser `#selftest=1` (logic assertions + AI-vs-AI full battles):
  initial balance was broken — heroes were wiped on levels 2–3
  (L3 in 3 rounds).

### Round 1 findings → fixes (≥2 required; 5 made)

1. **Balance:** hero stats raised (Knight HP 30→35/ATK 12, Swordsman 29/11,
   Archer 22/10, Mage 20/13), Orc/Warlord trimmed, per-level foe HP bonus
   halved, a 5th hero added (**Lancer**, pike range 1–2), level-3 foe count
   9→8. AI-vs-AI across 4 seeds now: L1 heroes win (2–4 standing),
   L2 close (heroes win 2/4 seeds, near-miss otherwise), L3 a hard finale
   (AI heroes charge greedily; a human using forecast/focus-fire/terrain
   has a real edge). Battles always terminate.
2. **Layout overflow:** turn-order chips wrapped and pushed the terrain
   legend below the 900px fold → compacted chips/panels/log; everything
   now fits one screen.
3. **Victory scene** showed a stale "ENEMY TURN" banner and a dead foe in
   the active-unit card → end-of-battle banner + card falls back to a
   surviving hero.
4. **Chess-glyph units** (♞♜♛) rendered as dark blobs → white glyph with
   dark outline.
5. Added `tests/runtime-smoke.sh` so the in-browser self-test is one command.

## Round 2 — re-verification

- Screenshots retaken after fixes; visually inspected all four:
  1. `01-bannerfall-move-range.jpg` — 12×9 grid, knight move range (blue) +
     lance range (red), turn-order strip, enemy force across the river.
  2. `02-archer-attack-range.jpg` — archer attack ring 2–3 (red), combat
     forecast panel (damage/hit/crit/counter), mountain/forest terrain.
  3. `03-enemy-turn.jpg` — enemy activation banner, warg rider move range,
     boss Warlord Vargh on the map, objective panel.
  4. `04-crownfall-victory.jpg` — campaign victory card with score/stats,
     routed enemy struck through in the turn order.
- `bash tests/runtime-smoke.sh` — **SELFTEST PASS** (party/classes, move
  range, water impassable, forecast+counter, archer range, undo, enemy AI
  attack plan, all 3 AI-vs-AI battles terminate).
- `node tests/selftest.mjs` — **37/37 pass**, `main.ts` packaging writes
  `dossier.json`.
- `diff vendor/makefun-game.ts` vs template — **unchanged**.
- Screenshot sizes: 165 / 162 / 172 / 137 KiB (all < 256 KiB).
- No JS errors observed in headless runs (self-test completes, renders clean).

Not verified: real human playthrough feel, audio audibility (synthesised
WebAudio, code-path only), touch input on a physical device (click handler
covers tap), GitHub publication / make.fun submission (out of scope here).
