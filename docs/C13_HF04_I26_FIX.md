# I26 — seated camera and guarded post-call placement

## Changes
- Start position moved to the chair seat center; seated camera raised to 1.48 m and aimed at the laptop so the chair back should no longer dominate the view.
- After Trang's call, Hiếu is placed using a downward physics ray to find the actual floor.
- The capsule remains disabled while the floor and capsule clearance are checked. Movement and collision are enabled only after the placement passes both checks.
- If a floor or clear capsule volume cannot be verified, the code leaves Hiếu locked rather than enabling physics in an unsafe position.
- Removed the second hard-coded teleport in the return transition so it cannot undo the validated placement.
- Furniture positions and dialogue were not changed.

## Validation
- Source assertions and ZIP CRC passed.
- Godot 4.7.2 runtime was not available in this environment; the camera view and physics query must still be confirmed in-game. No runtime pass is claimed.
