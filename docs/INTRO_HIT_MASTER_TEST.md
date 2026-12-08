# Runtime test checklist — HIT MASTER intro revision 02

1. Import the project with Godot 4.7.x and run with F5.
2. Screen begins black with a subtle red atmospheric bloom.
3. The high-resolution H emblem appears large, centered, and sharp enough at 1600x900.
4. The separate `HIT MASTER` serif wordmark enters after the H emblem; it should not look like the old small default label.
5. A single red/ivory light sweep crosses the wordmark.
6. Sparse red dust particles drift slowly; they should remain subtle.
7. The supplied 6.672-second logo sting plays once, ending as the intro fades to the menu at about 7 seconds.
8. Any key or mouse click after the first 0.22 seconds skips to the menu and stops the sting.
9. Main menu ambience starts only after the intro scene is left.
10. Confirm there are no parser/runtime errors in Output.

Runtime testing has not yet been performed in this packaging environment.
