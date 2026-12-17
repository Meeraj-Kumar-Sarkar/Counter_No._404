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

## First asset drop

- Placed the delivered employee desk at all four counters, furnished the waiting
  room and Records, and fitted four interior door frames and open leaves.
- Installed four static staff models without changing their dialogue, target
  colliders, quest flags, or department triggers.
- Integrated the supplied synthesized audio. The office and corridor room tones
  loop quietly, and final approval triggers a positional stamp.
- Originals and texture archives stay in `Made_Assets/`; only the runtime GLBs,
  Ogg files, and import settings are versioned. All linked worktrees were moved
  into `.worktrees/` inside the original checkout.
- Re-ran the scholarship route with the new art and sounds. The test checks
  door clearances and leaf colliders, dialogue and progression, ambient loop
  startup, and the one-shot approval sound. Headless and Vulkan Forward+
  playthroughs passed.
- The verification officer's jacket intersects the trousers at the waist.
  The current mesh remains playable; its asset request is marked for revision.

## Daylight and building finishes

- Added four window openings with solid placeholder panes. The west facade
  admits afternoon sun; north-facing Verification gets cooler indirect fill.
- Moved lighting into an editable scene with downward ceiling lights and
  subtle ambient occlusion. Floor, cream plaster, green wall paint, and
  ceiling now use separate Godot materials.
- Extended the playthrough test to verify that every window blocks the shared
  interaction ray. Navigation, dialogue, paperwork, audio, and completion are
  exercised by the same route.
- Requested a reusable steel window, a fluorescent fitting, and seamless PBR
  finish swatches. Temporary panes and flat finishes remain until delivery.

## Architecture handoff

- Exposed optional window and fluorescent fitting scenes and replaceable
  surface materials on the office floor. Mounts carry only visual models.
  Window blockers and downward ceiling emitters keep their own scene nodes.
- Added a test that exercises the material and model slots with empty scene
  probes and checks that the window collisions and emitter placement survive
  the visual swap. The handoff, quest, and full playthrough tests passed
  headlessly. The requested architecture files have not been delivered.

## Set2 architecture integration

- Installed the supplied translucent steel windows in four openings and
  the fluorescent fittings at eight ceiling mounts. Collision and room
  lights remain owned by the level.
- The window import uses plain alpha blending for the glass so it does not
  write to the shadow map. The original GLB and its materials stay intact.
- Applied the supplied terrazzo, cream paint and green paint at their
  intended 2 m repeat. The runtime uses the supplied packed PBR channels;
  the swatch scene is available for preview and excluded from export.
- Inspected the windows, tubes and finishes in Vulkan Forward+. The
  architecture, quest and complete scholarship playthrough tests passed
  headlessly with Set2 installed.
