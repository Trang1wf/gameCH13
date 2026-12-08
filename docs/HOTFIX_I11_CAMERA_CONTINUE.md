# Hotfix I11 – camera framing, smoking subtitle, Continue

- Post-callback narration camera moved closer to Hiếu while retaining the floor/feet in frame.
- Smoking cutscene camera moved closer so Hiếu occupies more of the frame.
- Smoking subtitle is now shown only after the fade reaches transparent, so it is not hidden by the black fade.
- Main-menu Continue remains clickable even when no checkpoint exists; in that case it starts the opening scene. When a checkpoint exists, the opening scene restores it.
- Other scene logic, story narration, inventory and wallet/CCCD are preserved.

ZIP integrity and source-level checks passed. Runtime visual testing with Godot 4.7.2 was not available in this environment.
