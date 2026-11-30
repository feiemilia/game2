# 小小夢魔：生活理財冒險 — Project Brief

Status: gameplay and visual directions selected; Godot implementation in progress; target-age playtest and final acceptance remain open

## Goal

Create a child-friendly, atmospheric two-level game that teaches practical financial decision-making through play, with learning outcomes prioritized over engagement alone.

## Target users and context

Elementary-school learners (assumed ages 8–12), playing a local browser build. Exact grade and classroom context remain open.

## Evidence and pain points

The project owner specified everyday finance/investing, two levels with one interactive activity per level, a required solved challenge to earn each key, level scores, and a final progress summary. CFPB elementary-school curriculum guidance emphasizes goal-based saving, spending priorities, budgeting, and distinguishing saving from investing. This supports concrete goals and age-appropriate risk concepts rather than abstract market mechanics.

## Problem statement

How might a short adventure help elementary learners make and explain sensible choices about allocating money toward goals, while preventing random guessing and avoiding excessive reading or rule load?

## Inputs, processing, and outputs

- Inputs: movement/interaction, choices in each learning activity, optional retry/help, and brief explanation prompts.
- Processing: deterministic scoring from correct decisions, strategy quality, retries, and hint use; keys unlock only on solved challenges.
- Outputs: immediate explanatory feedback, one score per level, two keys, and a final progress summary showing demonstrated concepts and next practice.

## AI role and authority

AI supports concept generation, rubric-based pre-scoring, implementation, and test planning. It does not determine actual student learning, replace human concept/style selection, or provide investment advice.

## MVP and non-goals

MVP: two levels, one required finance interaction per level, solve-to-key progression, score feedback, final progress result, keyboard/touch-friendly local web build, and reusable Blender asset(s).

Non-goals: real money, real securities, financial recommendations, student analytics/identifiers, multiplayer, or claims of validated learning gains.

## Constraints and risks

- Strong priority on learning; guessing/exploitation and overload receive maximum (0.30) diagnostic penalties.
- Young learners need plain language, low reading burden, explainable feedback, recoverable mistakes, and non-punitive retries.
- Godot 4.7.2 Web Release uses a project-scoped export template; do not assume a global template installation.
- The user-provided reference is a mood reference only; no copied copyrighted characters, scenes, or assets.

## Delivery context

Godot project in this workspace; Web Release is deployed to https://github.com/feiemilia/game2 and GitHub Pages at https://feiemilia.github.io/game2/.

## Success measures

- Functional: both challenges require a correct solution before their keys appear; each level score and final result are visible.
- Learning hypothesis: post-activity learners can better identify a suitable saving plan and explain a basic investment risk/diversification choice than on a matched pre-activity prompt. This must be tested; it is not yet an observed result.
- Integrity/accessibility: event review and playtest observation show low random answer behavior and manageable confusion; indicators and thresholds are specified before formal testing.
- Delivery: local HTTP preview and public GitHub Pages homepage plus game resources return HTTP 200.

## Assumptions to test

1. Learners understand the two activities without adult explanation.
2. Explanation prompts and reason-based feedback reduce random guessing.
3. Finance concepts are age-appropriate across the assumed 8–12 band.
4. Local Web build input and text remain usable on classroom-sized displays and touch devices.

## Acceptance examples

- Wrong or incomplete response does not award a key and gives a concise clue.
- Correct reasoned response awards the level key and score feedback.
- Final screen compares demonstrated outcomes across the two concepts, without claiming measured learning gain absent pre/post evidence.
- Web build runs from local HTTP serving with no missing assets.

## Open questions`r`n`r`n- What exact grade band, language(s), and curriculum standard should be targeted?`r`n- What do target-age learners find confusing, and what measured learning changes occur?`r`n- Human acceptance of the deployed Web build remains open.

## User approval

Gameplay: user selected B (resource allocation board) on 2026-11-30. Visual: user selected B (micro-glow paper theater) on 2026-11-30. Public Web delivery: confirmed.


