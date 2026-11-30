# Change Log

## 2026-11-30 — B gameplay selected; visual gate prepared

- Recorded the user's selection of concept B, the resource allocation board.
- Created three 16:9 SVG gameplay mockups with the same level, budget, interaction state, score/KEY values, prompt, consequences, and control text: cinematic mist-night storybook, warm papercraft theater, and high-contrast star board game.
- Added a side-by-side preview and evidence-labeled visual comparison. Gameplay implementation remains at the visual approval gate.

## 2026-11-25 — 微光理財屋 Web presentation

- Updated the full-screen custom shell to use the reference's minimal dark startup overlay, centered game identity, bottom loading progress, and browser-feature/load failure feedback.
- Kept gameplay HUD, scores, keys, and controls inside the Godot canvas.


## 2026-11-25 — GitHub Pages root publish

- Mirrored the Godot Web release files to the repository root because the active Pages build uses the main-branch source; this lets the public site serve the full-screen game directly.
- Confirmed native Pages build 45616324180 succeeded. The published shell shows the full-screen star-night loader, and JS/WASM/PCK all return HTTP 200.


## 2026-11-25 — Full-screen Web shell update

- Reworked the custom shell to fill the browser viewport, with a dark star-night loading overlay and progress bar inspired by the new reference.
- Enabled the in-game level, score, and key HUD in Web builds; removed the separate page HUD from the player experience.


## 2026-11-25 — Reference-inspired Web presentation

- Added a responsive custom Godot Web shell inspired by the user reference: sky palette, rounded HUD, score/KEY progress, operation guidance, and mobile layout.
- Connected stage, score, key, and hint updates from both learning levels to the page HUD while preserving the existing finance puzzles and scoring rules.
- Excluded the standalone HTML shell source from the exported PCK; the Web preset uses it as the page shell.


## 2026-11-24 — Requirements baseline and design workflow

- Recorded the user's education priority, strong guessing/overload penalties, and local Web delivery scope.
- Added project brief, state ledger, and decision log to make the DT-SDLC / Design Thinking handoff traceable.
- Began the game-design concept tournament. No gameplay direction or visual style has been approved yet.

## 2026-11-24 — Godot Web export and GitHub deployment

- Added Godot 4.7.2 Web Release preset and exported the current incumbent game to `web-export/`.
- Added a local preview server and repeatable export command.
- Added a GitHub Pages Actions workflow and pushed the project plus Web build to `feiemilia/game2` on `main` (initial project commit `87ac6de`). Follow-up commits documented Pages setup and export verification. Blender portable runtime and Godot caches were excluded.
- GitHub Pages was enabled, and deployment run `45430656023` succeeded on 2026-11-24. The homepage and JS/WASM/PCK assets returned HTTP 200.

## 2026-11-30 — Implemented selected B gameplay and visual direction

- Replaced the quiz interaction with a 100-star resource allocation board in both levels, followed by a reason choice; each KEY remains locked until both steps pass.
- Added saving/needs thresholds, fixed frost risk scenario, diversification and concentration limits, explanatory feedback, hint and wrong-answer score penalties, per-level scoring, collectibles, and 0/2-to-2/2 progress summary.
- Applied warm paper cards, teal/gold accents, and soft-lit papercraft language to the Godot interface.
- Updated the automated flow smoke test; Godot 4.7.2 headless flow test passed. This is not a target-age playtest.

## 2026-11-30 — Documentation aligned to selected build

- Updated project brief, state ledger, and README to describe the approved B gameplay and visual direction, current test evidence, Blender asset status, and remaining target-age playtest/acceptance work.

## 2026-11-30 — Web build published

- Re-exported Godot 4.7.2 Web Release and synchronized the game source, design decisions, and exported files to GitHub repository `feiemilia/game2`.
- Published commit `0a5c7cf` to `main`; verified the Pages homepage and JS/PCK/WASM resource endpoints returned HTTP 200.
- Browser gameplay and target-age playtesting remain unverified; the Pages status confirms assets are served, not measured learning impact.

## 2026-11-30 — Deployment confirmation

- Confirmed GitHub Actions run `46431153094` completed successfully for commit `37dd263`.
- Rechecked the live Pages homepage and JS, PCK, and WASM endpoints; all returned HTTP 200 after propagation.

## 2026-11-30 — Web readability optimization

- The live game loaded but rendered Traditional Chinese as missing-glyph boxes because the project used system-font lookup, which does not provide a bundled CJK font in Web builds.
- Bundled the locally installed Noto Sans TC variable font under its SIL OFL 1.1 license and switched the canvas renderer to the embedded font. No game text was sent to a third-party font service.
- Added a direct game-entry link near the top of the README because the public root route was showing the stale Markdown landing page while `/index.html` correctly served the game.
- Re-exported Web build; smoke test passed after Godot imported the font resource.

## 2026-11-30 — CJK font weight refinement

- Set the embedded Noto Sans TC variable font to a medium weight for stronger readability on the pale paper UI while retaining the selected visual direction.
- Godot 4.7.2 flow smoke test passed and Web Release export completed.

## 2026-11-30 — Final browser verification

- GitHub Actions completed successfully for commit `31988fe`; the Pages homepage and JS/PCK game resources returned HTTP 200.
- Opened the live game in a browser and confirmed the canvas title screen and Traditional Chinese glyphs render. Root and direct `index.html` entries both load the game after page refresh.
- Target-age playtesting and final human acceptance remain open.
