# Development log

## Foundation

- Started from an empty Git repository on `main`, with a GitHub origin configured.
- Inspected the reference floor plan and verified Godot 4.8 stable. The standard
  Windows x64 editor runs the project without a .NET dependency.
- Defined the scholarship application route, temporary geometry rules, and
  collision layers. See [the design](GAME_DESIGN.md) and [roadmap](ROADMAP.md).
- Added the first-person controller, stand-alone sandbox, and interaction ray.
  The sandbox launched headlessly and on Intel UHD Graphics using Vulkan Forward+.

## Scholarship quest

- Authored the five quests, four conversations, and three document resources.
  Completing a conversation submits a quest event; dismissing it leaves the
  task available. Verification exchanges the unverified form for the stamped one.
- `tests/quest_flow_test.gd` passed the complete flow, including early submission,
  early departure, dismissal and retry, and repeated visits.

## External production

- [Asset requests](ASSET_REQUESTS.md) lists the shared desk, bench, cabinet,
  interior door, and four staff models. [Audio requests](AUDIO_REQUESTS.md)
  gives the approval stamp first priority. No final assets have been supplied.

## First playable

- Built the [office greybox](FLOOR_LAYOUT.md) from the supplied plan, with four
  reusable employee targets, open doorways, a waiting room, editable sign text,
  and distinct department and exit triggers.
- Connected the HUD, dialogue, folder, journal, pause and sensitivity controls,
  certificate, and completion receipt. The receipt reports departments,
  processed documents, and active processing time.
- `tests/office_playthrough_test.gd` walks the floor through player input and
  collision, checks a wall and an obstructed interaction, opens the folder and
  journal, exercises early and repeated visits, and leaves with the certificate.
  The full test passed headlessly and under Windows Vulkan Forward+.
- Exported the self-contained Windows x86-64 executable using the Godot 4.8
  templates. Source, presets, and tests are versioned; the output is in `build/`.
- Next: integrate and review the supplied desk and one character at Reception,
  then repeat the same interaction test at all four counters. Set up the optional
  approval sound when the licensed recording arrives.
