# Hiếu cinematic model integration

- Replaced only the window cinematic model path with `hieu_final_cinematic.glb`.
- Kept the old character model asset untouched.
- New GLB contains a native `Smoking` animation; cinematic starts that animation when available.
- Cigarette attachment now searches for a right-hand bone name rather than assuming a Mixamo bone path.
- Preserved `hieuAnimation.glb` as a reference/source asset; it is not used at runtime because its skeleton differs.
- First-person player/camera/collision and the F-key cigarette gameplay flow are unchanged.
- Runtime visual calibration and animation playback were not tested because Godot 4.7.2 is unavailable in this execution environment.
