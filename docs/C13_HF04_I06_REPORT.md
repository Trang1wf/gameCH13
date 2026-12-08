# C13_HF04_I06 – User assets and cinematic revision

## Applied
- Replaced `assets/images/nightmare_face_reference.png` with the user's new 1672x941 RGBA ghost-face image. Nightmare TextureRect uses full-viewport `STRETCH_KEEP_ASPECT_COVERED`, so it fills the game screen without letterboxing.
- Improved lighter flame from a cylinder/orange dot to a narrow capsule-shaped flame with warm emissive core and animated flicker; retained the already-approved local illumination.
- Changed both Hiếu cinematic camera setups to the room side behind him, looking toward his back and the window beyond. This avoids putting the camera outside the window and filming through window mullions.
- Added the requested return-to-An-Lạc beat after five unanswered callbacks. It holds an over-the-shoulder rear shot, displays narrator text: “Hiếu cảm thấy có dự cảm không lành khi gọi lại mà Trang vẫn không nghe máy. Ngoài trời mưa ngày một lớn, nhưng anh biết mình phải trở về An Lạc.” The shot waits for left mouse click (or Interact) before continuing.
- Imported user walking MP3 and running MP3 as separate assets. Walking audio loops while moving normally; running audio loops only while Shift sprint is active, then stops when movement stops. Running sample includes the supplied heavy-breathing character.
- Preserved previous gameplay and scene assets.

## Static checks
- Source resource references checked for missing paths.
- ZIP CRC checked after packaging.
- The two supplied MP3 files were listened to in preview; walking sample is normal walking footsteps, running sample is running footsteps with exertion/breathing.

## Runtime verification limitation
Godot 4.7.2 is not installed in this environment. Therefore parser/runtime behavior, imported MP3 looping, final 16:9 crop on the target display, camera framing against the actual imported Hiếu model, and flame animation still require an actual Godot run. No claim of runtime acceptance is made.
