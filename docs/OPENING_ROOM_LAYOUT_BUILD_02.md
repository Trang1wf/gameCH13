# Opening Room Layout – Build 02

All dimensions are design coordinates in Godot metres; visual placement and collision require in-engine confirmation.

## Room shell

- Width: 6.0 m (x = -3.0 to +3.0)
- Depth: 5.4 m (z = -2.7 to +2.7)
- Ceiling: 2.7 m
- Window: north wall (z ≈ -2.7), 2.0 m wide, eye-level glazing and sill.
- Exit: south wall (z ≈ +2.7), 0.95 m opening with hinged door.

## Zones / coordinates

| Zone | Main assets | Approximate scene position |
|---|---|---|
| Sleep | Single bed, nightstand, bedside lamp, curtains | Bed (-1.78, 0, -0.78); nightstand (-0.98, 0, -0.78) |
| Work | Desk, chair, open laptop and animated screen | Desk (1.20, 0, -0.42); chair (1.20, 0, +0.55); laptop (1.20, 0.743, -0.42) |
| Storage | Wardrobe and dresser | Wardrobe (-2.30, 0, 1.22); dresser (-0.58, 0, 1.93) |
| Window / smoking | Curtain, sill, cigarette pack, lighter, moonlight | Window centred near x=0, z=-2.7; still-life on sill |
| Display / props | Bookshelf, AC, wall clock, photo frame, plant, mug, books | Against east/west/south wall areas; avoid central walkway |
| Exit | Door, lock interaction | Door centre around x=1.65, z=2.64 |

## Orientation rules

- The work chair's backrest faces south, away from the desk; the seated player faces north toward the laptop screen.
- Laptop screen faces the seated position. The work-screen SubViewport is attached to the open laptop mesh.
- The bed and desk do not occupy the central walkway.
- Personal items are on the work surface and are interactable from a normal first-person viewing distance.
- Window and moonlight are intended to be visible from the room, with the smoking character shot between player and window.

## Lighting design

- Low ambient world light; cool moon/window fill from the north.
- Weak warm bedside and desk practical lights.
- Local highlights are used instead of globally brightening the room.
- Avoid pitch-black object silhouettes; keep interactive objects readable.

## Important

The room has been laid out in script coordinates and collision proxies, not visually signed off in Godot. Check model pivots, imported dimensions, chair facing, laptop screen registration, door clearance, bed camera height and all prop intersections in the runtime review.
