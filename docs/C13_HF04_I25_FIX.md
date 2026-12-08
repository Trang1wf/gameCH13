# I25 — keep Hiếu seated through Trang's call

- Restored the bedside table and phone to the I23 coordinates; I24's unnecessary relocation is not carried forward.
- On waking, Hiếu is placed in a seated-on-bed pose. The player capsule remains disabled and movement remains locked during phone waiting and the entire call.
- At the end of Trang's call, Hiếu is placed at the foot of the bed, velocity is cleared, then the capsule is enabled and movement is unlocked.
- The callback transition no longer teleports Hiếu to the old desk-side coordinate.

Static source assertions and ZIP CRC were checked. Godot runtime/visual validation has not been run, so the in-game pose and exact floor clearance still require a runtime check.
