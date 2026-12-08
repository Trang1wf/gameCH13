# Hotfix I12 – Continue button wiring and Chapter Select

Root cause found in the menu:
- Continue and Chapter Select were created with `disabled=true`.
- `_add_menu_button()` only connects the `pressed` callback when `disabled` is false.
- Later changing `button.disabled` to false did not attach the missing signal, so the buttons looked enabled but did nothing.

Fixes:
- Create Continue as enabled from the start so its callback is connected.
- Create Chapter Select as enabled and connect it to a chapter dialog.
- Chapter Select now lists `PHẦN 1: ĐÊM TRỞ VỀ`; it displays `ĐÃ HOÀN THÀNH` after the opening narration is completed, otherwise `ĐÃ SẴN SÀNG`.
- The opening narration writes a persistent `user://c13_opening_complete.flag` marker at completion.
- Continue loads the opening scene; `opening.gd` restores `user://c13_continue.save` when present, and safely starts the opening if no save exists.
- Removed the unused `can_continue` local that caused the warning in the user's screenshot.

Archive integrity and source-level checks passed. Godot 4.7.2 is not installed in this environment, so runtime validation was not possible.
