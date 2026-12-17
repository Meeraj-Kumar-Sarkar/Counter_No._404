# Greybox floor

The continuous floor follows the supplied plan. North is negative Z; the
entrance and exterior landing are at the south end. The central corridor runs
between west and east rooms.

```text
           NORTH
 ┌──────────────────┬─────┬──────────────────┐
 │ Records          ╵     ╵ Verification     │
 ├──────────────────┐     ┌──────────────────┤
 │ Waiting room     ╵     ╵ Senior office    │
 ├──────────────────┘     └──────────────────┤
 │ Reception                                 │
 └──────────────────┐     ┌──────────────────┘
                    │Entry│
                    └─────┘
           SOUTH
```

- Office envelope: 12.2 m wide by 13.0 m deep, measured to wall centerlines.
- Floor-to-ceiling height: 3.30 m. Interior walls: 0.16 m thick. Clear corridor
  width: 2.10 m. Openings: 1.00 m clear by 2.10 m high.
- Spawn is on the exterior landing. The exit trigger lies farther out on that
  landing; walking across it only completes the game with an approved certificate.
- The four employee anchors and the department and exit trigger volumes are
  authored in `scenes/levels/office_floor.tscn`. `scripts/levels/office_greybox.gd`
  provides the temporary floor, walls, glazing, and text signs. The floor
  scene places the imported furnishings and four interior doors. The doors
  are held open and the existing walkable clearances are retained.
- The four window openings are 1.48 × 1.22 m, with sills at 1.10 m. Reception,
  Waiting, and Records are on the west facade; Verification is on the north
  facade. Their markers are ordered along each wall and represent the center
  of the sill. Temporary panes let the sun cast light into the office while
  their solid colliders prevent exit or interaction through them. When fitting
  the imported window, keep this collider and let the frame cast shadows
  while leaving the glass itself out of the shadow pass.
- `scenes/levels/office_lighting.tscn` places the afternoon sun and authored
  ceiling lights. Pending light fitting models mount at 3.30 m; the light
  emitters themselves sit below at 3.13 m.

## Walkable waypoints

Plan coordinates are `(X, Z)` in metres. For the four counters, approach the
employee from the +Z side of the desk.

| Location | Waypoint |
| --- | --- |
| South entrance center | `(0, 6.1)` |
| Reception counter | `(-2.55, 5.65)` |
| Corridor at the near pair of doors | `(0, -0.5)` |
| Waiting room | `(-3.2, -0.5)` |
| Senior counter | `(3.7, -0.5)` |
| Corridor at the far pair of doors | `(0, -4.1)` |
| Records counter | `(-3.7, -4.1)` |
| Verification counter | `(3.7, -4.1)` |
| Outbound exit threshold | `(0, 7.6)` |
