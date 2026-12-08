extends Node3D

const OPENING_COMPLETE_FLAG_PATH: String = "user://c13_opening_complete.flag"
const CHAPTER_1_UNLOCK_FLAG_PATH: String = "user://c13_chapter_01_unlocked.flag"

# CĂN HỘ 13 – Opening production scene.
# One world unit is one metre. No character rig, animation or FPS hands are used.

const SETTINGS_PATH := "user://canho13_settings.cfg"
const FONT_UI := "res://assets/fonts/BeVietnamPro-Medium.ttf"
const FONT_UI_BOLD := "res://assets/fonts/BeVietnamPro-SemiBold.ttf"
const FONT_TITLE := "res://assets/fonts/BeVietnamPro-SemiBold.ttf"
const ICON_PHONE := "res://assets/ui/inventory/icon_phone.png"
const ICON_WALLET := "res://assets/ui/inventory/icon_wallet.png"
const ICON_ID := "res://assets/ui/inventory/icon_id_card.png"
const ICON_KEYS := "res://assets/ui/inventory/icon_keys.png"
const MODEL_BED := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/bed_single.glb"
const MODEL_NIGHTSTAND := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/nightstand.glb"
const MODEL_BEDSIDE_LAMP := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/bedside_lamp.glb"
const MODEL_WARDROBE := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/wardrobe.glb"
const MODEL_CURTAINS := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/curtains.glb"
const MODEL_DESK := "res://assets/imported/household_goods/gltf/desk_01.glb"
const MODEL_CHAIR := "res://assets/imported/household_goods/gltf/chair_01.glb"
const MODEL_LAPTOP := "res://assets/imported/household_goods/gltf/laptop_01.glb"
const MODEL_AIR_CONDITIONER := "res://assets/imported/household_goods/gltf/air_conditioner_01.glb"
const MODEL_BOOKSHELF := "res://assets/imported/furniture_study_living/LowPolyModernLivingRoom_v1.0/GLB/bookshelf_tall.glb"
const MODEL_RUG := "res://assets/imported/furniture_study_living/LowPolyModernLivingRoom_v1.0/GLB/rug_rect.glb"
const MODEL_DRESSER := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/dresser.glb"
const MODEL_POTTED_PLANT := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/potted_plant.glb"
const MODEL_ALARM_CLOCK := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/alarm_clock.glb"
const MODEL_STORAGE_BENCH := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/storage_bench.glb"
const MODEL_DOUBLE_BED_NEW := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/double_bed.glb"
const MODEL_WARDROBE_NEW := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/wardrobe.glb"
const MODEL_BOOKSHELF_NEW := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/bookshelf.glb"
const MODEL_SHOWER_STALL := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/shower_stall.glb"
const MODEL_TOILET := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/toilet.glb"
const MODEL_SINK := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/pedestal_sink.glb"
const MODEL_BATH_MAT := "res://assets/imported/furniture_bedroom_bathroom/BedroomBathroomFurniture_v1.0/GLB/bath_mat.glb"
const MODEL_DINING_TABLE := "res://assets/imported/furniture_dining/LowPolyDiningRoomPack_v1.0/GLB/dining_table.glb"
const MODEL_DINING_CHAIR := "res://assets/imported/furniture_dining/LowPolyDiningRoomPack_v1.0/GLB/dining_chair.glb"
const MODEL_CHINA_CABINET := "res://assets/imported/furniture_dining/LowPolyDiningRoomPack_v1.0/GLB/china_cabinet.glb"
const MODEL_FRUIT_BOWL := "res://assets/imported/furniture_dining/LowPolyDiningRoomPack_v1.0/GLB/fruit_bowl.glb"
const MODEL_PICTURE_FRAME := "res://assets/imported/furniture_study_living/LowPolyModernLivingRoom_v1.0/GLB/picture_frame.glb"
const MODEL_AP_MUG := "res://assets/imported/apartment_interior_sample/GLB/Clutter/ap_mug.glb"
const MODEL_AP_BOOK_STACK := "res://assets/imported/apartment_interior_sample/GLB/Clutter/ap_book_stack.glb"
const MODEL_AP_BASKET := "res://assets/imported/apartment_interior_sample/GLB/Clutter/ap_basket.glb"
const MODEL_AP_PILLOW := "res://assets/imported/apartment_interior_sample/GLB/Clutter/ap_pillow_square.glb"
const MODEL_WALLET := "res://assets/props/opening/wallet.glb"
const MODEL_KEYS := "res://assets/props/opening/keyring.glb"
const MODEL_HIEU := "res://assets/models/characters/hieu_final_cinematic.glb"
const MODEL_LIGHTER := "res://assets/models/smoking/vintage_lighter/vintage_lighter_1k.gltf"
const MODEL_CIGARETTE := "res://assets/models/smoking/cigarette_low_poly.glb"
const MODEL_DOOR := "res://assets/models/low-poly_door.glb"
const MODEL_PLANT_LARGE := "res://assets/models/plant_pot_large.glb"
const MODEL_PLANT_SMALL := "res://assets/models/plant_small.glb"
const AUDIO_RAIN := "res://assets/audio/menu_rain.wav"
const AUDIO_AMBIENCE := "res://assets/audio/opening/sfxmint-horror-ambience-dark-62.wav"
const AUDIO_RING := "res://assets/audio/opening/phone_ringtone.wav"
const AUDIO_WATER := "res://assets/audio/opening/sfxmint-water-drip-78.wav"
const AUDIO_SLIPPERS := "res://assets/audio/opening/slippers_dragging.wav"
const AUDIO_KNOCKS := "res://assets/audio/opening/three_knocks.mp3"
const AUDIO_CALLBACK := "res://assets/audio/opening/callback_ringback_pcm16.wav"
const AUDIO_KEYBOARD := "res://assets/audio/opening/office_keyboard_mix.wav"
const AUDIO_BREATH_NORMAL := "res://assets/audio/gameplay/breathing/male_breathing.mp3"
const AUDIO_BREATH_FAST := "res://assets/audio/gameplay/breathing/male_fast_breathing.mp3"
const AUDIO_HEARTBEAT := "res://assets/audio/gameplay/horrorjam/heartbeat_01.ogg"
const AUDIO_WHISPER := "res://assets/audio/gameplay/presence/whisper_texture.wav"
const AUDIO_PRESENCE := "res://assets/audio/gameplay/presence/presence_pass_by.wav"
const AUDIO_EAR_RING := "res://assets/audio/gameplay/presence/ear_ringing.wav"
const AUDIO_NIGHTMARE := "res://assets/audio/gameplay/horrorjam/drone_tension_02.ogg"
const AUDIO_GROWL := "res://assets/audio/gameplay/presence/creature_growl_low.wav"
const AUDIO_USER_HOWL := "res://assets/audio/opening/user_ghost_howl.mp3"
const AUDIO_USER_SCARE := "res://assets/audio/opening/user_scare_hit.wav"
const AUDIO_DREAD := "res://assets/audio/gameplay/horrorjam/dread_stinger_01.ogg"
const AUDIO_STEP_WOOD_1 := "res://assets/audio/gameplay/steps/step_wood_01.wav"
const AUDIO_STEP_WALK_USER := "res://assets/audio/gameplay/footsteps_walk_user.mp3"
const AUDIO_STEP_RUN_USER := "res://assets/audio/gameplay/footsteps_run_user.mp3"
const AUDIO_CAT_WINDOW := "res://assets/audio/environment/cat_window_meow.mp3"
const AUDIO_DOOR_JAM := "res://assets/audio/opening/door_wood_jam_user.mp3"
const AUDIO_STEP_WOOD_2 := "res://assets/audio/gameplay/steps/step_wood_02.wav"
const AUDIO_STEP_WOOD_3 := "res://assets/audio/gameplay/steps/step_wood_03.wav"
const FX_SCRIPT := "res://addons/horror_screen_fx/runtime/horror_screen_fx.gd"
const FX_SUBTLE_PRESET := "res://addons/horror_screen_fx/presets/subtle_dread.tres"
const FX_ANALOG_PRESET := "res://addons/horror_screen_fx/presets/analog_intrusion.tres"
const NIGHTMARE_IMAGE := "res://assets/images/nightmare_face_reference.png"
const ROOM_WIDTH := 6.0
const ROOM_DEPTH := 5.4
const ROOM_HALF_W := 3.0
const ROOM_HALF_D := 2.7
const STORY_INTRO_LINES: Array[String] = [
    "Đây là Hiếu — 27 tuổi, một nhân viên văn phòng đang sống và làm việc tại thành phố.",
    "Nhiều năm trước, sau những mâu thuẫn nghiêm trọng với cha, Hiếu rời khỏi căn nhà cũ.",
    "Anh cố gắng xây dựng cuộc sống riêng, tránh nhắc lại những chuyện đã xảy ra trong gia đình.",
    "Ở An Lạc, Trang — em gái Hiếu — vẫn sống trong căn hộ của gia đình.",
    "Mẹ của hai anh em đã mất tích 13 năm. Gia đình chưa bao giờ tìm được thi thể bà.",
    "Đêm đã khuya. Mưa vẫn rơi ngoài cửa sổ, còn Hiếu cố gắng khép lại một ngày làm việc dài."
]
const VOICE_PATHS := [
	"res://assets/audio/opening/voices/OPENING_01_TRANG.wav",
	"res://assets/audio/opening/voices/OPENING_02_HIEU.wav",
	"res://assets/audio/opening/voices/OPENING_03_TRANG.wav",
	"res://assets/audio/opening/voices/OPENING_04_HIEU.wav",
	"res://assets/audio/opening/voices/OPENING_05_TRANG.wav",
	"res://assets/audio/opening/voices/OPENING_06_HIEU.wav",
	"res://assets/audio/opening/voices/OPENING_07_TRANG.wav",
	"res://assets/audio/opening/voices/OPENING_08_TRANG.wav"
]
const DIALOGUE := [
	["TRANG", "Anh Hiếu... anh ngủ chưa?"],
	["HIẾU", "Chưa. Sao giờ này em còn gọi?"],
	["TRANG", "Anh về nhà được không?"],
	["HIẾU", "Có chuyện gì à?"],
	["TRANG", "Em nghe tiếng mẹ trong nhà."],
	["HIẾU", "Trang, em đừng nói linh tinh. Mẹ mất lâu rồi."],
	["TRANG", "Em biết... nhưng em nghe thấy mẹ gọi tên em."],
	["TRANG", "Anh ơi... mẹ đang đứng ngoài cửa phòng em."]
]
const GOLD := Color("#b99a6a")
const TEXT := Color("#eee8df")
const MUTED := Color("#b6aaa0")
const DARK := Color("#090b0e")

var settings := ConfigFile.new()
var world_environment: WorldEnvironment
var player: CharacterBody3D
var player_collision_shape: CollisionShape3D
var camera: Camera3D
var held_anchor: Node3D
var held_visual: Node3D
var current_held_item := ""
var notebook_open := false
var notebook_page_index := 0
var notebook_panel: Control
var notebook_left_text: RichTextLabel
var notebook_right_text: RichTextLabel
var notebook_page_counter: Label
var phone_open := false
var wallet_open := false
var phone_root: Control
var phone_content: VBoxContainer
var phone_page_title: Label
var phone_music_player: AudioStreamPlayer
var phone_call_player: AudioStreamPlayer
var phone_track_index := 0
var phone_track_listen_seconds := 0.0
var phone_call_timer := 0.0
var phone_music_track_label: Label
var phone_music_status_label: Label
var phone_music_progress: ProgressBar
var phone_music_volume := 0.70
var phone_volume_label: Label
var phone_call_status_label: Label
const PHONE_WALLPAPER := "res://assets/phone/hieu_trang_wallpaper.png"
const PHONE_TRACKS := [
	{"title": "Nhạc Lofi", "artist": "Nhạc thư giãn", "path": "res://assets/audio/phone/nhac_lofi_game.mp3"},
	{"title": "Tri Kỉ Của Tôi", "artist": "Sáng tác: HIT", "path": "res://assets/audio/phone/tri_ki_cua_toi_hit.mp3"}
]
var lighter_is_lit := false
var player_can_move := false
var game_state := "work"
var target_area: Area3D
var target_id := ""
var target_marker: MeshInstance3D
var target_prompt: Label
var crosshair: Label
var subtitle_panel: PanelContainer
var speaker_label: Label
var dialogue_label: Label
var title_card: Control
var fade_rect: ColorRect
var blur_rect: ColorRect
var ui_layer: CanvasLayer
var inventory_panel: PanelContainer
var inventory_slot_buttons: Array[Button] = []
var inventory_open := false
var pause_panel: PanelContainer
var pause_backdrop: ColorRect
var settings_panel: PanelContainer
var inspection_panel: PanelContainer
var is_paused := false
var selected_item_index := 0
var inventory_items: Array[String] = []
var interactables: Dictionary = {}
var world_items: Dictionary = {}
var world_phone: Node3D
var laptop_open: Node3D
var laptop_closed: Node3D
var phone_world_area: Area3D
var door_body: StaticBody3D
var door_unlocked := false
var call_running := false
var callback_done := false
var work_intro_done := false
var phone_picked := false
var window_checked := false
var window_jam_attempted := false
var window_jam_feedback_active := false
var item_highlight_material: StandardMaterial3D
var mouse_sensitivity := 0.0018
var active_camera_mode := "fps"
var player_yaw := 0.0
var dialogue_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var ring_player: AudioStreamPlayer
var rain_player: AudioStreamPlayer
var ambience_player: AudioStreamPlayer
var callback_player: AudioStreamPlayer
var subtitle_tween: Tween
var bath_switch_feedback_serial := 0
var cinematic_character: Node3D
var cinematic_active := false
var room_root: Node3D
var interact_root: Node3D
var prop_root: Node3D
var current_settings_brightness := 1.0
var survival: Node
var survival_hud_panel: PanelContainer
var mental_bar: ProgressBar
var stamina_bar: ProgressBar
var mental_value_label: Label
var stamina_value_label: Label
var cigarette_count_label: Label
var horror_fx: CanvasLayer
var fx_tier := -1
var heartbeat_player: AudioStreamPlayer
var whisper_player: AudioStreamPlayer
var presence_player: AudioStreamPlayer
var ear_ringing_player: AudioStreamPlayer
var nightmare_player: AudioStreamPlayer
var nightmare_growl_player: AudioStreamPlayer
var user_howl_player: AudioStreamPlayer
var user_scare_player: AudioStreamPlayer
var dread_player: AudioStreamPlayer
var breath_normal_player: AudioStreamPlayer
var breath_fast_player: AudioStreamPlayer
var footstep_player: AudioStreamPlayer
var walk_steps_player: AudioStreamPlayer
var run_steps_player: AudioStreamPlayer
var cat_window_player: AudioStreamPlayer3D
var door_jam_player: AudioStreamPlayer
var cat_meow_timer := 24.0
var return_scene_click_received := false
var keyboard_player: AudioStreamPlayer
var laptop_screen_viewport: SubViewport
var story_intro_index := 0
var story_intro_active := false
var narration_typing := false
var stamina := 100.0
var max_stamina := 100.0
var move_speed := 2.8
var sprint_speed := 4.75
var stamina_drain := 17.0
var stamina_recovery := 14.0
var stamina_recovery_delay := 1.15
var stamina_recovery_wait := 0.0
var sprint_locked := false
var is_sprinting := false
var footstep_clock := 0.0
var breathe_fast_timer := 0.0
var heartbeat_cooldown := 0.0
var whisper_cooldown := 0.0
var hallucination_cooldown := 12.0
var window_area: Area3D
var window_smoke_pack: Node3D
var window_lighter_prop: Node3D
var cigarette_actor: Node3D
var cigarette_actor_animation: AnimationPlayer
var cigarette_smoke: CPUParticles3D
var cigarette_ember: OmniLight3D
var smoking_camera: Camera3D
var dream_overlay: ColorRect
var dream_face: TextureRect
var dream_flash: ColorRect
var settings_draft: Dictionary = {}


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = false
	_load_settings()
	_ensure_input_actions()
	survival = get_node_or_null("/root/SurvivalSystem")
	var has_checkpoint := FileAccess.file_exists("user://c13_continue.save")
	if survival != null and not has_checkpoint:
		survival.call("reset_run")
	_build_world()
	_build_player()
	_build_audio()
	_build_ui()
	_build_survival_fx()
	_apply_visual_settings()
	# The three-cigarette pack and lighter begin as physical props on the windowsill.
	# They are transferred to the inventory only when the opening smoke beat begins.
	if survival != null and int(survival.get("cigarettes")) <= 0:
		survival.call("add_cigarettes", 3)
	if has_checkpoint:
		call_deferred("_restore_checkpoint")
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		call_deferred("_start_title_and_work_sequence")

func _exit_tree() -> void:
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _load_settings() -> void:
	settings.load(SETTINGS_PATH)
	mouse_sensitivity = float(settings.get_value("controls", "mouse_sensitivity", 0.0018))
	current_settings_brightness = float(settings.get_value("video", "brightness", 1.0))
	Engine.max_fps = int(settings.get_value("video", "fps_limit", 60))
	_apply_saved_display_settings()


func _apply_saved_display_settings() -> void:
	var fullscreen := bool(settings.get_value("display", "fullscreen", false))
	var resolution_index := clampi(int(settings.get_value("display", "resolution_index", 1)), 0, 2)
	var resolutions := [Vector2i(1280, 720), Vector2i(1600, 900), Vector2i(1920, 1080)]
	if fullscreen:
		_set_game_fullscreen(true)
	else:
		_set_game_fullscreen(false, resolutions[resolution_index])


func _set_game_fullscreen(enabled: bool, windowed_size: Vector2i = Vector2i(1600, 900)) -> void:
	if enabled:
		# Exclusive fullscreen is more reliable on Windows than a borderless-sized window.
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		if DisplayServer.window_get_mode() != DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(windowed_size)
		var screen := DisplayServer.window_get_current_screen()
		var screen_size := DisplayServer.screen_get_size(screen)
		var origin := DisplayServer.screen_get_position(screen)
		DisplayServer.window_set_position(origin + Vector2i(
			floori(float(screen_size.x - windowed_size.x) * 0.5),
			floori(float(screen_size.y - windowed_size.y) * 0.5)
		))


func _save_setting(section: String, key: String, value: Variant) -> void:
	settings.set_value(section, key, value)
	settings.save(SETTINGS_PATH)


func _ensure_input_actions() -> void:
	_add_key_action("move_forward", KEY_W)
	_add_key_action("move_back", KEY_S)
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_right", KEY_D)
	_add_key_action("interact", KEY_E)
	_add_key_action("inventory", KEY_TAB)
	_add_key_action("pause", KEY_ESCAPE)
	_add_key_action("sprint", KEY_SHIFT)


func _add_key_action(action_name: String, key_code: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
		var event := InputEventKey.new()
		event.physical_keycode = key_code
		InputMap.action_add_event(action_name, event)


func _build_world() -> void:
	room_root = Node3D.new()
	room_root.name = "ApartmentBedroom"
	add_child(room_root)
	prop_root = Node3D.new()
	prop_root.name = "FurnitureAndProps"
	room_root.add_child(prop_root)
	interact_root = Node3D.new()
	interact_root.name = "InteractionAreas"
	room_root.add_child(interact_root)
	_build_environment()
	_build_room_shell()
	_build_extension_rooms()
	_build_furniture()
	_build_interactable_props()
	_build_room_lighting()


func _build_environment() -> void:
	world_environment = WorldEnvironment.new()
	world_environment.name = "NightRainEnvironment"
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color("#090f19")
	sky_mat.sky_horizon_color = Color("#182332")
	sky_mat.ground_bottom_color = Color("#080b10")
	sky_mat.ground_horizon_color = Color("#111923")
	sky_mat.sun_angle_max = 8.0
	sky.sky_material = sky_mat
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#718096")
	env.ambient_light_energy = 0.20
	env.reflected_light_source = Environment.REFLECTION_SOURCE_BG
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.adjustment_enabled = true
	env.adjustment_brightness = current_settings_brightness
	env.adjustment_contrast = 1.08
	env.adjustment_saturation = 0.78
	world_environment.environment = env
	room_root.add_child(world_environment)


func _build_room_shell() -> void:
	# Rebuilt rented bedroom: 6.0 x 5.4 m, 2.7 m ceiling. 1 unit = 1 metre.
	var floor_mat := StandardMaterial3D.new()
	floor_mat.albedo_color = Color("#b6a99b")
	floor_mat.albedo_texture = load("res://assets/textures/bedroom_dark_wood_floor.png") as Texture2D
	floor_mat.roughness = 0.88
	floor_mat.uv1_scale = Vector3(2.5, 2.5, 2.5)
	_add_static_box("DarkWoodFloor", Vector3(0.0, -0.10, 0.0), Vector3(ROOM_WIDTH, 0.20, ROOM_DEPTH), floor_mat)
	_add_static_box("Ceiling", Vector3(0.0, 2.70, 0.0), Vector3(ROOM_WIDTH, 0.16, ROOM_DEPTH), _mat(Color("#14171b"), 0.96))
	var wall := _mat(Color("#b9ad9c"), 0.97)
	wall.albedo_texture = load("res://assets/textures/wall_plaster_subtle.png") as Texture2D
	wall.uv1_scale = Vector3(2.6, 2.6, 2.6)
	var side_wall := _mat(Color("#8795a2"), 0.98)
	side_wall.albedo_texture = load("res://assets/textures/wall_plaster_subtle.png") as Texture2D
	side_wall.uv1_scale = Vector3(2.6, 2.6, 2.6)
	var trim := _mat(Color("#211d1a"), 0.82)
	# North wall window: 2.0 m wide and placed at believable eye level.
	_add_static_box("NorthLeft", Vector3(-2.0, 1.35, -2.70), Vector3(2.0, 2.70, 0.20), wall)
	_add_static_box("NorthRight", Vector3(2.0, 1.35, -2.70), Vector3(2.0, 2.70, 0.20), wall)
	_add_static_box("NorthBelowWindow", Vector3(0.0, 0.525, -2.70), Vector3(2.0, 1.05, 0.20), wall)
	_add_static_box("NorthAboveWindow", Vector3(0.0, 2.475, -2.70), Vector3(2.0, 0.45, 0.20), wall)
	# South wall entrance opening is 0.95 m wide.
	_add_static_box("SouthLeft", Vector3(-0.9125, 1.35, 2.70), Vector3(4.175, 2.70, 0.20), wall)
	_add_static_box("SouthRight", Vector3(2.5875, 1.35, 2.70), Vector3(0.825, 2.70, 0.20), wall)
	_add_static_box("SouthDoorHeader", Vector3(1.65, 2.475, 2.70), Vector3(0.95, 0.45, 0.20), wall)
	_add_static_box("WestWallFront", Vector3(-2.90, 1.35, -1.625), Vector3(0.20, 2.70, 2.15), side_wall)
	_add_static_box("WestWallRear", Vector3(-2.90, 1.35, 1.625), Vector3(0.20, 2.70, 2.15), side_wall)
	_add_static_box("WestPassageHeader", Vector3(-2.90, 2.475, 0.0), Vector3(0.20, 0.45, 1.10), side_wall)
	_add_static_box("EastWall", Vector3(2.90, 1.35, 0.0), Vector3(0.20, 2.70, ROOM_DEPTH), side_wall)
	_add_static_box("SkirtingNorth", Vector3(0.0, 0.10, -2.55), Vector3(5.80, 0.20, 0.07), trim)
	_add_static_box("SkirtingSouthLeft", Vector3(-0.9125, 0.10, 2.55), Vector3(4.175, 0.20, 0.07), trim)
	_add_static_box("SkirtingSouthRight", Vector3(2.5875, 0.10, 2.55), Vector3(0.825, 0.20, 0.07), trim)
	_add_static_box("SkirtingWestFront", Vector3(-2.76, 0.10, -1.625), Vector3(0.07, 0.20, 2.15), trim)
	_add_static_box("SkirtingWestRear", Vector3(-2.76, 0.10, 1.625), Vector3(0.07, 0.20, 2.15), trim)
	_add_static_box("SkirtingEast", Vector3(2.76, 0.10, 0.0), Vector3(0.07, 0.20, 5.20), trim)
	var glass_mat := _mat(Color(0.055, 0.095, 0.15, 0.26), 0.22, 0.12)
	glass_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	glass_mat.emission_enabled = true
	glass_mat.emission = Color("#0b1725")
	_add_visual_box("WindowGlass", Vector3(0.0, 1.65, -2.57), Vector3(1.94, 1.18, 0.035), glass_mat)
	_add_static_box("WindowGlassCollision", Vector3(0.0, 1.65, -2.54), Vector3(1.94, 1.18, 0.05), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_visual_box("DistantBuildingLeft", Vector3(-1.25, 0.78, -3.45), Vector3(1.30, 1.56, 0.40), _mat(Color("#101722"), 1.0))
	_add_visual_box("DistantBuildingRight", Vector3(1.20, 0.95, -3.58), Vector3(1.12, 1.90, 0.40), _mat(Color("#0d1621"), 1.0))
	_add_visual_box("DistantHorizon", Vector3(0.0, 0.12, -3.72), Vector3(4.8, 0.16, 0.45), _mat(Color("#0c141d"), 1.0))
	var frame_mat := _mat(Color("#171b20"), 0.52)
	_add_visual_box("WindowFrameTop", Vector3(0.0, 2.27, -2.51), Vector3(2.12, 0.07, 0.09), frame_mat)
	_add_visual_box("WindowFrameBottom", Vector3(0.0, 1.03, -2.51), Vector3(2.12, 0.07, 0.09), frame_mat)
	_add_visual_box("WindowFrameLeft", Vector3(-1.03, 1.65, -2.51), Vector3(0.07, 1.30, 0.09), frame_mat)
	_add_visual_box("WindowFrameRight", Vector3(1.03, 1.65, -2.51), Vector3(0.07, 1.30, 0.09), frame_mat)
	_add_visual_box("WindowMullion", Vector3(0.0, 1.65, -2.49), Vector3(0.035, 1.18, 0.06), frame_mat)
	# Windowsill for the pack/lighter still life.
	_add_static_box("WindowSill", Vector3(0.0, 1.015, -2.44), Vector3(2.10, 0.08, 0.28), _mat(Color("#473b31"), 0.86))
	# Entrance door with a hinge pivot: the pivot is at the left edge, not the centre.
	door_body = StaticBody3D.new()
	door_body.name = "ApartmentExitDoor"
	door_body.position = Vector3(1.175, 0.0, 2.64)
	room_root.add_child(door_body)
	var imported_door := _instance_model(MODEL_DOOR, door_body, Vector3(0.475, 0.0, 0.0), Vector3(0.75, 0.94, 1.0), 0.0)
	if imported_door != null:
		imported_door.name = "ImportedLowPolyDoor"
	var door_mesh := MeshInstance3D.new()
	var door_box := BoxMesh.new()
	door_box.size = Vector3(0.95, 2.05, 0.075)
	door_mesh.mesh = door_box
	door_mesh.position = Vector3(0.475, 1.025, 0.0)
	door_mesh.material_override = _mat(Color("#33241f"), 0.9)
	door_body.add_child(door_mesh)
	var door_panel_mat := _mat(Color("#493329"), 0.88)
	var door_trim_mat := _mat(Color("#74543d"), 0.82)
	for panel_data in [[1.48, 0.60], [0.61, 0.40]]:
		var panel := MeshInstance3D.new()
		var panel_mesh := BoxMesh.new()
		panel_mesh.size = Vector3(0.66, float(panel_data[1]), 0.012)
		panel.mesh = panel_mesh
		panel.position = Vector3(0.475, float(panel_data[0]), -0.0435)
		panel.material_override = door_panel_mat
		door_body.add_child(panel)
	for rail_data in [[1.94, 0.045], [1.03, 0.05], [0.23, 0.045]]:
		var rail := MeshInstance3D.new()
		var rail_mesh := BoxMesh.new()
		rail_mesh.size = Vector3(0.78, float(rail_data[1]), 0.012)
		rail.mesh = rail_mesh
		rail.position = Vector3(0.475, float(rail_data[0]), -0.046)
		rail.material_override = door_trim_mat
		door_body.add_child(rail)
	var handle_plate := MeshInstance3D.new()
	var plate_mesh := BoxMesh.new()
	plate_mesh.size = Vector3(0.09, 0.15, 0.012)
	handle_plate.mesh = plate_mesh
	handle_plate.position = Vector3(0.80, 1.025, -0.048)
	handle_plate.material_override = _mat(Color("#706044"), 0.38, 0.62)
	door_body.add_child(handle_plate)
	var handle := MeshInstance3D.new()
	var handle_mesh := CylinderMesh.new()
	handle_mesh.top_radius = 0.022
	handle_mesh.bottom_radius = 0.022
	handle_mesh.height = 0.024
	handle.mesh = handle_mesh
	handle.rotation.x = PI * 0.5
	handle.position = Vector3(0.80, 1.025, -0.067)
	handle.material_override = _mat(Color("#b79761"), 0.28, 0.72)
	door_body.add_child(handle)
	if imported_door != null:
		door_mesh.visible = false
		for child in door_body.get_children():
			if child is MeshInstance3D and child != imported_door:
				child.visible = false
	var door_shape := CollisionShape3D.new()
	var door_collision := BoxShape3D.new()
	door_collision.size = Vector3(0.95, 2.05, 0.08)
	door_shape.shape = door_collision
	door_shape.position = Vector3(0.475, 1.025, 0.0)
	door_body.add_child(door_shape)
	_add_visual_box("DoorFrameLeft", Vector3(1.12, 1.025, 2.59), Vector3(0.09, 2.12, 0.16), trim)
	_add_visual_box("DoorFrameRight", Vector3(2.18, 1.025, 2.59), Vector3(0.09, 2.12, 0.16), trim)
	_add_visual_box("DoorFrameTop", Vector3(1.65, 2.10, 2.59), Vector3(1.14, 0.09, 0.16), trim)

func _build_extension_rooms() -> void:
	# Added apartment wing: dining room (3.0 x 5.4 m) then bathroom (3.0 x 5.4 m).
	# One world unit = one metre; total apartment footprint becomes 12.0 x 5.4 m (64.8 m²).
	var floor_mat := _mat(Color("#76685b"), 0.92)
	floor_mat.albedo_texture = load("res://assets/textures/bedroom_dark_wood_floor.png") as Texture2D
	floor_mat.uv1_scale = Vector3(2.2, 2.2, 2.2)
	var wall_mat := _mat(Color("#8b8176"), 0.96)
	wall_mat.albedo_texture = load("res://assets/textures/wall_plaster_subtle.png") as Texture2D
	# Extension bounds: x=-3.0..-9.0, z=-2.7..2.7.
	_add_static_box("WingFloor", Vector3(-6.0, -0.10, 0.0), Vector3(6.0, 0.20, 5.4), floor_mat)
	_add_static_box("WingCeiling", Vector3(-6.0, 2.70, 0.0), Vector3(6.0, 0.16, 5.4), _mat(Color("#17191b"), 0.96))
	_add_static_box("WingNorthWall", Vector3(-6.0, 1.35, -2.70), Vector3(6.0, 2.70, 0.20), wall_mat)
	_add_static_box("WingSouthWall", Vector3(-6.0, 1.35, 2.70), Vector3(6.0, 2.70, 0.20), wall_mat)
	_add_static_box("WingOuterWestWall", Vector3(-9.0, 1.35, 0.0), Vector3(0.20, 2.70, 5.4), wall_mat)
	# Partition separates dining from bathroom; a 0.9 m door opening remains at its centre.
	_add_static_box("BathPartitionNorth", Vector3(-6.0, 1.35, -1.65), Vector3(0.18, 2.70, 2.10), wall_mat)
	_add_static_box("BathPartitionSouth", Vector3(-6.0, 1.35, 1.65), Vector3(0.18, 2.70, 2.10), wall_mat)
	_add_static_box("BathPartitionHeader", Vector3(-6.0, 2.475, 0.0), Vector3(0.18, 0.45, 0.90), wall_mat)
	# Dining zone: measured 1.80 x 0.90 m table, chairs face IN toward the tabletop.
	# The dining pack chair's backrest is on local -Z, so north chair uses 0 and south uses PI.
	# Table is shifted to the south side; chairs sit at the two ends.
	# This leaves a continuous central approach to the bathroom opening (z = -0.45..0.45).
	_instance_model(MODEL_DINING_TABLE, prop_root, Vector3(-4.45, 0.0, 1.55), Vector3.ONE, 0.0)
	_instance_model(MODEL_DINING_CHAIR, prop_root, Vector3(-3.38, 0.0, 1.55), Vector3.ONE, -PI * 0.5)
	_instance_model(MODEL_DINING_CHAIR, prop_root, Vector3(-5.52, 0.0, 1.55), Vector3.ONE, PI * 0.5)
	# China cabinet sits flush to the north wall; its display/door face points south into the room.
	_instance_model(MODEL_CHINA_CABINET, prop_root, Vector3(-4.45, 0.0, -2.43), Vector3.ONE, 0.0)
	_instance_model(MODEL_FRUIT_BOWL, prop_root, Vector3(-4.45, 0.79, 1.55), Vector3.ONE, 0.0)
	_add_static_box("DiningTableCollision", Vector3(-4.45, 0.39, 1.55), Vector3(1.80, 0.78, 0.90), _mat(Color(0,0,0,0), 1.0), true, false)
	# Bathroom: wet zone at the far end, toilet and basin on opposing sides.
	_instance_model(MODEL_SHOWER_STALL, prop_root, Vector3(-7.72, 0.0, -1.62), Vector3(0.82, 0.82, 0.82), 0.0)
	# Rotate both bathroom fixtures 180 degrees and move them closer to their
	# adjoining walls, keeping their collision volumes aligned with the models.
	_instance_model(MODEL_TOILET, prop_root, Vector3(-8.58, 0.0, 0.72), Vector3(0.82, 0.82, 0.82), PI * 1.5)
	_instance_model(MODEL_SINK, prop_root, Vector3(-6.62, 0.0, 2.02), Vector3(0.78, 0.78, 0.78), PI * 0.5)
	_add_static_box("BathroomSinkCollision", Vector3(-6.62, 0.38, 2.02), Vector3(0.46, 0.76, 0.46), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_instance_model(MODEL_BATH_MAT, prop_root, Vector3(-7.35, 0.01, -0.30), Vector3(0.82, 1.0, 0.82), 0.0)
	_add_static_box("ShowerCollision", Vector3(-7.72, 0.84, -1.62), Vector3(0.78, 1.68, 0.78), _mat(Color(0,0,0,0), 1.0), true, false)
	_add_static_box("ToiletCollision", Vector3(-8.58, 0.30, 0.72), Vector3(0.42, 0.60, 0.48), _mat(Color(0,0,0,0), 1.0), true, false)
	# Defective ceiling light: low ambient brightness and a switch interaction that only gives narration.
	var bath_light := OmniLight3D.new()
	bath_light.name = "BathroomFaultyCeilingLight"
	bath_light.position = Vector3(-7.50, 2.42, 0.0)
	bath_light.light_color = Color("#f3d6a1")
	bath_light.light_energy = 0.85
	bath_light.omni_range = 4.0
	room_root.add_child(bath_light)
	var bath_flicker_timer := Timer.new()
	bath_flicker_timer.name = "BathroomFaultyLightFlicker"
	bath_flicker_timer.one_shot = false
	bath_flicker_timer.wait_time = 0.85
	room_root.add_child(bath_flicker_timer)
	bath_flicker_timer.timeout.connect(func():
		bath_light.light_energy = 0.06 if bath_light.light_energy > 0.2 else randf_range(0.62, 0.92)
		bath_flicker_timer.wait_time = randf_range(0.35, 1.7)
	)
	bath_flicker_timer.start()
	_add_visual_box("BathroomSwitchPlate", Vector3(-5.28, 1.35, -2.56), Vector3(0.12, 0.18, 0.035), _mat(Color("#d4c8ae"), 0.75))
	_add_interaction("bath_switch", Vector3(-5.28, 1.35, -2.40), 0.38)
	_add_static_box("WingDoorwayTrimA", Vector3(-3.02, 1.05, -0.55), Vector3(0.08, 2.10, 0.08), _mat(Color("#342a22"), 0.9))
	_add_static_box("WingDoorwayTrimB", Vector3(-3.02, 1.05, 0.55), Vector3(0.08, 2.10, 0.08), _mat(Color("#342a22"), 0.9))

func _build_furniture() -> void:
	# Bedroom layout: bed and nightstand share the north-wall line; wardrobe is flush to west wall.
	# Keep the central strip (x=-0.55..0.55, z=-0.35..1.55) free for player circulation.
	_instance_model(MODEL_BED, prop_root, Vector3(-1.78, 0.0, -1.72), Vector3.ONE, 0.0)
	# Nightstand is beside the bed and shares the same north-wall alignment.
	_instance_model(MODEL_NIGHTSTAND, prop_root, Vector3(-0.98, 0.0, -2.40), Vector3.ONE, 0.0)
	_instance_model(MODEL_BEDSIDE_LAMP, prop_root, Vector3(-0.98, 0.50, -2.53), Vector3.ONE, 0.0)
	_add_omni_light("BedsideNightLight", Vector3(-0.98, 1.10, -2.34), Color("#f4c98a"), 0.34, 2.25)
	# Wardrobe is flush to the west wall; its door face is rotated toward the room (+X).
	_instance_model(MODEL_WARDROBE, prop_root, Vector3(-2.66, 0.0, 1.25), Vector3.ONE, PI * 0.5)
	var curtain_material := _mat(Color("#3d4650"), 0.96)
	var curtain_left := _instance_model(MODEL_CURTAINS, prop_root, Vector3(-0.67, 0.65, -2.58), Vector3(0.45, 1.0, 1.0), 0.0)
	var curtain_right := _instance_model(MODEL_CURTAINS, prop_root, Vector3(0.67, 0.65, -2.58), Vector3(0.45, 1.0, 1.0), 0.0)
	_apply_material_override_recursive(curtain_left, curtain_material)
	_apply_material_override_recursive(curtain_right, curtain_material)
	# Desk and chair face each other; monitor/laptop screen faces the seated player from the south.
	# Desk is tucked against the east wall; the chair remains on the room-facing side.
	_instance_model(MODEL_DESK, prop_root, Vector3(1.95, 0.0, -0.42), Vector3.ONE, 0.0)
	_instance_model(MODEL_CHAIR, prop_root, Vector3(1.95, 0.0, 0.55), Vector3.ONE, PI)
	laptop_open = _instance_model(MODEL_LAPTOP, prop_root, Vector3(1.95, 0.743, -0.42), Vector3.ONE, 0.0)
	laptop_open.name = "LaptopOpen"
	_attach_laptop_work_screen()
	laptop_closed = _make_closed_laptop(Vector3(1.95, 0.761, -0.42))
	laptop_closed.visible = false
	_instance_model(MODEL_RUG, prop_root, Vector3(1.95, 0.005, 0.82), Vector3(0.92, 1.0, 0.88), 0.0)
	# Bookcase moves to the north-east wall section, clear of the desk footprint.
	_instance_model(MODEL_BOOKSHELF, prop_root, Vector3(1.95, 0.0, -2.38), Vector3.ONE, 0.0)
	_instance_model(MODEL_AIR_CONDITIONER, prop_root, Vector3(2.78, 2.28, 0.05), Vector3.ONE, -PI * 0.5)
	var wall_clock_path := "res://assets/imported/furniture_bedroom/LowPolyBedroomPack_v1.0/GLB/wall_clock.glb"
	_instance_model(wall_clock_path, prop_root, Vector3(2.78, 2.12, -1.72), Vector3.ONE, -PI * 0.5)
	# Personal storage: no bench or basket in the central walkway.
	_instance_model(MODEL_DRESSER, prop_root, Vector3(-0.58, 0.0, 2.40), Vector3.ONE, PI)
	_instance_model(MODEL_ALARM_CLOCK, prop_root, Vector3(-0.38, 0.85, 2.40), Vector3.ONE, PI)
	_instance_model(MODEL_PLANT_LARGE, prop_root, Vector3(2.22, 0.0, 1.65), Vector3(0.72, 0.72, 0.72), 0.0)
	# Picture is on the solid rear section of the west wall, not over the passage opening.
	_instance_model(MODEL_PICTURE_FRAME, prop_root, Vector3(2.76, 1.55, 1.82), Vector3(0.72, 0.72, 0.72), -PI * 0.5)
	_instance_model(MODEL_AP_MUG, prop_root, Vector3(2.48, 0.752, -0.60), Vector3.ONE, 0.0)
	_instance_model(MODEL_AP_BOOK_STACK, prop_root, Vector3(-0.80, 0.85, 2.40), Vector3.ONE, PI)
	var pillow := _instance_model(MODEL_AP_PILLOW, prop_root, Vector3(-1.78, 0.62, -1.42), Vector3.ONE, 0.0)
	pillow.rotation.x = PI * 0.5
	# Measured collision proxies; each leaves a clear 0.8 m central walking lane.
	_add_static_box("BedCollision", Vector3(-1.78, 0.45, -1.72), Vector3(0.96, 0.90, 1.91), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("NightstandCollision", Vector3(-0.98, 0.25, -2.40), Vector3(0.46, 0.50, 0.45), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("DeskCollision", Vector3(1.95, 0.376, -0.42), Vector3(1.72, 0.752, 0.61), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("ChairCollision", Vector3(1.95, 0.47, 0.55), Vector3(0.48, 0.94, 0.55), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("BookshelfCollision", Vector3(1.95, 1.095, -2.38), Vector3(0.94, 2.19, 0.34), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("WardrobeCollision", Vector3(-2.66, 1.0, 1.25), Vector3(0.66, 2.0, 1.22), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("DresserCollision", Vector3(-0.58, 0.425, 2.40), Vector3(1.0, 0.85, 0.49), _mat(Color(0, 0, 0, 0), 1.0), true, false)
	_add_static_box("PlantCollision", Vector3(2.22, 0.38, 1.65), Vector3(0.38, 0.76, 0.38), _mat(Color(0, 0, 0, 0), 1.0), true, false)

func _build_interactable_props() -> void:
	# All small personal items are placed on the desktop (top y ~= 0.75 m), not on the floor.
	# The story phone belongs on the bedside table so Hiếu can reach it after waking.
	world_phone = _make_phone_prop(Vector3(-0.98, 0.535, -2.25), false)
	prop_root.add_child(world_phone)
	phone_world_area = _add_interaction("phone", Vector3(-0.98, 0.72, -2.25), 0.52)
	var wallet := _instance_model(MODEL_WALLET, prop_root, Vector3(1.30, 0.755, -0.62), Vector3.ONE, 0.0)
	world_items["wallet"] = wallet
	_add_interaction("wallet", Vector3(1.30, 0.81, -0.62), 0.68)
	var key_model := _instance_model(MODEL_KEYS, prop_root, Vector3(2.22, 0.758, -0.48), Vector3.ONE, 0.0)
	world_items["keys"] = key_model
	_add_interaction("keys", Vector3(2.22, 0.82, -0.48), 0.95)
	var id_card := _make_id_card(Vector3(1.30, 0.7535, -0.18))
	prop_root.add_child(id_card)
	# The CCCD belongs inside Hiếu's wallet; it is no longer a separate desk pickup.
	id_card.visible = false
	_add_interaction("laptop", Vector3(1.95, 0.93, -0.42), 0.95)
	_add_interaction("clock", Vector3(2.48, 2.10, 0.10), 0.55)
	_add_interaction("window", Vector3(0.0, 1.55, -2.42), 1.15)
	_add_interaction("smoking", Vector3(-0.48, 1.14, -2.39), 0.82)
	var notebook := _make_world_notebook(Vector3(1.72, 0.775, -0.62))
	prop_root.add_child(notebook)
	world_items["notebook"] = notebook
	_add_interaction("notebook", Vector3(1.72, 0.84, -0.62), 0.72)
	_add_interaction("door", Vector3(1.65, 1.05, 2.35), 0.78)
	_build_smoking_props()


func _build_smoking_props() -> void:
	window_smoke_pack = Node3D.new()
	window_smoke_pack.name = "CigarettePackOnSill"
	window_smoke_pack.position = Vector3(-0.72, 1.08, -2.42)
	prop_root.add_child(window_smoke_pack)
	var pack_material := _mat(Color("#d9d1c3"), 0.88)
	var band_material := _mat(Color("#8c342d"), 0.78)
	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(0.095, 0.145, 0.038)
	body.mesh = body_mesh
	body.material_override = pack_material
	window_smoke_pack.add_child(body)
	var band := MeshInstance3D.new()
	var band_mesh := BoxMesh.new()
	band_mesh.size = Vector3(0.096, 0.035, 0.039)
	band.mesh = band_mesh
	band.position = Vector3(0.0, 0.025, 0.020)
	band.material_override = band_material
	window_smoke_pack.add_child(band)
	# Use HIT-provided low-poly cigarette mesh instead of a primitive box.
	var loose_cigarette := _instance_model(MODEL_CIGARETTE, window_smoke_pack, Vector3(0.22, -0.005, 0.02), Vector3(0.12, 0.12, 0.12), 90.0)
	if loose_cigarette == null:
		var fallback := MeshInstance3D.new()
		var fallback_mesh := CylinderMesh.new()
		fallback_mesh.top_radius = 0.0035
		fallback_mesh.bottom_radius = 0.0035
		fallback_mesh.height = 0.075
		fallback.mesh = fallback_mesh
		fallback.position = Vector3(0.22, -0.005, 0.02)
		fallback.rotation_degrees.z = 90.0
		fallback.material_override = _mat(Color("#e8e1d5"), 0.84)
		window_smoke_pack.add_child(fallback)
	window_lighter_prop = _instance_model(MODEL_LIGHTER, prop_root, Vector3(0.12, 1.09, -2.40), Vector3(0.55, 0.55, 0.55), 0.0)


func _build_room_lighting() -> void:
	var moon := DirectionalLight3D.new()
	moon.name = "ColdMoonlight"
	moon.rotation_degrees = Vector3(-28.0, 180.0, 0.0)
	moon.light_color = Color("#91b0d1")
	moon.light_energy = 0.42
	moon.shadow_enabled = false
	room_root.add_child(moon)
	# A broad cool spotlight starts just inside the window so Compatibility rendering
	# visibly paints the bed, desk edge and floor rather than leaving the room flat-black.
	var moon_beam := SpotLight3D.new()
	moon_beam.name = "MoonlightThroughWindow"
	moon_beam.position = Vector3(0.0, 2.05, -2.34)
	room_root.add_child(moon_beam)
	moon_beam.look_at(Vector3(0.15, 0.12, 0.55), Vector3.UP)
	moon_beam.light_color = Color("#9fc8ef")
	moon_beam.light_energy = 2.35
	moon_beam.light_specular = 0.28
	moon_beam.spot_range = 6.2
	moon_beam.spot_angle = 42.0
	moon_beam.spot_angle_attenuation = 0.72
	moon_beam.shadow_enabled = false
	_add_omni_light("BedsideWarmLight", Vector3(-1.06, 0.92, -0.78), Color("#d8a66e"), 0.12, 1.5)
	_add_omni_light("DeskWorkLight", Vector3(1.34, 1.05, -0.55), Color("#c6a77c"), 0.08, 1.35)
	_add_omni_light("WindowColdFill", Vector3(0.0, 1.85, -2.18), Color("#6f9fc4"), 0.82, 4.2)
	var rain_mat := StandardMaterial3D.new()
	rain_mat.albedo_color = Color(0.45, 0.62, 0.80, 0.34)
	rain_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rain_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var rain_mesh := BoxMesh.new()
	rain_mesh.size = Vector3(0.008, 0.18, 0.004)
	var rng := RandomNumberGenerator.new()
	rng.seed = 13013
	for index in range(32):
		var streak := MeshInstance3D.new()
		streak.mesh = rain_mesh
		streak.material_override = rain_mat
		streak.position = Vector3(rng.randf_range(-0.92, 0.92), rng.randf_range(1.12, 2.22), -2.96)
		streak.rotation.z = rng.randf_range(-0.10, 0.10)
		room_root.add_child(streak)

func _build_player() -> void:
	player = CharacterBody3D.new()
	player.name = "FirstPersonPlayer"
	player.position = Vector3(1.95, 0.0, 0.55)
	player.floor_snap_length = 0.25
	player.safe_margin = 0.02
	room_root.add_child(player)
	var capsule := CollisionShape3D.new()
	capsule.name = "PlayerCollisionShape"
	var capsule_shape := CapsuleShape3D.new()
	capsule_shape.radius = 0.27
	capsule_shape.height = 1.68
	capsule.shape = capsule_shape
	capsule.position.y = 0.84
	player.add_child(capsule)
	# The opening begins in a seated desk pose; disable the standing capsule until Hiếu wakes.
	capsule.disabled = true
	player_collision_shape = capsule
	camera = Camera3D.new()
	camera.name = "FirstPersonCamera"
	camera.current = true
	camera.fov = 72.0
	# Eye point for the seated work pose: clear the chair back and look directly at the laptop.
	camera.position = Vector3(0.0, 1.48, 0.0)
	camera.rotation = Vector3(deg_to_rad(-3.0), 0.0, 0.0)
	player.add_child(camera)
	held_anchor = Node3D.new()
	held_anchor.name = "HeldItemView"
	held_anchor.position = Vector3(0.22, -0.16, -0.48)
	camera.add_child(held_anchor)
	target_marker = MeshInstance3D.new()
	target_marker.name = "InteractionTargetMarker"
	var marker_mesh := SphereMesh.new()
	marker_mesh.radius = 0.035
	marker_mesh.height = 0.07
	target_marker.mesh = marker_mesh
	var marker_material := StandardMaterial3D.new()
	marker_material.albedo_color = Color("#f3c77a")
	marker_material.emission_enabled = true
	marker_material.emission = Color("#d79a43")
	marker_material.emission_energy_multiplier = 2.4
	marker_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	target_marker.material_override = marker_material
	target_marker.visible = false
	room_root.add_child(target_marker)

func _build_audio() -> void:
	dialogue_player = _new_audio_player("PhoneDialogue")
	sfx_player = _new_audio_player("EnvironmentalSFX")
	ring_player = _new_audio_player("PhoneRingtone")
	rain_player = _new_audio_player("WindowRain")
	ambience_player = _new_audio_player("DarkRoomAmbience")
	callback_player = _new_audio_player("CallbackTone")
	keyboard_player = _new_audio_player("OfficeKeyboard")
	breath_normal_player = _new_audio_player("HieuBreathingNormal")
	breath_fast_player = _new_audio_player("HieuBreathingFast")
	heartbeat_player = _new_audio_player("Heartbeat")
	whisper_player = _new_audio_player("Whispers")
	presence_player = _new_audio_player("PresencePassBy")
	ear_ringing_player = _new_audio_player("EarRinging")
	nightmare_player = _new_audio_player("NightmareDrone")
	nightmare_growl_player = _new_audio_player("NightmareCreatureGrowl")
	user_howl_player = _new_audio_player("UserGhostHowl")
	user_scare_player = _new_audio_player("UserScareHit")
	dread_player = _new_audio_player("DreadStinger")
	footstep_player = _new_audio_player("WoodFootsteps")
	walk_steps_player = _new_audio_player("UserWalkingFootsteps")
	run_steps_player = _new_audio_player("UserRunningFootsteps")
	door_jam_player = _new_audio_player("DoorWoodJam")
	_load_one_shot(door_jam_player, AUDIO_DOOR_JAM, -1.5)
	cat_window_player = AudioStreamPlayer3D.new()
	cat_window_player.name = "CatOutsideWindow"
	cat_window_player.position = Vector3(-1.25, 0.55, -3.25)
	cat_window_player.volume_db = -9.0
	cat_window_player.max_distance = 12.0
	cat_window_player.unit_size = 3.0
	room_root.add_child(cat_window_player)
	if ResourceLoader.exists(AUDIO_CAT_WINDOW):
		cat_window_player.stream = load(AUDIO_CAT_WINDOW) as AudioStream
	var master_level := float(settings.get_value("audio", "master", 0.82))
	AudioServer.set_bus_volume_db(0, linear_to_db(maxf(master_level, 0.001)))
	_load_and_play_loop(rain_player, AUDIO_RAIN, float(settings.get_value("audio", "rain", 0.30)))
	_load_and_play_loop(ambience_player, AUDIO_AMBIENCE, float(settings.get_value("audio", "ambience", 0.35)))
	dialogue_player.volume_db = linear_to_db(maxf(float(settings.get_value("audio", "voice", 1.0)), 0.001))
	_load_one_shot(ring_player, AUDIO_RING, -1.0)
	_load_one_shot(keyboard_player, AUDIO_KEYBOARD, -1.5)
	if keyboard_player.stream is AudioStreamWAV:
		(keyboard_player.stream as AudioStreamWAV).loop_mode = AudioStreamWAV.LOOP_FORWARD
	_load_one_shot(breath_normal_player, AUDIO_BREATH_NORMAL, -11.0)
	_load_one_shot(breath_fast_player, AUDIO_BREATH_FAST, -7.5)
	if breath_fast_player.stream is AudioStreamWAV:
		(breath_fast_player.stream as AudioStreamWAV).loop_mode = AudioStreamWAV.LOOP_FORWARD
	_load_one_shot(heartbeat_player, AUDIO_HEARTBEAT, -13.0)
	_load_one_shot(whisper_player, AUDIO_WHISPER, -17.0)
	_load_one_shot(presence_player, AUDIO_PRESENCE, -14.0)
	_load_one_shot(ear_ringing_player, AUDIO_EAR_RING, -15.0)
	_load_one_shot(nightmare_player, AUDIO_NIGHTMARE, -7.0)
	_load_one_shot(nightmare_growl_player, AUDIO_GROWL, -4.0)
	_load_one_shot(user_howl_player, AUDIO_USER_HOWL, -5.0)
	_load_one_shot(user_scare_player, AUDIO_USER_SCARE, -2.0)
	_load_one_shot(dread_player, AUDIO_DREAD, -2.0)
	_load_one_shot(footstep_player, AUDIO_STEP_WOOD_1, -14.0)
	var walk_stream := load(AUDIO_STEP_WALK_USER) as AudioStreamMP3 if ResourceLoader.exists(AUDIO_STEP_WALK_USER) else null
	if walk_stream != null:
		walk_stream.loop = true
		walk_steps_player.stream = walk_stream
		walk_steps_player.volume_db = -5.0
	var run_stream := load(AUDIO_STEP_RUN_USER) as AudioStreamMP3 if ResourceLoader.exists(AUDIO_STEP_RUN_USER) else null
	if run_stream != null:
		run_stream.loop = true
		run_steps_player.stream = run_stream
		run_steps_player.volume_db = -4.0
	_apply_opening_audio_mix()


func _apply_opening_audio_mix() -> void:
	var ambience_gain := linear_to_db(maxf(float(settings.get_value("audio", "ambience", 0.35)), 0.001))
	var audio_levels := {
		"ambience_player": -10.0,
		"sfx_player": -3.0,
		"heartbeat_player": -13.0,
		"whisper_player": -17.0,
		"presence_player": -14.0,
		"ear_ringing_player": -15.0,
		"nightmare_player": -7.0,
		"nightmare_growl_player": -4.0,
		"dread_player": -2.0,
		"breath_normal_player": -11.0,
		"breath_fast_player": -7.5,
		"footstep_player": -14.0,
		"keyboard_player": -13.0
	}
	for field_name in audio_levels.keys():
		var audio_player := get(field_name) as AudioStreamPlayer
		if audio_player != null:
			audio_player.volume_db = float(audio_levels[field_name]) + ambience_gain
	# Keyboard foley must be independently audible; it is not background ambience.
	if keyboard_player != null:
		keyboard_player.volume_db = -1.0


func _load_one_shot(audio: AudioStreamPlayer, path: String, volume_db: float) -> void:
	if audio == null or not ResourceLoader.exists(path):
		push_warning("Missing optional audio resource: " + path)
		return
	audio.stream = load(path) as AudioStream
	audio.volume_db = volume_db

func _new_audio_player(node_name: String) -> AudioStreamPlayer:
	var audio := AudioStreamPlayer.new()
	audio.name = node_name
	audio.process_mode = Node.PROCESS_MODE_PAUSABLE
	add_child(audio)
	return audio


func _load_and_play_loop(audio: AudioStreamPlayer, path: String, volume: float) -> void:
	if not ResourceLoader.exists(path):
		push_warning("Missing audio resource: " + path)
		return
	audio.stream = load(path) as AudioStream
	audio.volume_db = linear_to_db(maxf(volume, 0.001))
	if audio.stream is AudioStreamWAV:
		var wav := audio.stream as AudioStreamWAV
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	audio.play()


func _build_ui() -> void:
	ui_layer = CanvasLayer.new()
	ui_layer.name = "OpeningUI"
	ui_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(ui_layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_layer.add_child(root)
	title_card = Control.new()
	title_card.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.add_child(title_card)
	var title_back := ColorRect.new()
	title_back.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	title_back.color = Color(0.015, 0.018, 0.022, 0.82)
	title_back.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_card.add_child(title_back)
	var title := Label.new()
	title.text = "HIẾU — 27 TUỔI"
	title.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	title.position = Vector2(-450, -52)
	title.size = Vector2(900, 86)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 42)
	title.add_theme_color_override("font_color", Color("#e8dfd2"))
	title_card.add_child(title)
	var line := ColorRect.new()
	line.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	line.position = Vector2(-150, 50)
	line.size = Vector2(300, 1)
	line.color = GOLD
	title_card.add_child(line)
	target_prompt = Label.new()
	target_prompt.anchor_left = 0.5
	target_prompt.anchor_right = 0.5
	target_prompt.anchor_top = 0.84
	target_prompt.anchor_bottom = 0.91
	target_prompt.offset_left = -420
	target_prompt.offset_right = 420
	target_prompt.offset_bottom = 52
	target_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	target_prompt.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	target_prompt.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	target_prompt.add_theme_font_size_override("font_size", 16)
	target_prompt.add_theme_color_override("font_color", TEXT)
	root.add_child(target_prompt)
	crosshair = Label.new()
	crosshair.text = "+"
	crosshair.anchor_left = 0.5
	crosshair.anchor_right = 0.5
	crosshair.anchor_top = 0.5
	crosshair.anchor_bottom = 0.5
	crosshair.offset_left = -12
	crosshair.offset_right = 12
	crosshair.offset_top = -18
	crosshair.offset_bottom = 18
	crosshair.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	crosshair.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	crosshair.add_theme_font_size_override("font_size", 22)
	crosshair.add_theme_color_override("font_color", Color("#e6d6ba"))
	root.add_child(crosshair)
	_build_subtitle_ui(root)
	_build_survival_hud(root)
	_build_nightmare_overlay(root)
	blur_rect = ColorRect.new()
	blur_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	blur_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var blur_shader := Shader.new()
	blur_shader.code = """
shader_type canvas_item;
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float blur_amount : hint_range(0.0, 3.0) = 0.0;
void fragment() {
    vec2 uv = SCREEN_UV;
    vec2 px = SCREEN_PIXEL_SIZE * blur_amount * 2.0;
    vec4 c = texture(screen_texture, uv) * 0.40;
    c += texture(screen_texture, uv + vec2(px.x, 0.0)) * 0.15;
    c += texture(screen_texture, uv - vec2(px.x, 0.0)) * 0.15;
    c += texture(screen_texture, uv + vec2(0.0, px.y)) * 0.15;
    c += texture(screen_texture, uv - vec2(0.0, px.y)) * 0.15;
    COLOR = c;
}
"""
	var blur_material := ShaderMaterial.new()
	blur_material.shader = blur_shader
	blur_material.set_shader_parameter("blur_amount", 0.0)
	blur_rect.material = blur_material
	blur_rect.visible = false
	root.add_child(blur_rect)
	fade_rect = ColorRect.new()
	fade_rect.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade_rect.color = Color(0, 0, 0, 0)
	fade_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(fade_rect)
	_build_inventory_ui(root)
	_build_notebook_ui(root)
	_build_phone_ui(root)
	_build_pause_ui(root)
	_build_inspection_ui(root)


func _build_survival_hud(parent: Control) -> void:
	var panel := PanelContainer.new()
	panel.name = "SurvivalHUDPanel"
	panel.visible = false
	survival_hud_panel = panel
	panel.anchor_left = 0.025
	panel.anchor_right = 0.025
	panel.anchor_top = 0.035
	panel.anchor_bottom = 0.035
	panel.offset_right = 270.0
	panel.offset_bottom = 122.0
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.015, 0.020, 0.027, 0.62)
	panel_style.border_color = Color(0.48, 0.40, 0.32, 0.32)
	panel_style.set_border_width_all(1)
	panel_style.set_corner_radius_all(4)
	panel_style.content_margin_left = 12
	panel_style.content_margin_right = 12
	panel_style.content_margin_top = 8
	panel_style.content_margin_bottom = 8
	panel.add_theme_stylebox_override("panel", panel_style)
	parent.add_child(panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 3)
	panel.add_child(column)
	mental_value_label = _make_hud_label("TINH THẦN  100%")
	column.add_child(mental_value_label)
	mental_bar = _make_hud_bar(Color("#729bb2"))
	column.add_child(mental_bar)
	stamina_value_label = _make_hud_label("THỂ LỰC  100%")
	column.add_child(stamina_value_label)
	stamina_bar = _make_hud_bar(Color("#8a9f78"))
	column.add_child(stamina_bar)
	cigarette_count_label = _make_hud_label("THUỐC LÁ  3")
	cigarette_count_label.add_theme_color_override("font_color", Color("#a9a39b"))
	column.add_child(cigarette_count_label)


func _make_hud_label(value: String) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_override("font", load(FONT_UI) as Font)
	label.add_theme_font_size_override("font_size", 11)
	label.add_theme_color_override("font_color", Color("#d4d8dc"))
	return label


func _make_hud_bar(fill_color: Color) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.custom_minimum_size = Vector2(238.0, 6.0)
	bar.min_value = 0.0
	bar.max_value = 100.0
	bar.value = 100.0
	bar.show_percentage = false
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0.025, 0.032, 0.04, 0.88)
	var fill := StyleBoxFlat.new()
	fill.bg_color = fill_color
	bar.add_theme_stylebox_override("background", bg)
	bar.add_theme_stylebox_override("fill", fill)
	return bar


func _build_nightmare_overlay(parent: Control) -> void:
	dream_overlay = ColorRect.new()
	dream_overlay.name = "DreamTransition"
	dream_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dream_overlay.color = Color(0.0, 0.0, 0.0, 0.94)
	dream_overlay.modulate.a = 0.0
	dream_overlay.visible = false
	dream_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(dream_overlay)
	dream_face = TextureRect.new()
	dream_face.name = "NightmareFace"
	dream_face.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dream_face.offset_left = 0.0
	dream_face.offset_top = 0.0
	dream_face.offset_right = 0.0
	dream_face.offset_bottom = 0.0
	dream_face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dream_face.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	if ResourceLoader.exists(NIGHTMARE_IMAGE):
		dream_face.texture = load(NIGHTMARE_IMAGE) as Texture2D
	dream_face.modulate.a = 0.0
	dream_face.scale = Vector2.ONE
	dream_overlay.add_child(dream_face)
	dream_flash = ColorRect.new()
	dream_flash.name = "NightmareFlash"
	dream_flash.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dream_flash.color = Color("#dce9f5")
	dream_flash.modulate.a = 0.0
	dream_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	dream_overlay.add_child(dream_flash)

func _build_subtitle_ui(parent: Control) -> void:
	subtitle_panel = PanelContainer.new()
	subtitle_panel.anchor_left = 0.15
	subtitle_panel.anchor_right = 0.85
	subtitle_panel.anchor_top = 0.82
	subtitle_panel.anchor_bottom = 0.94
	subtitle_panel.visible = false
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.015, 0.018, 0.022, 0.90)
	style.border_color = Color("#8b6c49")
	style.border_width_top = 2
	style.set_corner_radius_all(4)
	style.content_margin_left = 30
	style.content_margin_right = 30
	style.content_margin_top = 12
	style.content_margin_bottom = 12
	subtitle_panel.add_theme_stylebox_override("panel", style)
	parent.add_child(subtitle_panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 5)
	subtitle_panel.add_child(column)
	speaker_label = Label.new()
	speaker_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	speaker_label.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	speaker_label.add_theme_font_size_override("font_size", 14)
	speaker_label.add_theme_color_override("font_color", GOLD)
	column.add_child(speaker_label)
	dialogue_label = Label.new()
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dialogue_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	dialogue_label.add_theme_font_override("font", load(FONT_UI) as Font)
	dialogue_label.add_theme_font_size_override("font_size", 20)
	dialogue_label.add_theme_color_override("font_color", TEXT)
	column.add_child(dialogue_label)



func _build_phone_ui(parent: Control) -> void:
	phone_root = Control.new()
	phone_root.name = "PhoneInterface"
	phone_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	phone_root.visible = false
	phone_root.process_mode = Node.PROCESS_MODE_ALWAYS
	parent.add_child(phone_root)
	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.0, 0.0, 0.0, 0.78)
	phone_root.add_child(shade)
	var shell := PanelContainer.new()
	shell.anchor_left = 0.5
	shell.anchor_right = 0.5
	shell.anchor_top = 0.5
	shell.anchor_bottom = 0.5
	shell.offset_left = -270.0
	shell.offset_right = 270.0
	shell.offset_top = -405.0
	shell.offset_bottom = 405.0
	var shell_style := StyleBoxFlat.new()
	shell_style.bg_color = Color("#10141b")
	shell_style.border_color = Color("#88704f")
	shell_style.set_border_width_all(3)
	shell_style.set_corner_radius_all(28)
	shell_style.content_margin_left = 18
	shell_style.content_margin_right = 18
	shell_style.content_margin_top = 18
	shell_style.content_margin_bottom = 18
	shell.add_theme_stylebox_override("panel", shell_style)
	phone_root.add_child(shell)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 10)
	shell.add_child(column)
	var top := HBoxContainer.new()
	phone_page_title = Label.new()
	phone_page_title.text = "HIẾU PHONE"
	phone_page_title.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	phone_page_title.add_theme_font_size_override("font_size", 19)
	phone_page_title.add_theme_color_override("font_color", TEXT)
	phone_page_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(phone_page_title)
	var close_button := Button.new()
	close_button.text = "F  ·  ĐÓNG"
	close_button.pressed.connect(_close_phone)
	_style_phone_button(close_button, false)
	top.add_child(close_button)
	column.add_child(top)
	var line := HSeparator.new()
	column.add_child(line)
	phone_content = VBoxContainer.new()
	phone_content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	phone_content.add_theme_constant_override("separation", 12)
	column.add_child(phone_content)
	phone_music_player = AudioStreamPlayer.new()
	phone_music_player.name = "PhoneMusicPlayer"
	phone_music_player.bus = "Master"
	add_child(phone_music_player)
	phone_music_player.finished.connect(_on_phone_track_finished)
	phone_call_player = AudioStreamPlayer.new()
	phone_call_player.name = "PhoneCallRingback"
	if ResourceLoader.exists(AUDIO_CALLBACK):
		phone_call_player.stream = load(AUDIO_CALLBACK) as AudioStream
	add_child(phone_call_player)
	phone_call_player.finished.connect(_on_phone_call_tone_finished)


func _style_phone_button(button: Button, primary: bool = true) -> void:
	button.custom_minimum_size.y = 48
	button.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", TEXT)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#273343") if primary else Color("#1a2029")
	normal.border_color = Color("#a88a5e")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(8)
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#39495d")
	button.add_theme_stylebox_override("hover", hover)


func _phone_clear_content() -> void:
	phone_music_track_label = null
	phone_music_status_label = null
	phone_music_progress = null
	phone_volume_label = null
	phone_call_status_label = null
	for child in phone_content.get_children():
		child.queue_free()


func _open_phone() -> void:
	if not inventory_items.has("phone") or current_held_item != "phone" or game_state != "free":
		_set_prompt("HÃY CẦM ĐIỆN THOẠI TRÊN TAY TRƯỚC")
		return
	phone_open = true
	phone_root.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_phone_show_home()


func _close_phone() -> void:
	phone_open = false
	if phone_root != null:
		phone_root.visible = false
	if not is_paused and not inventory_open:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _phone_show_home() -> void:
	_phone_clear_content()
	phone_page_title.text = "HIẾU PHONE"
	var home := Control.new()
	home.custom_minimum_size = Vector2(500, 690)
	phone_content.add_child(home)
	var wallpaper := TextureRect.new()
	wallpaper.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	wallpaper.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	wallpaper.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	if ResourceLoader.exists(PHONE_WALLPAPER):
		wallpaper.texture = load(PHONE_WALLPAPER) as Texture2D
	home.add_child(wallpaper)
	var tint := ColorRect.new()
	tint.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	tint.color = Color(0.025, 0.035, 0.05, 0.50)
	home.add_child(tint)
	var apps := GridContainer.new()
	apps.columns = 3
	apps.anchor_left = 0.05
	apps.anchor_right = 0.95
	apps.anchor_top = 0.06
	apps.anchor_bottom = 0.25
	apps.add_theme_constant_override("h_separation", 12)
	apps.add_theme_constant_override("v_separation", 12)
	home.add_child(apps)
	for app_data in [
		["☎  CUỘC GỌI", Callable(self, "_phone_show_calls")],
		["✉  TIN NHẮN", Callable(self, "_phone_show_messages")],
		["♫  ÂM NHẠC", Callable(self, "_phone_show_music")]
	]:
		var app_button := Button.new()
		app_button.text = str(app_data[0])
		app_button.custom_minimum_size = Vector2(135, 66)
		_style_phone_button(app_button, true)
		app_button.pressed.connect(app_data[1])
		apps.add_child(app_button)
	var greeting := Label.new()
	greeting.text = "HIẾU  ·  ĐIỆN THOẠI CÁ NHÂN"
	greeting.position = Vector2(18, 630)
	greeting.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	greeting.add_theme_font_size_override("font_size", 17)
	greeting.add_theme_color_override("font_color", TEXT)
	home.add_child(greeting)


func _phone_add_back_button() -> void:
	var back := Button.new()
	back.text = "←  MÀN HÌNH CHÍNH"
	_style_phone_button(back, false)
	back.pressed.connect(_phone_show_home)
	phone_content.add_child(back)


func _phone_show_calls() -> void:
	_phone_clear_content()
	phone_page_title.text = "CUỘC GỌI"
	_phone_add_back_button()
	var info := Label.new()
	info.text = "GẦN ĐÂY\n\nTRANG  ·  EM GÁI\nCuộc gọi nhỡ · Đêm mưa\n\nSố liên hệ: Trang"
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.custom_minimum_size.y = 220
	info.add_theme_font_override("font", load(FONT_UI) as Font)
	info.add_theme_font_size_override("font_size", 19)
	info.add_theme_color_override("font_color", TEXT)
	phone_content.add_child(info)
	phone_call_status_label = Label.new()
	phone_call_status_label.text = "Bạn có thể gọi lại cho Trang."
	phone_call_status_label.add_theme_color_override("font_color", GOLD)
	phone_content.add_child(phone_call_status_label)
	var call_button := Button.new()
	call_button.text = "☎  GỌI LẠI TRANG"
	_style_phone_button(call_button, true)
	call_button.pressed.connect(_phone_call_sister)
	phone_content.add_child(call_button)


func _on_phone_call_tone_finished() -> void:
	if phone_call_timer > 0.0 and phone_call_player != null:
		phone_call_player.play()


func _phone_call_sister() -> void:
	if phone_call_player == null or phone_call_player.stream == null:
		phone_call_status_label.text = "Không tìm thấy âm báo cuộc gọi."
		return
	phone_call_player.stop()
	phone_call_player.play()
	phone_call_timer = 18.0
	phone_call_status_label.text = "Đang gọi Trang…  tút… tút…"


func _phone_show_messages() -> void:
	_phone_clear_content()
	phone_page_title.text = "TIN NHẮN"
	_phone_add_back_button()
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	phone_content.add_child(scroll)
	var messages := VBoxContainer.new()
	messages.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	messages.add_theme_constant_override("separation", 12)
	scroll.add_child(messages)
	for item in [
		["BA", "Mày đã chọn rời khỏi nhà thì đừng quay về khi chưa biết mình sai ở đâu.", false],
		["HIẾU", "Con không muốn cãi nhau thêm nữa. Con cần thời gian.", true],
		["BA", "Từ giờ chuyện trong nhà không cần mày xen vào.", false],
		["TRANG", "Anh Hiếu ơi, em vẫn giữ số điện thoại cũ của anh." , false],
		["TRANG", "Em nhớ anh. Nhà mình lâu rồi không còn như trước nữa.", false],
		["TRANG", "Khi nào anh đọc được tin nhắn thì gọi cho em nhé.", false]
	]:
		var bubble := PanelContainer.new()
		var bubble_style := StyleBoxFlat.new()
		bubble_style.bg_color = Color("#283b50") if bool(item[2]) else Color("#292b2d")
		bubble_style.set_corner_radius_all(10)
		bubble_style.content_margin_left = 12
		bubble_style.content_margin_right = 12
		bubble_style.content_margin_top = 9
		bubble_style.content_margin_bottom = 9
		bubble.add_theme_stylebox_override("panel", bubble_style)
		var text_column := VBoxContainer.new()
		var sender := Label.new()
		sender.text = str(item[0])
		sender.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
		sender.add_theme_color_override("font_color", GOLD)
		text_column.add_child(sender)
		var body := Label.new()
		body.text = str(item[1])
		body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		body.add_theme_font_override("font", load(FONT_UI) as Font)
		body.add_theme_font_size_override("font_size", 15)
		body.add_theme_color_override("font_color", TEXT)
		text_column.add_child(body)
		bubble.add_child(text_column)
		messages.add_child(bubble)


func _phone_show_music() -> void:
	_phone_clear_content()
	phone_page_title.text = "ÂM NHẠC"
	_phone_add_back_button()
	phone_music_track_label = Label.new()
	phone_music_track_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phone_music_track_label.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	phone_music_track_label.add_theme_font_size_override("font_size", 22)
	phone_music_track_label.add_theme_color_override("font_color", GOLD)
	phone_content.add_child(phone_music_track_label)
	phone_music_status_label = Label.new()
	phone_music_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	phone_music_status_label.add_theme_color_override("font_color", MUTED)
	phone_content.add_child(phone_music_status_label)
	phone_music_progress = ProgressBar.new()
	phone_music_progress.min_value = 0.0
	phone_music_progress.max_value = 100.0
	phone_music_progress.show_percentage = false
	phone_content.add_child(phone_music_progress)
	var controls := HBoxContainer.new()
	controls.alignment = BoxContainer.ALIGNMENT_CENTER
	controls.add_theme_constant_override("separation", 8)
	phone_content.add_child(controls)
	for pair in [
		["|◀", Callable(self, "_phone_previous_track")],
		["▶ / II", Callable(self, "_phone_toggle_music")],
		["■", Callable(self, "_phone_stop_music")],
		["▶|", Callable(self, "_phone_next_track")]
	]:
		var control_button := Button.new()
		control_button.text = str(pair[0])
		control_button.custom_minimum_size = Vector2(96, 54)
		_style_phone_button(control_button, true)
		control_button.pressed.connect(pair[1])
		controls.add_child(control_button)
	var volume_title := Label.new()
	volume_title.text = "ÂM LƯỢNG NHẠC"
	volume_title.add_theme_color_override("font_color", TEXT)
	phone_content.add_child(volume_title)
	var volume_row := HBoxContainer.new()
	phone_content.add_child(volume_row)
	var volume_slider := HSlider.new()
	volume_slider.min_value = 0.0
	volume_slider.max_value = 1.0
	volume_slider.step = 0.01
	volume_slider.value = phone_music_volume
	volume_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	volume_slider.value_changed.connect(_phone_set_music_volume)
	volume_row.add_child(volume_slider)
	phone_volume_label = Label.new()
	phone_volume_label.text = str(roundi(phone_music_volume * 100.0)) + "%"
	phone_volume_label.custom_minimum_size.x = 48
	volume_row.add_child(phone_volume_label)
	var tracks_title := Label.new()
	tracks_title.text = "DANH SÁCH PHÁT"
	tracks_title.add_theme_color_override("font_color", GOLD)
	phone_content.add_child(tracks_title)
	for index in range(PHONE_TRACKS.size()):
		var track_button := Button.new()
		track_button.text = str(index + 1) + ".  " + str(PHONE_TRACKS[index]["title"])
		_style_phone_button(track_button, false)
		track_button.pressed.connect(_phone_play_track.bind(index))
		phone_content.add_child(track_button)
	_update_phone_music_ui()


func _phone_play_track(index: int) -> void:
	if index < 0 or index >= PHONE_TRACKS.size():
		return
	phone_track_index = index
	phone_track_listen_seconds = 0.0
	var track_path := str(PHONE_TRACKS[index]["path"])
	if not ResourceLoader.exists(track_path):
		phone_music_status_label.text = "Không tìm thấy tệp nhạc."
		return
	phone_music_player.stop()
	phone_music_player.stream_paused = false
	phone_music_player.stream = load(track_path) as AudioStream
	phone_music_player.volume_db = linear_to_db(maxf(0.001, phone_music_volume))
	phone_music_player.play()
	_update_phone_music_ui()


func _phone_toggle_music() -> void:
	if phone_music_player.stream == null:
		_phone_play_track(phone_track_index)
	elif phone_music_player.playing and not phone_music_player.stream_paused:
		phone_music_player.stream_paused = true
		phone_music_status_label.text = "Đã tạm dừng"
	else:
		var track_length := phone_music_player.stream.get_length()
		phone_music_player.stream_paused = false
		if phone_music_player.get_playback_position() <= 0.0 or (track_length > 0.0 and phone_music_player.get_playback_position() >= track_length - 0.1):
			phone_track_listen_seconds = 0.0
			phone_music_player.play()
		phone_music_status_label.text = "Đang phát"


func _phone_stop_music() -> void:
	if phone_music_player != null:
		phone_music_player.stop()
	phone_track_listen_seconds = 0.0
	if is_instance_valid(phone_music_status_label):
		phone_music_status_label.text = "Đã dừng"


func _phone_previous_track() -> void:
	_phone_play_track(posmod(phone_track_index - 1, PHONE_TRACKS.size()))


func _phone_next_track() -> void:
	_phone_play_track(posmod(phone_track_index + 1, PHONE_TRACKS.size()))


func _phone_set_music_volume(value: float) -> void:
	phone_music_volume = clampf(value, 0.0, 1.0)
	if phone_music_player != null:
		phone_music_player.volume_db = linear_to_db(maxf(0.001, phone_music_volume))
	if is_instance_valid(phone_volume_label):
		phone_volume_label.text = str(roundi(phone_music_volume * 100.0)) + "%"


func _update_phone_music_ui() -> void:
	if not is_instance_valid(phone_music_track_label):
		return
	phone_music_track_label.text = str(PHONE_TRACKS[phone_track_index]["title"])
	if is_instance_valid(phone_music_status_label) and not phone_music_player.playing:
		phone_music_status_label.text = "Chưa phát"
	_update_phone_music_progress()


func _update_phone_music_progress() -> void:
	if not is_instance_valid(phone_music_progress) or phone_music_player == null or phone_music_player.stream == null:
		return
	var duration := phone_music_player.stream.get_length()
	if duration > 0.0:
		phone_music_progress.value = clampf(phone_music_player.get_playback_position() / duration * 100.0, 0.0, 100.0)


func _on_phone_track_finished() -> void:
	var duration := phone_music_player.stream.get_length() if phone_music_player.stream != null else 0.0
	if duration > 0.0 and phone_track_listen_seconds >= duration * 0.85 and survival != null:
		survival.call("recover_mental", 6.0)
		_update_survival_hud()
		_update_mental_effects()
		if is_instance_valid(phone_music_status_label):
			phone_music_status_label.text = "Đã nghe hết bài  ·  TINH THẦN +6"
	else:
		if is_instance_valid(phone_music_status_label):
			phone_music_status_label.text = "Bài hát đã kết thúc"
	phone_track_listen_seconds = 0.0
	_update_phone_music_progress()


func _build_inventory_ui(parent: Control) -> void:
	inventory_panel = PanelContainer.new()
	inventory_panel.position = Vector2(190, 115)
	inventory_panel.size = Vector2(1220, 670)
	inventory_panel.visible = false
	inventory_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#111316")
	panel_style.border_color = Color("#94744f")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(7)
	panel_style.content_margin_left = 28
	panel_style.content_margin_right = 28
	panel_style.content_margin_top = 24
	panel_style.content_margin_bottom = 24
	inventory_panel.add_theme_stylebox_override("panel", panel_style)
	parent.add_child(inventory_panel)
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 18)
	inventory_panel.add_child(outer)
	var header := HBoxContainer.new()
	var title := Label.new()
	title.text = "ĐỒ CÁ NHÂN"
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 29)
	title.add_theme_color_override("font_color", TEXT)
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(title)
	var hint := Label.new()
	hint.text = "TAB  ·  MỞ / ĐÓNG"
	hint.add_theme_font_override("font", load(FONT_UI) as Font)
	hint.add_theme_font_size_override("font_size", 13)
	hint.add_theme_color_override("font_color", MUTED)
	header.add_child(hint)
	outer.add_child(header)
	_add_ui_divider(outer)
	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 24)
	outer.add_child(body)
	var left := VBoxContainer.new()
	left.custom_minimum_size.x = 470
	left.add_theme_constant_override("separation", 12)
	body.add_child(left)
	var grid := GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	left.add_child(grid)
	var slot_names := ["ĐIỆN THOẠI", "VÍ TIỀN", "CHÌA KHÓA", "BAO THUỐC", "BẬT LỬA", "SỔ TAY"]
	var slot_ids := ["phone", "wallet", "keys", "cigarettes", "lighter", "notebook"]
	var slot_icons := [ICON_PHONE, ICON_WALLET, ICON_KEYS, "", "", ""]
	for index in range(slot_ids.size()):
		var button := Button.new()
		button.custom_minimum_size = Vector2(145, 104)
		if not str(slot_icons[index]).is_empty():
			button.icon = load(slot_icons[index]) as Texture2D
		# icon_max_width is a Button theme constant, not a Button instance property.
		button.add_theme_constant_override("icon_max_width", 42)
		button.text = slot_names[index] + "\nCHƯA THU THẬP"
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
		button.add_theme_font_size_override("font_size", 14)
		button.add_theme_color_override("font_color", TEXT)
		button.add_theme_color_override("font_disabled_color", Color("#77736e"))
		button.add_theme_color_override("icon_normal_color", Color("#ead9bd"))
		button.add_theme_color_override("icon_disabled_color", Color("#77736e"))
		button.add_theme_stylebox_override("normal", _ui_button_style(false))
		button.add_theme_stylebox_override("hover", _ui_button_style(true))
		button.pressed.connect(_select_inventory_slot.bind(str(slot_ids[index])))
		grid.add_child(button)
		inventory_slot_buttons.append(button)
	var scroll_hint := Label.new()
	scroll_hint.text = "LĂN CHUỘT ĐỂ CHUYỂN  ·  LẤY ĐỂ CẦM  ·  F ĐỂ DÙNG  ·  E ĐỂ TƯƠNG TÁC"
	scroll_hint.add_theme_font_override("font", load(FONT_UI) as Font)
	scroll_hint.add_theme_font_size_override("font_size", 12)
	scroll_hint.add_theme_color_override("font_color", MUTED)
	left.add_child(scroll_hint)
	var right := VBoxContainer.new()
	right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right.add_theme_constant_override("separation", 12)
	body.add_child(right)
	var selected_title := Label.new()
	selected_title.name = "SelectedItemTitle"
	selected_title.text = "CHỌN MỘT VẬT PHẨM"
	selected_title.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	selected_title.add_theme_font_size_override("font_size", 21)
	selected_title.add_theme_color_override("font_color", GOLD)
	right.add_child(selected_title)
	var desc := Label.new()
	desc.name = "SelectedItemDescription"
	desc.custom_minimum_size = Vector2(0, 132)
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.add_theme_font_override("font", load(FONT_UI) as Font)
	desc.add_theme_font_size_override("font_size", 16)
	desc.add_theme_color_override("font_color", MUTED)
	right.add_child(desc)
	var state_label := Label.new()
	state_label.name = "SelectedItemState"
	state_label.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	state_label.add_theme_font_size_override("font_size", 13)
	state_label.add_theme_color_override("font_color", GOLD)
	right.add_child(state_label)
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	right.add_child(spacer)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 10)
	right.add_child(actions)
	var take := _make_ui_button("LẤY", Callable(self, "_inventory_take"))
	var stow := _make_ui_button("CẤT", Callable(self, "_inventory_stow"))
	var inspect := _make_ui_button("XEM", Callable(self, "_inventory_inspect"))
	actions.add_child(take)
	actions.add_child(stow)
	actions.add_child(inspect)
	_refresh_inventory_ui()


func _build_notebook_ui(parent: Control) -> void:
	notebook_panel = Control.new()
	notebook_panel.name = "HandbookOverlay"
	notebook_panel.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	notebook_panel.visible = false
	notebook_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	notebook_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	parent.add_child(notebook_panel)
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.015, 0.012, 0.01, 0.84)
	notebook_panel.add_child(dim)
	var book := PanelContainer.new()
	book.name = "OpenNotebook"
	book.anchor_left = 0.10
	book.anchor_right = 0.90
	book.anchor_top = 0.10
	book.anchor_bottom = 0.88
	var book_style := StyleBoxFlat.new()
	book_style.bg_color = Color("#30231d")
	book_style.border_color = Color("#9b7952")
	book_style.set_border_width_all(3)
	book_style.set_corner_radius_all(8)
	book_style.content_margin_left = 18
	book_style.content_margin_right = 18
	book_style.content_margin_top = 18
	book_style.content_margin_bottom = 18
	book.add_theme_stylebox_override("panel", book_style)
	notebook_panel.add_child(book)
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 10)
	book.add_child(outer)
	var heading := Label.new()
	heading.text = "SỔ TAY HƯỚNG DẪN"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_override("font", load(FONT_TITLE) as Font)
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#e8d5b4"))
	outer.add_child(heading)
	var spread := HBoxContainer.new()
	spread.add_theme_constant_override("separation", 8)
	spread.size_flags_vertical = Control.SIZE_EXPAND_FILL
	outer.add_child(spread)
	for side in range(2):
		var page := PanelContainer.new()
		page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		page.size_flags_vertical = Control.SIZE_EXPAND_FILL
		var page_style := StyleBoxFlat.new()
		page_style.bg_color = Color("#e6dcc5")
		page_style.border_color = Color("#b6a17d")
		page_style.set_border_width_all(1)
		page_style.content_margin_left = 22
		page_style.content_margin_right = 22
		page_style.content_margin_top = 18
		page_style.content_margin_bottom = 18
		page.add_theme_stylebox_override("panel", page_style)
		spread.add_child(page)
		var page_column := VBoxContainer.new()
		page_column.add_theme_constant_override("separation", 12)
		page.add_child(page_column)
		var page_title := Label.new()
		page_title.name = "HandbookPageTitle" + str(side)
		page_title.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
		page_title.add_theme_font_size_override("font_size", 20)
		page_title.add_theme_color_override("font_color", Color("#49372a"))
		page_column.add_child(page_title)
		var illustration := Label.new()
		illustration.name = "HandbookIllustration" + str(side)
		illustration.custom_minimum_size.y = 88
		illustration.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		illustration.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		illustration.add_theme_font_size_override("font_size", 34)
		illustration.add_theme_color_override("font_color", Color("#72583d"))
		page_column.add_child(illustration)
		var content := RichTextLabel.new()
		content.name = "HandbookPageText" + str(side)
		content.bbcode_enabled = true
		content.fit_content = true
		content.scroll_active = false
		content.size_flags_vertical = Control.SIZE_EXPAND_FILL
		content.add_theme_font_override("normal_font", load(FONT_UI) as Font)
		content.add_theme_font_size_override("normal_font_size", 16)
		content.add_theme_color_override("default_color", Color("#3c342b"))
		page_column.add_child(content)
		notebook_left_text = content if side == 0 else notebook_left_text
		notebook_right_text = content if side == 1 else notebook_right_text
	var footer := HBoxContainer.new()
	outer.add_child(footer)
	notebook_page_counter = Label.new()
	notebook_page_counter.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	notebook_page_counter.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	notebook_page_counter.add_theme_color_override("font_color", Color("#e8d5b4"))
	footer.add_child(notebook_page_counter)
	var hint := Label.new()
	hint.text = "LĂN CHUỘT: LẬT TRANG     F: ĐÓNG SỔ"
	hint.add_theme_font_override("font", load(FONT_UI) as Font)
	hint.add_theme_font_size_override("font_size", 13)
	hint.add_theme_color_override("font_color", Color("#d8c6a8"))
	footer.add_child(hint)
	_update_notebook_pages()


func _notebook_pages() -> Array[Dictionary]:
	return [
		{"title":"01 · ĐIỀU KHIỂN CƠ BẢN","art":"[ W ]   [ A ]   [ S ]   [ D ]","body":"[b]DI CHUYỂN[/b]\\nW A S D — Đi tới, sang trái, lùi, sang phải.\\n\\n[b]TƯƠNG TÁC[/b]\\nE — Tương tác với cửa, điện thoại và đồ vật khi dấu ngắm hướng vào chúng.\\n\\n[b]QUAN SÁT[/b]\\nChuột — Nhìn xung quanh.\\nChuột trái — Tiếp tục lời dẫn hoặc xác nhận ở một số cảnh."},
		{"title":"02 · DI CHUYỂN & TÚI ĐỒ","art":"[ SHIFT ]   [ TAB ]   [ E ]","body":"[b]CHẠY[/b]\\nGiữ SHIFT — Chạy nhanh. Thể lực sẽ giảm; thả SHIFT để hồi sức.\\n\\n[b]ĐỒ CÁ NHÂN[/b]\\nTAB — Mở hoặc đóng túi đồ.\\nLăn chuột — Chuyển vật phẩm.\\nChọn vật phẩm rồi nhấn LẤY để cầm trên tay.\\n\\n[b]SỬ DỤNG[/b]\\nF — Dùng bật lửa hoặc mở Sổ Tay Hướng Dẫn khi đang cầm sổ."},
		{"title":"03 · VẬT PHẨM THIẾT YẾU","art":"[ BẬT LỬA ]   [ THUỐC LÁ ]","body":"[b]BẬT LỬA[/b]\\nDùng để soi sáng những góc tối gần Hiếu và châm thuốc. Cầm bật lửa rồi nhấn F để bật/tắt.\\n\\n[b]THUỐC LÁ[/b]\\nGiúp Hiếu xả stress, hồi phục tinh thần và giảm hoảng loạn. Mỗi lần sử dụng sẽ tiêu hao một điếu.\\n\\n[b]LỜI KHUYÊN[/b]\\nHãy dùng tiết kiệm. Không biết phía trước còn cần bình tĩnh đến mức nào."},
		{"title":"04 · TÌM VẬT PHẨM","art":"⌂   BÀN LÀM VIỆC   ·   CỬA SỔ","body":"[b]ĐỒ CÁ NHÂN[/b]\\nVí tiền, giấy tờ và chùm chìa khóa nằm trong căn hộ. Quan sát mặt bàn và khu vực sinh hoạt trước khi rời đi.\\n\\n[b]THUỐC LÁ & BẬT LỬA[/b]\\nCó thể tìm thấy gần bậu cửa sổ trong căn phòng. Hãy nhìn kỹ khu vực cửa sổ và dùng E khi dấu ngắm hiện lời nhắc.\\n\\n[b]MẸO[/b]\\nĐưa dấu ngắm vào vật thể có thể tương tác để hiện hướng dẫn."},
		{"title":"05 · SINH TỒN","art":"···   LẮNG NGHE   ···","body":"[b]GIỮ BÌNH TĨNH[/b]\\nÂm thanh trong căn hộ có thể báo hiệu điều bất thường. Đừng vội chạy nếu chưa cần thiết.\\n\\n[b]THỂ LỰC[/b]\\nKhông chạy liên tục. Dành sức cho lúc thật sự cần.\\n\\n[b]GHI NHỚ[/b]\\nSổ tay có thể được mở bất cứ lúc nào khi Hiếu đang cầm nó. Nhấn F để đóng và trở lại cuộc chơi."}
	]


func _update_notebook_pages() -> void:
	if notebook_panel == null:
		return
	var pages := _notebook_pages()
	var left_index := notebook_page_index * 2
	var right_index := left_index + 1
	var book := notebook_panel.find_child("OpenNotebook", true, false)
	if book == null:
		return
	for side in range(2):
		var idx := left_index if side == 0 else right_index
		var title := book.find_child("HandbookPageTitle" + str(side), true, false) as Label
		var art := book.find_child("HandbookIllustration" + str(side), true, false) as Label
		var body := book.find_child("HandbookPageText" + str(side), true, false) as RichTextLabel
		if idx < pages.size():
			title.text = str(pages[idx]["title"])
			art.text = str(pages[idx]["art"])
			body.text = str(pages[idx]["body"])
			title.visible = true
			art.visible = true
			body.visible = true
		else:
			title.text = ""
			art.text = ""
			body.text = "[i]Hết nội dung sổ tay.[/i]"
	notebook_page_counter.text = "TRANG %d–%d / %d" % [left_index + 1, mini(right_index + 1, pages.size()), pages.size()]


func _open_notebook() -> void:
	if current_held_item != "notebook" or notebook_panel == null:
		_set_prompt("CẦN CẦM SỔ TAY HƯỚNG DẪN TRÊN TAY")
		return
	notebook_open = true
	notebook_page_index = 0
	_update_notebook_pages()
	notebook_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_notebook() -> void:
	notebook_open = false
	if notebook_panel != null:
		notebook_panel.visible = false
	if not inventory_open and not is_paused:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _change_notebook_page(direction: int) -> void:
	var max_spread := int(ceil(float(_notebook_pages().size()) / 2.0)) - 1
	notebook_page_index = clampi(notebook_page_index + direction, 0, max_spread)
	_update_notebook_pages()


func _build_pause_ui(parent: Control) -> void:
	pause_backdrop = ColorRect.new()
	pause_backdrop.name = "PauseBackdrop"
	pause_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	pause_backdrop.color = Color(0.0, 0.0, 0.0, 0.72)
	pause_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	pause_backdrop.visible = false
	pause_backdrop.process_mode = Node.PROCESS_MODE_ALWAYS
	parent.add_child(pause_backdrop)
	pause_panel = PanelContainer.new()
	pause_panel.position = Vector2(455, 165)
	pause_panel.size = Vector2(690, 570)
	pause_panel.visible = false
	pause_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#0b0d10", 0.98)
	style.border_color = Color("#8b6547")
	style.set_border_width_all(2)
	style.set_corner_radius_all(8)
	style.content_margin_left = 42
	style.content_margin_right = 42
	style.content_margin_top = 28
	style.content_margin_bottom = 28
	pause_panel.add_theme_stylebox_override("panel", style)
	parent.add_child(pause_panel)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 14)
	pause_panel.add_child(column)
	var title := Label.new()
	title.text = "TẠM DỪNG"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 31)
	title.add_theme_color_override("font_color", TEXT)
	column.add_child(title)
	_add_ui_divider(column)
	column.add_child(_make_ui_button("TIẾP TỤC", Callable(self, "_resume_game")))
	column.add_child(_make_ui_button("CÀI ĐẶT", Callable(self, "_open_pause_settings")))
	column.add_child(_make_ui_button("CHƠI LẠI", Callable(self, "_restart_opening")))
	column.add_child(_make_ui_button("VỀ MENU CHÍNH", Callable(self, "_return_to_menu")))
	var footer_line := ColorRect.new()
	footer_line.custom_minimum_size = Vector2(0, 1)
	footer_line.color = Color("#6d5238")
	column.add_child(footer_line)
	var note := Label.new()
	note.text = "ESC  ·  TIẾP TỤC TRÒ CHƠI"
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.add_theme_font_size_override("font_size", 12)
	note.add_theme_color_override("font_color", MUTED)
	column.add_child(note)


func _build_inspection_ui(parent: Control) -> void:
	inspection_panel = PanelContainer.new()
	inspection_panel.position = Vector2(310, 145)
	inspection_panel.size = Vector2(980, 610)
	inspection_panel.visible = false
	inspection_panel.process_mode = Node.PROCESS_MODE_ALWAYS
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#111417", 0.98)
	style.border_color = GOLD
	style.set_border_width_all(2)
	style.set_corner_radius_all(8)
	style.content_margin_left = 36
	style.content_margin_right = 36
	style.content_margin_top = 30
	style.content_margin_bottom = 30
	inspection_panel.add_theme_stylebox_override("panel", style)
	parent.add_child(inspection_panel)


func _add_ui_divider(parent: Control) -> void:
	var line := ColorRect.new()
	line.custom_minimum_size = Vector2(0, 1)
	line.color = Color("#806044")
	parent.add_child(line)


func _ui_button_style(hover: bool) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#292521") if not hover else Color("#4a3827")
	style.border_color = Color("#72573d") if not hover else GOLD
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	style.content_margin_left = 14
	style.content_margin_right = 14
	return style


func _make_ui_button(text_value: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text_value
	button.custom_minimum_size = Vector2(0, 52)
	button.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", TEXT)
	button.add_theme_stylebox_override("normal", _ui_button_style(false))
	button.add_theme_stylebox_override("hover", _ui_button_style(true))
	button.pressed.connect(callback)
	return button


func _start_title_and_work_sequence() -> void:
	title_card.visible = true
	var tween := create_tween()
	tween.tween_interval(2.8)
	tween.tween_property(title_card, "modulate:a", 0.0, 1.15)
	await tween.finished
	title_card.visible = false
	player_can_move = false
	game_state = "narration"
	story_intro_active = true
	story_intro_index = 0
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_show_story_narration()
	_set_prompt("NHẤN E HOẶC CHUỘT TRÁI ĐỂ TIẾP TỤC")


func _mark_opening_section_complete() -> void:
	# Persistent progression flags: never cleared by replaying the opening or returning to menu.
	var completed_file := FileAccess.open(OPENING_COMPLETE_FLAG_PATH, FileAccess.WRITE)
	if completed_file != null:
		completed_file.store_string("completed")
		completed_file.close()
	var chapter_file := FileAccess.open(CHAPTER_1_UNLOCK_FLAG_PATH, FileAccess.WRITE)
	if chapter_file != null:
		chapter_file.store_string("unlocked")
		chapter_file.close()


func _show_story_narration() -> void:
	if story_intro_index < 0 or story_intro_index >= STORY_INTRO_LINES.size():
		story_intro_active = false
		narration_typing = false
		_mark_opening_section_complete()
		game_state = "work"
		if keyboard_player != null:
			keyboard_player.stop()
		_hide_subtitle()
		_set_prompt("HIẾU ĐANG LÀM VIỆC  ·  E ĐỂ ĐÓNG LAPTOP VÀ ĐI NGỦ")
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return
	var line: String = STORY_INTRO_LINES[story_intro_index]
	_show_subtitle("DẪN CHUYỆN", line)
	if keyboard_player != null and keyboard_player.stream != null:
		keyboard_player.volume_db = -1.0
		if not keyboard_player.playing:
			keyboard_player.play()
	dialogue_label.visible_characters = 0
	narration_typing = true
	_set_prompt("CHỮ ĐANG HIỆN DẦN  ·  NHẤN E HOẶC CHUỘT TRÁI ĐỂ HIỆN HẾT")
	if subtitle_tween != null and subtitle_tween.is_running():
		subtitle_tween.kill()
	subtitle_tween = create_tween()
	var type_duration := clampf(float(line.length()) * 0.045, 2.4, 5.2)
	subtitle_tween.tween_property(dialogue_label, "visible_characters", line.length(), type_duration)
	subtitle_tween.finished.connect(func():
		narration_typing = false
		if story_intro_active and game_state == "narration":
			_set_prompt("NHẤN E HOẶC CHUỘT TRÁI ĐỂ TIẾP TỤC")
	)
	if game_state in ["narration", "work"] and keyboard_player != null and keyboard_player.stream != null and not keyboard_player.playing:
		keyboard_player.play()


func _advance_story_narration() -> void:
	if not story_intro_active:
		return
	story_intro_index += 1
	if story_intro_index >= STORY_INTRO_LINES.size():
		story_intro_active = false
		narration_typing = false
		_mark_opening_section_complete()
		_hide_subtitle()
		game_state = "work"
		_set_prompt("HIẾU ĐANG LÀM VIỆC  ·  E ĐỂ ĐÓNG LAPTOP VÀ ĐI NGỦ")
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		return
	_show_story_narration()


func _attach_laptop_work_screen() -> void:
	if laptop_open == null:
		return
	laptop_screen_viewport = SubViewport.new()
	laptop_screen_viewport.name = "LaptopWorkScreenViewport"
	laptop_screen_viewport.size = Vector2i(512, 288)
	laptop_screen_viewport.transparent_bg = false
	laptop_screen_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	laptop_screen_viewport.disable_3d = true
	var screen_ui := Control.new()
	screen_ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	laptop_screen_viewport.add_child(screen_ui)
	var bg := ColorRect.new()
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.color = Color("#0a111a")
	screen_ui.add_child(bg)
	var header := ColorRect.new()
	header.size = Vector2(512, 30)
	header.color = Color("#1b2937")
	screen_ui.add_child(header)
	var header_label := Label.new()
	header_label.text = "NIGHT PLAYER   /   VIDEO ĐANG PHÁT"
	header_label.position = Vector2(15, 5)
	header_label.size = Vector2(480, 20)
	header_label.add_theme_font_size_override("font_size", 12)
	header_label.add_theme_color_override("font_color", Color("#d7e0e8"))
	screen_ui.add_child(header_label)
	var film_frame := ColorRect.new()
	film_frame.position = Vector2(16, 42)
	film_frame.size = Vector2(480, 194)
	film_frame.color = Color("#101b27")
	screen_ui.add_child(film_frame)
	# Small original animated night-city image on the laptop, not a copyrighted film clip.
	var skyline_colors := [Color("#101a25"), Color("#152333"), Color("#0d1722"), Color("#192634")]
	for index in range(6):
		var building := ColorRect.new()
		var building_width := 42.0 + float((index * 7) % 4) * 12.0
		var building_height := 45.0 + float((index * 13) % 5) * 18.0
		building.position = Vector2(12.0 + float(index) * 76.0, 192.0 - building_height)
		building.size = Vector2(building_width, building_height)
		building.color = skyline_colors[index % skyline_colors.size()]
		film_frame.add_child(building)
	var moon := Panel.new()
	moon.position = Vector2(360, 26)
	moon.size = Vector2(28, 28)
	var moon_style := StyleBoxFlat.new()
	moon_style.bg_color = Color("#b9c5cc")
	moon_style.set_corner_radius_all(14)
	moon.add_theme_stylebox_override("panel", moon_style)
	film_frame.add_child(moon)
	var glow := ColorRect.new()
	glow.position = Vector2(285, 50)
	glow.size = Vector2(94, 126)
	glow.color = Color(0.38, 0.57, 0.72, 0.10)
	film_frame.add_child(glow)
	var figure := ColorRect.new()
	figure.position = Vector2(145, 128)
	figure.size = Vector2(10, 38)
	figure.color = Color("#05090e")
	film_frame.add_child(figure)
	var figure_head := ColorRect.new()
	figure_head.position = Vector2(147, 117)
	figure_head.size = Vector2(7, 9)
	figure_head.color = Color("#05090e")
	film_frame.add_child(figure_head)
	var film_caption := Label.new()
	film_caption.text = "MỘT ĐÊM KHÔNG NGỦ"
	film_caption.position = Vector2(18, 12)
	film_caption.size = Vector2(240, 18)
	film_caption.add_theme_font_size_override("font_size", 10)
	film_caption.add_theme_color_override("font_color", Color("#c4d1dc"))
	film_frame.add_child(film_caption)
	var controls_bg := ColorRect.new()
	controls_bg.position = Vector2(16, 245)
	controls_bg.size = Vector2(480, 25)
	controls_bg.color = Color("#15212d")
	screen_ui.add_child(controls_bg)
	var progress_bg := ColorRect.new()
	progress_bg.position = Vector2(26, 254)
	progress_bg.size = Vector2(380, 3)
	progress_bg.color = Color("#3a4b59")
	controls_bg.add_child(progress_bg)
	var progress_fill := ColorRect.new()
	progress_fill.size = Vector2(122, 3)
	progress_fill.color = Color("#b88e59")
	progress_bg.add_child(progress_fill)
	var time_label := Label.new()
	time_label.text = "00:58 AM     PLAYING"
	time_label.position = Vector2(18, 4)
	time_label.size = Vector2(150, 17)
	time_label.add_theme_font_size_override("font_size", 9)
	time_label.add_theme_color_override("font_color", Color("#aebdc9"))
	controls_bg.add_child(time_label)
	# The moving figure and timeline create subtle activity while the narration is read.
	var film_tween := figure.create_tween()
	film_tween.set_loops(10000)
	film_tween.tween_property(figure, "position:x", 286.0, 8.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	film_tween.tween_property(figure, "position:x", 145.0, 8.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var head_tween := figure_head.create_tween()
	head_tween.set_loops(10000)
	head_tween.tween_property(figure_head, "position:x", 288.0, 8.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	head_tween.tween_property(figure_head, "position:x", 147.0, 8.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var progress_tween := progress_fill.create_tween()
	progress_tween.set_loops(10000)
	progress_tween.tween_property(progress_fill, "size:x", 350.0, 28.0).set_trans(Tween.TRANS_LINEAR)
	progress_tween.tween_property(progress_fill, "size:x", 122.0, 0.01)
	room_root.add_child(laptop_screen_viewport)
	var screen := MeshInstance3D.new()
	screen.name = "LaptopActiveDisplay"
	var quad := QuadMesh.new()
	quad.size = Vector2(0.292, 0.145)
	screen.mesh = quad
	var material := StandardMaterial3D.new()
	material.albedo_texture = laptop_screen_viewport.get_texture()
	material.emission_enabled = true
	material.emission = Color.WHITE
	material.emission_energy_multiplier = 0.92
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	screen.material_override = material
	# laptop_01.glb screen face is inclined toward +Z and sits at local z ~= -0.12.
	# The old +0.088 placement put the video plane on the keyboard/base instead.
	screen.position = Vector3(0.0, 0.096, -0.116)
	screen.rotation.x = deg_to_rad(-20.0)
	laptop_open.add_child(screen)


func _make_phone_prop(position_value: Vector3, held: bool) -> Node3D:
	var root := Node3D.new()
	root.name = "PhoneHeld" if held else "PhoneOnNightstand"
	root.position = position_value
	# A real-scale 75 x 150 mm low-poly phone, with distinct bezel, glass and controls.
	var body := MeshInstance3D.new()
	var body_mesh := BoxMesh.new()
	body_mesh.size = Vector3(0.078, 0.150, 0.010) if held else Vector3(0.078, 0.010, 0.150)
	body.mesh = body_mesh
	body.material_override = _mat(Color("#171b22"), 0.24, 0.32)
	root.add_child(body)
	var screen := MeshInstance3D.new()
	var screen_mesh := BoxMesh.new()
	screen_mesh.size = Vector3(0.068, 0.138, 0.0014) if held else Vector3(0.068, 0.0014, 0.138)
	screen.mesh = screen_mesh
	screen.position = Vector3(0.0, 0.0, 0.0060) if held else Vector3(0.0, 0.0058, 0.0)
	var screen_material := StandardMaterial3D.new()
	var screen_path := "res://assets/props/opening/phone_active_call_screen.png" if held else "res://assets/props/opening/phone_incoming_screen.png"
	screen_material.albedo_texture = load(screen_path) as Texture2D
	screen_material.roughness = 0.22
	screen_material.metallic = 0.05
	screen_material.emission_enabled = true
	screen_material.emission = Color("#16243a")
	screen_material.emission_energy_multiplier = 0.28
	screen.material_override = screen_material
	root.add_child(screen)
	# Earpiece and front camera are placed on the upper bezel in both orientations.
	var speaker := MeshInstance3D.new()
	var speaker_mesh := BoxMesh.new()
	speaker_mesh.size = Vector3(0.022, 0.002, 0.0015) if held else Vector3(0.022, 0.0015, 0.002)
	speaker.mesh = speaker_mesh
	speaker.position = Vector3(0.0, 0.066, 0.0068) if held else Vector3(0.0, 0.0068, -0.066)
	speaker.material_override = _mat(Color("#69717c"), 0.34)
	root.add_child(speaker)
	var camera_dot := MeshInstance3D.new()
	var dot_mesh := SphereMesh.new()
	dot_mesh.radius = 0.0025
	dot_mesh.height = 0.005
	camera_dot.mesh = dot_mesh
	camera_dot.position = Vector3(0.024, 0.066, 0.0068) if held else Vector3(0.024, 0.0068, -0.066)
	camera_dot.material_override = _mat(Color("#0b0e13"), 0.18, 0.4)
	root.add_child(camera_dot)
	# Thin side keys make the silhouette readable when held close to the camera.
	for side in [-1.0, 1.0]:
		var side_key := MeshInstance3D.new()
		var key_mesh := BoxMesh.new()
		key_mesh.size = Vector3(0.002, 0.025, 0.004) if held else Vector3(0.002, 0.004, 0.025)
		side_key.mesh = key_mesh
		side_key.position = Vector3(side * 0.040, 0.028, 0.001) if held else Vector3(side * 0.040, 0.001, 0.028)
		side_key.material_override = _mat(Color("#424952"), 0.30, 0.45)
		root.add_child(side_key)
	return root


func _make_closed_laptop(position_value: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = "LaptopClosed"
	root.position = position_value
	var base := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = Vector3(0.319, 0.018, 0.251)
	base.mesh = mesh
	base.material_override = _mat(Color("#4b5159"), 0.44, 0.45)
	root.add_child(base)
	var edge := MeshInstance3D.new()
	var edge_mesh := BoxMesh.new()
	edge_mesh.size = Vector3(0.29, 0.002, 0.228)
	edge.mesh = edge_mesh
	edge.position.y = 0.010
	edge.material_override = _mat(Color("#9b9da1"), 0.35, 0.42)
	root.add_child(edge)
	prop_root.add_child(root)
	return root


func _make_world_notebook(position_value: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = "HandbookOnDesk"
	root.position = position_value
	root.rotation_degrees.y = -12.0
	var cover := MeshInstance3D.new()
	var cover_mesh := BoxMesh.new()
	cover_mesh.size = Vector3(0.16, 0.025, 0.21)
	cover.mesh = cover_mesh
	cover.material_override = _mat(Color("#49352a"), 0.92)
	root.add_child(cover)
	var pages := MeshInstance3D.new()
	var pages_mesh := BoxMesh.new()
	pages_mesh.size = Vector3(0.15, 0.018, 0.20)
	pages.mesh = pages_mesh
	pages.position.y = 0.013
	pages.material_override = _mat(Color("#e5dcc8"), 0.98)
	root.add_child(pages)
	var spine := MeshInstance3D.new()
	var spine_mesh := BoxMesh.new()
	spine_mesh.size = Vector3(0.018, 0.028, 0.21)
	spine.mesh = spine_mesh
	spine.position.x = -0.071
	spine.material_override = _mat(Color("#241b17"), 0.92)
	root.add_child(spine)
	var title := Label3D.new()
	title.text = "SO TAY HUONG DAN"
	title.font_size = 22
	title.pixel_size = 0.00055
	title.position = Vector3(0.0, 0.027, 0.0)
	title.rotation_degrees.x = -90.0
	title.modulate = Color("#e8d6b5")
	root.add_child(title)
	return root


func _make_id_card(position_value: Vector3) -> Node3D:
	var root := Node3D.new()
	root.name = "HieuIDCard"
	root.position = position_value
	var backing := MeshInstance3D.new()
	var body := BoxMesh.new()
	body.size = Vector3(0.09, 0.003, 0.056)
	backing.mesh = body
	backing.material_override = _mat(Color("#e9e1cf"), 0.8)
	root.add_child(backing)
	var face := MeshInstance3D.new()
	var quad := QuadMesh.new()
	quad.size = Vector2(0.087, 0.053)
	face.mesh = quad
	face.position.y = 0.002
	face.rotation.x = -PI * 0.5
	var face_mat := StandardMaterial3D.new()
	face_mat.albedo_texture = load("res://assets/props/opening/id_card_front.png") as Texture2D
	face_mat.roughness = 0.82
	face.material_override = face_mat
	root.add_child(face)
	return root


func _mat(color: Color, roughness_value: float = 0.8, metallic_value: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness_value
	material.metallic = metallic_value
	return material


func _add_visual_box(node_name: String, position_value: Vector3, size_value: Vector3, material: Material) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = node_name
	var mesh := BoxMesh.new()
	mesh.size = size_value
	mesh_instance.mesh = mesh
	mesh_instance.position = position_value
	mesh_instance.material_override = material
	room_root.add_child(mesh_instance)
	return mesh_instance


func _add_static_box(node_name: String, position_value: Vector3, size_value: Vector3, material: Material, with_collision: bool = true, with_visual: bool = true) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.name = node_name
	body.position = position_value
	room_root.add_child(body)
	if with_visual:
		var mesh_instance := MeshInstance3D.new()
		var mesh := BoxMesh.new()
		mesh.size = size_value
		mesh_instance.mesh = mesh
		mesh_instance.material_override = material
		body.add_child(mesh_instance)
	if with_collision:
		var collision := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size_value
		collision.shape = shape
		body.add_child(collision)
	return body


func _find_skeleton_in(node: Node) -> Skeleton3D:
	if node is Skeleton3D:
		return node as Skeleton3D
	for child in node.get_children():
		var found := _find_skeleton_in(child)
		if found != null:
			return found
	return null


func _instance_model(path: String, parent: Node3D, position_value: Vector3, scale_value: Vector3 = Vector3.ONE, rotation_y: float = 0.0) -> Node3D:
	if not ResourceLoader.exists(path):
		push_error("Required model is missing: " + path)
		return Node3D.new()
	var packed := load(path) as PackedScene
	if packed == null:
		push_error("Model could not be imported as a PackedScene: " + path)
		return Node3D.new()
	var instance := packed.instantiate() as Node3D
	if instance == null:
		push_error("Model root is not Node3D: " + path)
		return Node3D.new()
	instance.position = position_value
	instance.scale = scale_value
	instance.rotation.y = rotation_y
	parent.add_child(instance)
	return instance


func _apply_material_override_recursive(node: Node, material: Material) -> void:
	if node is MeshInstance3D:
		(node as MeshInstance3D).material_override = material
	for child in node.get_children():
		_apply_material_override_recursive(child, material)


func _add_omni_light(node_name: String, position_value: Vector3, color_value: Color, energy_value: float, range_value: float) -> OmniLight3D:
	var light := OmniLight3D.new()
	light.name = node_name
	light.position = position_value
	light.light_color = color_value
	light.light_energy = energy_value
	light.omni_range = range_value
	light.shadow_enabled = false
	room_root.add_child(light)
	return light


func _add_interaction(action_id: String, position_value: Vector3, radius: float) -> Area3D:
	var area := Area3D.new()
	area.name = "Interaction_" + action_id
	area.collision_layer = 2
	area.collision_mask = 0
	area.monitoring = false
	area.monitorable = true
	area.position = position_value
	area.set_meta("action_id", action_id)
	var shape := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = radius
	shape.shape = sphere
	area.add_child(shape)
	interact_root.add_child(area)
	interactables[action_id] = area
	return area


func _input(event: InputEvent) -> void:
	# Catch TAB before GUI controls consume keyboard input, so the inventory
	# can always be closed with the same key that opened it.
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_TAB:
		if inventory_open:
			_close_inventory()
		elif game_state == "free" and not is_paused and not phone_open and not notebook_open:
			_open_inventory()
		get_viewport().set_input_as_handled()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F11:
		var going_fullscreen := DisplayServer.window_get_mode() not in [DisplayServer.WINDOW_MODE_FULLSCREEN, DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN]
		_set_game_fullscreen(going_fullscreen)
		get_viewport().set_input_as_handled()
		return
	if phone_open:
		if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F:
			_close_phone()
			get_viewport().set_input_as_handled()
		return
	if wallet_open:
		if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F:
			_close_wallet()
			get_viewport().set_input_as_handled()
		return
	if game_state == "return_decision" and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		return_scene_click_received = true
		get_viewport().set_input_as_handled()
		return
	if game_state == "return_decision" and event.is_action_pressed("interact"):
		return_scene_click_received = true
		get_viewport().set_input_as_handled()
		return
	if event.is_action_pressed("pause"):
		if inspection_panel.visible:
			inspection_panel.visible = false
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if inventory_open else Input.MOUSE_MODE_CAPTURED
		elif inventory_open:
			_close_inventory()
		elif is_paused:
			_resume_game()
		else:
			_pause_game()
		get_viewport().set_input_as_handled()
		return
	if is_paused or inspection_panel.visible:
		return
	if notebook_open:
		if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F:
			_close_notebook()
			get_viewport().set_input_as_handled()
		elif event is InputEventMouseButton and event.pressed:
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_change_notebook_page(-1)
				get_viewport().set_input_as_handled()
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_change_notebook_page(1)
				get_viewport().set_input_as_handled()
		return
	if game_state == "narration":
		if event.is_action_pressed("interact") or (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT):
			if narration_typing:
				if subtitle_tween != null and subtitle_tween.is_running():
					subtitle_tween.kill()
				dialogue_label.visible_characters = -1
				narration_typing = false
				_set_prompt("NHẤN E HOẶC CHUỘT TRÁI ĐỂ TIẾP TỤC")
			else:
				_advance_story_narration()
			get_viewport().set_input_as_handled()
		return
	if inventory_open:
		if event is InputEventMouseButton and event.pressed:
			var mouse_event := event as InputEventMouseButton
			if mouse_event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_cycle_inventory(-1)
			elif mouse_event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_cycle_inventory(1)
		return
	if event.is_action_pressed("interact"):
		_handle_interaction()
		get_viewport().set_input_as_handled()
	elif event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F and game_state == "free":
		if current_held_item == "phone":
			_open_phone()
		elif current_held_item == "wallet":
			_open_wallet()
		elif current_held_item == "notebook":
			_open_notebook()
		else:
			_toggle_lighter_and_smoke()
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		var motion := event as InputEventMouseMotion
		if game_state != "cinematic" and game_state != "phone_call":
			player.rotate_y(-motion.relative.x * mouse_sensitivity)
			camera.rotate_x(-motion.relative.y * mouse_sensitivity)
			camera.rotation.x = clampf(camera.rotation.x, deg_to_rad(-75.0), deg_to_rad(75.0))


func _toggle_lighter_and_smoke() -> void:
	if current_held_item == "lighter":
		lighter_is_lit = not lighter_is_lit
		_update_held_lighter_flame()
		_set_prompt("BẬT LỬA ĐÃ CHÂM" if lighter_is_lit else "ĐÃ TẮT BẬT LỬA")
		return
	if current_held_item == "cigarettes":
		if not lighter_is_lit:
			_set_prompt("CẦN CẦM BẬT LỬA VÀ CHÂM TRƯỚC")
			return
		if survival != null and survival.call("use_cigarette", true):
			_update_survival_hud()
			_update_mental_effects()
			_set_prompt("HIẾU RÍT MỘT HƠI THUỐC. NHẤN F ĐỂ TIẾP TỤC")
		else:
			_set_prompt("KHÔNG CÒN THUỐC LÁ")
		return
	_set_prompt("MỞ TÚI TAB, CHỌN BẬT LỬA HOẶC THUỐC LÁ")


func _update_held_lighter_flame() -> void:
	if held_visual == null or not is_instance_valid(held_visual):
		return
	var old_flame := held_visual.get_node_or_null("LighterFlame")
	if old_flame != null:
		old_flame.queue_free()
	if not lighter_is_lit or current_held_item != "lighter":
		return
	var flame_root := Node3D.new()
	flame_root.name = "LighterFlame"
	flame_root.position = Vector3(0.0, 0.055, -0.01)
	var flame := MeshInstance3D.new()
	var flame_mesh := CylinderMesh.new()
	flame_mesh.top_radius = 0.0008
	flame_mesh.bottom_radius = 0.0065
	flame_mesh.height = 0.038
	flame_mesh.radial_segments = 7
	flame.mesh = flame_mesh
	flame.scale = Vector3(0.82, 1.22, 0.82)
	var flame_mat := StandardMaterial3D.new()
	flame_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	flame_mat.albedo_color = Color(1.0, 0.38, 0.055, 1.0)
	flame_mat.emission_enabled = true
	flame_mat.emission = Color(1.0, 0.22, 0.025)
	flame_mat.emission_energy_multiplier = 3.2
	flame.material_override = flame_mat
	flame_root.add_child(flame)
	var core := MeshInstance3D.new()
	var core_mesh := CylinderMesh.new()
	core_mesh.top_radius = 0.0005
	core_mesh.bottom_radius = 0.0032
	core_mesh.height = 0.020
	core_mesh.radial_segments = 6
	core.mesh = core_mesh
	core.position = Vector3(0.0, -0.010, 0.0)
	core.scale = Vector3(0.78, 1.1, 0.78)
	var core_mat := StandardMaterial3D.new()
	core_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	core_mat.albedo_color = Color(1.0, 0.86, 0.46, 1.0)
	core_mat.emission_enabled = true
	core_mat.emission = Color(1.0, 0.72, 0.24)
	core_mat.emission_energy_multiplier = 4.0
	core.material_override = core_mat
	flame_root.add_child(core)
	var glow := OmniLight3D.new()
	glow.name = "LighterGlow"
	glow.light_color = Color(1.0, 0.48, 0.18)
	glow.light_energy = 1.15
	glow.omni_range = 2.1
	glow.shadow_enabled = true
	flame_root.add_child(glow)
	held_visual.add_child(flame_root)
	var flicker := create_tween().set_loops(10000)
	flicker.tween_property(flame, "scale:y", 1.48, 0.12).set_trans(Tween.TRANS_SINE)
	flicker.tween_property(flame, "scale:y", 1.12, 0.16).set_trans(Tween.TRANS_SINE)
	flicker.parallel().tween_property(glow, "light_energy", 1.32, 0.12)
	flicker.tween_property(glow, "light_energy", 0.96, 0.16)


func _physics_process(delta: float) -> void:
	if player == null:
		return
	if game_state == "free" and not is_paused and not inventory_open and not phone_open and not cinematic_active:
		var input_vector := Vector2.ZERO
		input_vector.y = float(Input.is_action_pressed("move_back")) - float(Input.is_action_pressed("move_forward"))
		input_vector.x = float(Input.is_action_pressed("move_right")) - float(Input.is_action_pressed("move_left"))
		if input_vector.length_squared() > 1.0:
			input_vector = input_vector.normalized()
		var moving := input_vector.length_squared() > 0.001
		var was_sprinting := is_sprinting
		var wants_sprint := moving and Input.is_action_pressed("sprint") and not sprint_locked and stamina > 0.0
		if wants_sprint:
			stamina = maxf(0.0, stamina - stamina_drain * delta)
			stamina_recovery_wait = stamina_recovery_delay
			if stamina <= 0.0:
				sprint_locked = true
				wants_sprint = false
				breathe_fast_timer = maxf(breathe_fast_timer, 3.0)
				if survival != null:
					survival.call("apply_stress", 0.0, 5.0)
		else:
			stamina_recovery_wait = maxf(0.0, stamina_recovery_wait - delta)
			if stamina_recovery_wait <= 0.0:
				stamina = minf(max_stamina, stamina + stamina_recovery * delta)
			if sprint_locked and stamina >= 20.0:
				sprint_locked = false
		is_sprinting = wants_sprint
		if was_sprinting and not is_sprinting:
			breathe_fast_timer = maxf(breathe_fast_timer, 3.2)
		var direction := (player.global_transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
		var target_speed := sprint_speed if is_sprinting else move_speed
		player.velocity.x = direction.x * target_speed
		player.velocity.z = direction.z * target_speed
		player.velocity.y -= 18.0 * delta
		player.move_and_slide()
		_update_footsteps(delta, moving)
		_update_breathing_state(delta)
	else:
		# Scripted opening beats keep the player/camera fixed; do not let gravity drift the seated or sleeping viewpoint.
		is_sprinting = false
		if player != null:
			player.velocity = Vector3.ZERO
		_update_breathing_state(delta)
		_update_survival_hud()
	if game_state in ["work", "phone_wait", "free"] and not is_paused and not inventory_open and not phone_open and not inspection_panel.visible and not story_intro_active:
		_update_interaction_target()
	elif game_state == "callback_wait" and not is_paused:
		target_marker.visible = false
	else:
		if target_marker != null:
			target_marker.visible = false
		if target_prompt != null:
			target_prompt.text = ""

func _process(delta: float) -> void:
	if target_marker != null:
		target_marker.visible = false
	if game_state == "narration" and keyboard_player != null and keyboard_player.stream != null and not keyboard_player.playing:
		keyboard_player.play()
	_update_breathing_state(delta)
	if cat_window_player != null and cat_window_player.stream != null and game_state in ["free", "work", "phone_wait"] and not is_paused:
		cat_meow_timer -= delta
		if cat_meow_timer <= 0.0:
			if player != null and player.global_position.distance_to(Vector3(-1.25, 0.55, -2.8)) <= 5.0:
				cat_window_player.play()
			cat_meow_timer = randf_range(24.0, 46.0)
	_update_hallucination_audio(delta)
	if phone_music_player != null and phone_music_player.playing and not phone_music_player.stream_paused:
		phone_track_listen_seconds += delta
		_update_phone_music_progress()
	if phone_call_timer > 0.0:
		phone_call_timer = maxf(0.0, phone_call_timer - delta)
		if phone_call_timer <= 0.0 and phone_call_player != null:
			phone_call_player.stop()
			if is_instance_valid(phone_call_status_label):
				phone_call_status_label.text = "Không có người nghe máy."
	_update_survival_hud()



func _update_interaction_target() -> void:
	# Do not show interaction prompts over the opening title card.
	# The laptop can be targeted internally, but its E prompt must wait until the story intro has finished.
	if title_card != null and title_card.visible:
		target_marker.visible = false
		target_prompt.text = ""
		return
	var origin := camera.global_position
	var direction := -camera.global_transform.basis.z
	var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * 2.8)
	query.collision_mask = 2
	query.collide_with_areas = true
	query.collide_with_bodies = false
	var result := get_world_3d().direct_space_state.intersect_ray(query)
	var new_area: Area3D = null
	if not result.is_empty():
		var collider := result.get("collider") as Area3D
		if collider != null and is_instance_valid(collider) and collider.has_meta("action_id"):
			new_area = collider

	# Laptop close assist: the laptop is a broad object on the desk, but its imported
	# mesh collider can be missed by the center ray. Show the E prompt when Hiếu is
	# near the desk and looking generally toward the open laptop.
	if game_state == "work" and laptop_open != null and is_instance_valid(laptop_open) and laptop_open.visible:
		var laptop_area := interactables.get("laptop") as Area3D
		if laptop_area != null and is_instance_valid(laptop_area) and laptop_area.monitorable:
			var to_laptop := laptop_area.global_position - origin
			var laptop_distance := to_laptop.length()
			if laptop_distance <= 3.25 and laptop_distance > 0.01:
				var laptop_aim := direction.normalized().dot(to_laptop / laptop_distance)
				if laptop_aim >= 0.48:
					new_area = laptop_area

	# Desk pickup assist: wallet, ID card, keys and notebook are small tabletop props.
	# Show E when the player is close and looking toward the item, even if the crosshair
	# ray passes just beside its small mesh. The assist only targets uncollected items.
	if game_state == "free":
		for pickup_id in ["wallet", "id_card", "keys", "notebook"]:
			if inventory_items.has(pickup_id):
				continue
			var pickup_area := interactables.get(pickup_id) as Area3D
			if pickup_area == null or not is_instance_valid(pickup_area) or not pickup_area.monitorable:
				continue
			var to_pickup := pickup_area.global_position - origin
			var pickup_distance := to_pickup.length()
			if pickup_distance <= 2.65 and pickup_distance > 0.01:
				var pickup_alignment := direction.normalized().dot(to_pickup / pickup_distance)
				if pickup_alignment >= 0.58:
					new_area = pickup_area
					break

	# Key pickup assist: allow E when looking generally toward the desk keys,
	# even if the crosshair ray passes just beside the small keyring mesh.
	# This assist is intentionally limited to keys so other interactions stay precise.
	if game_state == "free" and not inventory_items.has("keys"):
		var key_area := interactables.get("keys") as Area3D
		if key_area != null and is_instance_valid(key_area) and key_area.monitorable:
			var to_keys := key_area.global_position - origin
			var key_distance := to_keys.length()
			if key_distance <= 2.35 and key_distance > 0.01:
				var aim_alignment := direction.normalized().dot(to_keys / key_distance)
				if aim_alignment >= 0.70:
					new_area = key_area

	if new_area != target_area:
		target_area = new_area
		target_id = str(new_area.get_meta("action_id")) if new_area != null else ""
		if new_area != null:
			target_marker.global_position = new_area.global_position + Vector3(0.0, 0.17, 0.0)
	target_marker.visible = false # Keep the crosshair and E prompt; no floating yellow world marker.
	if target_id == "laptop" and game_state == "work":
		_set_prompt("E  ·  ĐÓNG LAPTOP")
	elif target_id == "phone" and game_state == "phone_wait":
		_set_prompt("E  ·  NHẤC ĐIỆN THOẠI")
	elif game_state == "free" and target_id in ["wallet", "id_card", "keys"]:
		_set_prompt("E  ·  NHẶT " + _item_name(target_id))
	elif game_state in ["work", "free"] and target_id == "clock":
		_set_prompt("E  ·  XEM ĐỒNG HỒ")
	elif game_state == "free" and target_id == "window":
		_set_prompt("E  ·  THỬ MỞ CỬA SỔ" if not window_jam_attempted else "CỬA SỔ ĐÃ BỊ KẸT")
	elif game_state == "free" and target_id == "smoking":
		if window_checked:
			_set_prompt("")
		else:
			_set_prompt("E  ·  KIỂM TRA BAO THUỐC VÀ BẬT LỬA")
	elif game_state == "free" and target_id == "notebook":
		_set_prompt("E  ·  NHẶT SỔ TAY HƯỚNG DẪN")
	elif game_state == "free" and target_id == "door":
		# The apartment entrance is not jammed. It can only be opened with the key.
		if door_unlocked:
			_set_prompt("E  ·  ĐI RA NGOÀI")
		elif not inventory_items.has("keys"):
			_set_prompt("CẦN TÌM CHÌA KHÓA")
		elif current_held_item == "keys":
			_set_prompt("E  ·  DÙNG CHÌA KHÓA MỞ CỬA")
		else:
			_set_prompt("TAB  ·  CHỌN CHÌA KHÓA")
	else:
		_set_prompt("")


func _set_prompt(value: String) -> void:
	if target_prompt != null:
		target_prompt.text = value


func _handle_interaction() -> void:
	if game_state == "callback_wait":
		call_deferred("_run_callback")
		return
	if target_area == null or not is_instance_valid(target_area):
		return
	var action_id := str(target_area.get_meta("action_id", ""))
	match action_id:
		"laptop":
			if game_state == "work":
				call_deferred("_close_laptop_and_sleep")
		"clock":
			if game_state in ["work", "free"]:
				call_deferred("_inspect_wall_clock")
		"phone":
			if game_state == "phone_wait" and not phone_picked:
				_pickup_phone_and_call()
		"wallet", "id_card", "keys", "notebook":
			if game_state == "free":
				_collect_world_item(action_id)
		"bath_switch":
			if game_state == "free":
				_show_bath_switch_feedback()
				_set_prompt("")
		"window":
			if game_state == "free" and not window_jam_attempted:
				call_deferred("_play_window_jam_feedback")
		"smoking":
			if game_state == "free" and not window_checked:
				call_deferred("_try_smoke_at_window")
		"door":
			if game_state == "free" and (door_unlocked or current_held_item == "keys"):
				call_deferred("_try_exit_door")


func _inspect_wall_clock() -> void:
	if game_state not in ["work", "free"]:
		return
	var previous_state := game_state
	game_state = "inspection"
	var previous_yaw := player.rotation.y
	var previous_fov := camera.fov
	var target_position := Vector3(2.48, 2.10, 0.10)
	var direction := (target_position - camera.global_position).normalized()
	var target_yaw := atan2(-direction.x, -direction.z)
	var focus_tween := create_tween()
	focus_tween.tween_method(func(value: float): player.rotation.y = lerp_angle(previous_yaw, target_yaw, value), 0.0, 1.0, 0.55).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	focus_tween.parallel().tween_property(camera, "fov", 60.0, 0.55)
	await focus_tween.finished
	_set_prompt("01:00 AM")
	await get_tree().create_timer(1.25).timeout
	var return_tween := create_tween()
	return_tween.tween_method(func(value: float): player.rotation.y = lerp_angle(target_yaw, previous_yaw, value), 0.0, 1.0, 0.55).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	return_tween.parallel().tween_property(camera, "fov", previous_fov, 0.55)
	await return_tween.finished
	game_state = previous_state
	_set_prompt("HIẾU ĐANG LÀM VIỆC  ·  E ĐỂ ĐÓNG LAPTOP VÀ ĐI NGỦ" if previous_state == "work" else "WASD  ·  DI CHUYỂN     E  ·  TƯƠNG TÁC")


func _close_laptop_and_sleep() -> void:
	game_state = "transition_sleep"
	player_can_move = false
	_set_prompt("")
	story_intro_active = false
	if keyboard_player != null:
		keyboard_player.stop()
	if laptop_open != null:
		laptop_open.visible = false
	if laptop_closed != null:
		laptop_closed.visible = true
	await _fade_to(1.0, 0.9)
	# Fade/defocus indicates Hiếu leaving the desk and lying down; no fabricated character rig is required.
	player.position = Vector3(-1.78, 0.0, -1.72)
	player.rotation.y = -PI * 0.5
	var player_collision := _get_or_create_player_collision_shape()
	if player_collision != null:
		player_collision.disabled = true
	camera.position = Vector3(0.0, 0.54, 0.0)
	camera.rotation = Vector3(deg_to_rad(-5.0), 0.0, 0.0)
	game_state = "sleeping"
	var blur_material := blur_rect.material as ShaderMaterial
	blur_rect.visible = true
	blur_material.set_shader_parameter("blur_amount", 2.4)
	await _fade_to(0.0, 1.25)
	# A longer, restless falling-asleep passage: the room remains visible while focus
	# pulses gently with breathing before the dream takes over.
	blur_material.set_shader_parameter("blur_amount", 0.25)
	var sleep_drift := create_tween()
	sleep_drift.tween_property(blur_material, "shader_parameter/blur_amount", 0.85, 3.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	sleep_drift.tween_property(blur_material, "shader_parameter/blur_amount", 0.42, 2.1).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	sleep_drift.tween_property(blur_material, "shader_parameter/blur_amount", 1.65, 3.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await sleep_drift.finished
	await get_tree().create_timer(1.15).timeout
	await _fade_to(1.0, 0.75)
	await _play_nightmare_sequence()


func _play_nightmare_sequence() -> void:
	game_state = "nightmare"
	if blur_rect != null:
		blur_rect.visible = false
	if fade_rect != null:
		var darkness_lift := create_tween()
		darkness_lift.tween_property(fade_rect, "color:a", 0.0, 0.85)
	if ring_player != null:
		ring_player.stop()
	var previous_ambience_db := ambience_player.volume_db if ambience_player != null else -12.0
	var previous_nightmare_db := nightmare_player.volume_db if nightmare_player != null else -7.0
	var previous_whisper_db := whisper_player.volume_db if whisper_player != null else -17.0
	var previous_heartbeat_db := heartbeat_player.volume_db if heartbeat_player != null else -13.0
	var previous_dread_db := dread_player.volume_db if dread_player != null else -9.0
	var previous_growl_db := nightmare_growl_player.volume_db if nightmare_growl_player != null else -4.0
	var previous_ear_ring_db := ear_ringing_player.volume_db if ear_ringing_player != null else -15.0
	if ambience_player != null:
		var duck := create_tween()
		duck.tween_property(ambience_player, "volume_db", -24.0, 0.65)
	if nightmare_player != null:
		nightmare_player.volume_db = -6.0
		nightmare_player.play()
	if whisper_player != null:
		whisper_player.volume_db = -8.0
		whisper_player.play()
	# User-provided ghost howl enters gradually after the room has fallen quiet.
	if user_howl_player != null:
		user_howl_player.volume_db = -15.0
		user_howl_player.play()
	dream_overlay.visible = true
	dream_overlay.modulate.a = 0.0
	if dream_face != null:
		dream_face.modulate.a = 0.0
		dream_face.scale = Vector2(0.82, 0.82)
		dream_face.position = Vector2.ZERO
	var reveal := create_tween()
	reveal.tween_property(dream_overlay, "modulate:a", 1.0, 2.4).set_trans(Tween.TRANS_SINE)
	await reveal.finished
	# Leave a short unsettling pause before the face appears; do not make it a plain image pop.
	await get_tree().create_timer(2.8).timeout
	if dream_face != null and dream_face.texture != null:
		# Sharp impact is synchronized with the apparition, followed by a short camera shake.
		if user_scare_player != null:
			user_scare_player.volume_db = -1.0
			user_scare_player.play()
		if dread_player != null:
			dread_player.volume_db = -1.5
			dread_player.play()
		if heartbeat_player != null:
			heartbeat_player.volume_db = -5.0
			heartbeat_player.play()
		if nightmare_growl_player != null:
			nightmare_growl_player.volume_db = -3.5
			nightmare_growl_player.play()
		if ear_ringing_player != null:
			ear_ringing_player.volume_db = -8.0
			ear_ringing_player.play()
		if horror_fx != null:
			horror_fx.call("play_event", &"jumpscare", 0.92, {"force": true, "attack": 0.035, "hold": 0.22, "release": 0.85})
		var face_in := create_tween()
		face_in.set_parallel(true)
		face_in.tween_property(dream_face, "modulate:a", 1.0, 0.11)
		face_in.tween_property(dream_face, "scale", Vector2(1.16, 1.16), 0.52).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		face_in.tween_property(dream_face, "position", Vector2.ZERO, 0.52).set_trans(Tween.TRANS_SINE)
		if dream_flash != null:
			face_in.tween_property(dream_flash, "modulate:a", 0.82, 0.045)
		await face_in.finished
		var original_camera_position := camera.position
		for shake_index in range(9):
			var shake_offset := Vector3(0.035 if shake_index % 2 == 0 else -0.035, 0.022 if shake_index % 3 == 0 else -0.022, 0.0)
			camera.position = original_camera_position + shake_offset
			await get_tree().create_timer(0.035).timeout
		camera.position = original_camera_position
		if dream_flash != null:
			var flash_out := create_tween()
			flash_out.tween_property(dream_flash, "modulate:a", 0.0, 0.18)
			await flash_out.finished
		# Two brief image interruptions make the apparition feel like a violent nightmare, not a static poster.
		for pause_time in [0.52, 0.34]:
			await get_tree().create_timer(pause_time).timeout
			dream_face.modulate.a = 0.12
			await get_tree().create_timer(0.055).timeout
			dream_face.modulate.a = 1.0
		if dream_flash != null:
			dream_flash.color = Color("#b8c9dc")
			var second_flash := create_tween()
			second_flash.tween_property(dream_flash, "modulate:a", 0.42, 0.035)
			second_flash.tween_property(dream_flash, "modulate:a", 0.0, 0.20)
			await second_flash.finished
		await get_tree().create_timer(1.0).timeout
		var face_out := create_tween()
		face_out.tween_property(dream_face, "modulate:a", 0.0, 0.42)
		await face_out.finished
	var fade_out := create_tween()
	fade_out.tween_property(dream_overlay, "modulate:a", 0.0, 0.95)
	await fade_out.finished
	dream_overlay.visible = false
	if blur_rect != null:
		blur_rect.visible = true
	if nightmare_player != null:
		nightmare_player.stop()
		nightmare_player.volume_db = previous_nightmare_db
	if whisper_player != null:
		whisper_player.stop()
		whisper_player.volume_db = previous_whisper_db
	if nightmare_growl_player != null:
		nightmare_growl_player.stop()
		nightmare_growl_player.volume_db = previous_growl_db
	if user_howl_player != null:
		user_howl_player.stop()
	if user_scare_player != null:
		user_scare_player.stop()
	if ear_ringing_player != null:
		ear_ringing_player.stop()
		ear_ringing_player.volume_db = previous_ear_ring_db
	if heartbeat_player != null:
		heartbeat_player.stop()
		heartbeat_player.volume_db = previous_heartbeat_db
	if dread_player != null:
		dread_player.volume_db = previous_dread_db
	if survival != null:
		survival.call("apply_stress", -35.0, 58.0)
	breathe_fast_timer = 12.0
	var blur_material: ShaderMaterial = blur_rect.material as ShaderMaterial
	if blur_material != null:
		blur_material.set_shader_parameter("blur_amount", 2.4)
	var wake := create_tween()
	wake.set_parallel(true)
	wake.tween_property(camera, "position:y", 1.62, 1.8).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	wake.tween_property(camera, "rotation:x", 0.0, 1.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	if blur_material != null:
		wake.tween_method(func(value: float): blur_material.set_shader_parameter("blur_amount", value), 2.4, 0.0, 2.2)
	await wake.finished
	blur_rect.visible = false
	game_state = "phone_wait"
	if ambience_player != null:
		ambience_player.volume_db = previous_ambience_db
	if survival_hud_panel != null:
		survival_hud_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if breath_fast_player != null:
		breath_fast_player.stop()
		breath_fast_player.volume_db = -2.0
		breath_fast_player.play()
	_show_subtitle("HIẾU  ·  THỞ GẤP", "Hoá ra chỉ là một cơn ác mộng...")
	await get_tree().create_timer(3.2).timeout
	_hide_subtitle()
	# Hiếu tỉnh dậy và ngồi trên giường. Giữ capsule tắt trong toàn bộ đoạn thở và cuộc gọi:
	# không cho CharacterBody va vào giường/tủ hoặc bị đẩy khỏi sàn trong cinematic.
	await get_tree().create_timer(0.8).timeout
	if not is_inside_tree():
		return
	player.position = Vector3(-1.78, 0.0, -1.18)
	player.velocity = Vector3.ZERO
	player.rotation.y = -0.52
	var player_collision := _get_or_create_player_collision_shape()
	if player_collision != null:
		player_collision.disabled = true
	camera.position = Vector3(0.0, 1.02, 0.0)
	camera.rotation = Vector3.ZERO
	player_can_move = false
	if game_state == "phone_wait" and not phone_picked:
		call_deferred("_ring_phone_until_answer")

func _ring_phone_until_answer() -> void:
	var scene_tree := get_tree()
	if scene_tree == null or not is_inside_tree() or not ResourceLoader.exists(AUDIO_RING):
		return
	while is_inside_tree() and game_state == "phone_wait" and not phone_picked:
		if ring_player == null or not is_instance_valid(ring_player):
			return
		if not ring_player.playing:
			ring_player.play()
		while is_inside_tree() and ring_player.playing and game_state == "phone_wait" and not phone_picked:
			await scene_tree.process_frame
		if not is_inside_tree() or game_state != "phone_wait" or phone_picked:
			break
		await scene_tree.create_timer(1.35).timeout


func _pickup_phone_and_call() -> void:
	phone_picked = true
	world_phone.visible = false
	phone_world_area.monitorable = false
	phone_world_area.collision_layer = 0
	if target_area == phone_world_area:
		target_area = null
		target_id = ""
	current_held_item = "phone"
	_set_held_visual("phone")
	if ring_player.playing:
		ring_player.stop()
	game_state = "phone_call"
	call_running = true
	_set_prompt("")
	call_deferred("_run_phone_call")


func _run_phone_call() -> void:
	for index in range(DIALOGUE.size()):
		var line_data: Array = DIALOGUE[index]
		_show_subtitle(str(line_data[0]), str(line_data[1]))
		var voice_path := str(VOICE_PATHS[index])
		if ResourceLoader.exists(voice_path):
			dialogue_player.stream = load(voice_path) as AudioStream
			dialogue_player.volume_db = linear_to_db(maxf(float(settings.get_value("audio", "voice", 1.0)), 0.001))
			dialogue_player.play()
			await dialogue_player.finished
		else:
			push_error("Missing voice file: " + voice_path)
			await get_tree().create_timer(2.0).timeout
		await _hide_subtitle()
		if index == 3:
			await get_tree().create_timer(0.65).timeout
			await _play_sfx_and_wait(AUDIO_WATER, -4.0)
			await get_tree().create_timer(0.35).timeout
			await _play_sfx_and_wait(AUDIO_SLIPPERS, -3.0)
		elif index == 6:
			await get_tree().create_timer(0.75).timeout
			await _play_sfx_and_wait(AUDIO_KNOCKS, -2.0)
		await get_tree().create_timer(0.25).timeout
	await _hide_subtitle()
	call_running = false
	if survival != null:
		survival.call("apply_stress", -10.0, 22.0)
		_update_mental_effects()
		_update_survival_hud()
	game_state = "callback_wait"
	_show_subtitle("", "CUỘC GỌI ĐÃ KẾT THÚC")
	_set_prompt("E  ·  GỌI LẠI CHO TRANG")
	await get_tree().create_timer(1.8).timeout
	await _hide_subtitle()
	# Chỉ sau cuộc gọi mới cho Hiếu đứng dậy. Tìm mặt sàn thật ở cuối chân giường,
	# kiểm tra capsule không chồng đồ rồi mới bật va chạm/điều khiển.
	if player != null and is_instance_valid(player):
		await _place_player_safely_at_bed_foot()



func _get_or_create_player_collision_shape() -> CollisionShape3D:
	if is_instance_valid(player_collision_shape) and player_collision_shape.get_parent() == player:
		return player_collision_shape
	if player == null or not is_instance_valid(player):
		return null
	var pending: Array[Node] = [player]
	while not pending.is_empty():
		var current: Node = pending.pop_back()
		for child in current.get_children():
			if child is CollisionShape3D:
				player_collision_shape = child as CollisionShape3D
				player_collision_shape.name = "PlayerCollisionShape"
				return player_collision_shape
			pending.append(child)
	var recovered := CollisionShape3D.new()
	recovered.name = "PlayerCollisionShape"
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.27
	capsule.height = 1.68
	recovered.shape = capsule
	recovered.position = Vector3(0.0, 0.84, 0.0)
	player.add_child(recovered)
	player_collision_shape = recovered
	push_warning("PlayerCollisionShape was missing; a fallback capsule was restored.")
	return player_collision_shape


func _place_player_safely_at_bed_foot() -> void:
	if player == null or not is_instance_valid(player):
		return
	player_can_move = false
	var body_shape := _get_or_create_player_collision_shape()
	if body_shape == null or body_shape.shape == null:
		player_can_move = false
		player.velocity = Vector3.ZERO
		push_error("Không thể đặt Hiếu: không khôi phục được PlayerCollisionShape.")
		return
	body_shape.disabled = true
	body_shape.disabled = true
	player.velocity = Vector3.ZERO
	# Candidate lies just beyond the foot edge of the bed, clear of its collision proxy.
	var candidate := Vector3(-1.78, 0.0, -0.34)
	var space := get_world_3d().direct_space_state
	var ray := PhysicsRayQueryParameters3D.create(
		candidate + Vector3.UP * 2.5,
		candidate + Vector3.DOWN * 0.65,
		1
	)
	ray.exclude = [player.get_rid()]
	var hit := space.intersect_ray(ray)
	if hit.is_empty() or not (hit.get("normal", Vector3.ZERO) as Vector3).is_normalized():
		push_error("Không tìm thấy mặt sàn an toàn ở cuối giường; tiếp tục khóa Hiếu.")
		return
	var floor_normal: Vector3 = hit.get("normal", Vector3.ZERO)
	if floor_normal.dot(Vector3.UP) < 0.85:
		push_error("Bề mặt dưới chân giường không phải mặt sàn; tiếp tục khóa Hiếu.")
		return
	var floor_point: Vector3 = hit.get("position", candidate)
	var safe_position := Vector3(candidate.x, floor_point.y + 0.025, candidate.z)
	var capsule_query := PhysicsShapeQueryParameters3D.new()
	capsule_query.shape = body_shape.shape
	capsule_query.transform = Transform3D(Basis.IDENTITY, safe_position + body_shape.position)
	capsule_query.collision_mask = 1
	capsule_query.exclude = [player.get_rid()]
	capsule_query.margin = 0.015
	var overlaps := space.intersect_shape(capsule_query, 16)
	if not overlaps.is_empty():
		push_error("Vị trí cuối chân giường bị vật thể chắn; tiếp tục khóa Hiếu.")
		return
	player.global_position = safe_position
	player.rotation.y = 0.0
	player.velocity = Vector3.ZERO
	await get_tree().physics_frame
	# Recheck after moving while the capsule is still disabled.
	capsule_query.transform = Transform3D(Basis.IDENTITY, player.global_position + body_shape.position)
	if not space.intersect_shape(capsule_query, 16).is_empty():
		push_error("Hiếu chưa có khoảng trống va chạm an toàn; tiếp tục khóa điều khiển.")
		return
	body_shape.disabled = false
	await get_tree().physics_frame
	player.velocity = Vector3.ZERO
	player_can_move = true


func _run_return_to_anlac_beat() -> void:
	game_state = "return_decision"
	player_can_move = false
	cinematic_active = true
	return_scene_click_received = false
	_set_prompt("NHẤN CHUỘT TRÁI ĐỂ TIẾP TỤC")
	_show_subtitle("DẪN CHUYỆN", "Hiếu cảm thấy có dự cảm không lành khi gọi lại mà Trang vẫn không nghe máy. Ngoài trời mưa ngày một lớn, nhưng anh biết mình phải trở về An Lạc.")
	# This is the post-callback narration shot only. Keep Hiếu at real human scale
	# and lift the centered GLB origin by half its measured height so his feet meet the floor.
	if cinematic_character != null and is_instance_valid(cinematic_character):
		cinematic_character.queue_free()
	var hieu_position := Vector3(0.35, 0.89, -2.03)
	var hieu := _instance_model(MODEL_HIEU, room_root, hieu_position, Vector3.ONE, 0.0)
	if hieu != null:
		var idle := _find_animation_player(hieu)
		if idle != null and idle.has_animation("Idle"):
			idle.play("Idle")
	# Wider over-the-shoulder framing: show Hiếu's full body, with the floor line
	# visible above the subtitle panel. Do not touch the separate smoking animation shot.
	var rear_focus := hieu_position + Vector3(0.0, 0.12, -0.02)
	var rear_camera := hieu_position + Vector3(0.10, 1.48, 2.85)
	var rear_key := _add_omni_light("HieuReturnRearKey", Vector3(0.15, 1.95, 0.15), Color("#b9cce2"), 3.2, 5.2)
	var rear_fill := _add_omni_light("HieuReturnRearFill", Vector3(-0.85, 1.45, -1.25), Color("#789fc8"), 1.8, 3.8)
	await _fade_to(1.0, 0.45)
	camera.global_position = rear_camera
	camera.look_at(rear_focus, Vector3.UP)
	await _fade_to(0.0, 0.9)
	await get_tree().create_timer(2.0).timeout
	while not return_scene_click_received:
		await get_tree().process_frame
	if hieu != null and is_instance_valid(hieu):
		hieu.queue_free()
	if is_instance_valid(rear_key):
		rear_key.queue_free()
	if is_instance_valid(rear_fill):
		rear_fill.queue_free()
	await _fade_to(1.0, 0.45)
	camera.position = Vector3(0.0, 1.62, 0.0)
	camera.rotation = Vector3.ZERO
	await _fade_to(0.0, 0.6)
	_hide_subtitle()
	_set_prompt("")
	cinematic_active = false
	player_can_move = true
	game_state = "free"
	if player != null:
		player.velocity = Vector3.ZERO
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _run_callback() -> void:
	if callback_done:
		return
	callback_done = true
	game_state = "callback"
	_set_prompt("")
	_show_subtitle("", "HIẾU ĐANG GỌI LẠI CHO TRANG...")
	for attempt in range(5):
		if ResourceLoader.exists(AUDIO_CALLBACK):
			callback_player.stream = load(AUDIO_CALLBACK) as AudioStream
			callback_player.volume_db = -4.0
			callback_player.play()
			await callback_player.finished
		else:
			await get_tree().create_timer(2.0).timeout
		if attempt < 4:
			await get_tree().create_timer(1.35).timeout
	await _hide_subtitle()
	if survival != null:
		survival.call("apply_stress", 0.0, 12.0)
	if current_held_item == "phone":
		_inventory_add("phone")
		_remove_held_visual()
		current_held_item = ""
		phone_picked = false
		_refresh_inventory_ui()
	game_state = "free"
	# Keep the validated position established after Trang's call; do not teleport a second time.
	player_can_move = true
	camera.position = Vector3(0.0, 1.62, 0.0)
	camera.rotation = Vector3.ZERO
	await _fade_to(0.0, 0.8)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_update_mental_effects()
	_update_survival_hud()
	# After five unanswered callbacks, hold on Hiếu from behind while he decides to return to An Lạc.
	await _run_return_to_anlac_beat()
	# Continue the existing window beat only after the player acknowledges the narration.
	await _try_smoke_at_window()
	_set_prompt("WASD  ·  DI CHUYỂN     SHIFT  ·  CHẠY     E  ·  TƯƠNG TÁC     TAB  ·  ĐỒ CÁ NHÂN")
	_update_mental_effects()
	_update_survival_hud()

func _run_hieu_window_cinematic() -> void:
	game_state = "cinematic"
	cinematic_active = true
	player_can_move = false
	await _fade_to(1.0, 0.65)
	if not ResourceLoader.exists(MODEL_HIEU):
		push_error("Official CĂN HỘ 13 Hiếu model is missing: " + MODEL_HIEU)
		cinematic_active = false
		game_state = "free"
		player_can_move = true
		await _fade_to(0.0, 0.5)
		return
	var hieu_position := Vector3(0.35, 0.89, -2.03)
	# The supplied GLB measures 1.78m tall and its origin is centered on the body.
	# Scale 1.0 matches the apartment furniture; lift the origin by half-height so feet rest on the floor.
	cinematic_character = _instance_model(MODEL_HIEU, room_root, hieu_position, Vector3.ONE, 0.0)
	if cinematic_character == null or not is_instance_valid(cinematic_character) or cinematic_character.get_parent() == null:
		push_error("Official CĂN HỘ 13 Hiếu model could not be instantiated: " + MODEL_HIEU)
		cinematic_active = false
		game_state = "free"
		player_can_move = true
		await _fade_to(0.0, 0.5)
		return
	var animation_player := _find_animation_player(cinematic_character)
	if animation_player != null:
		if animation_player.has_animation("Idle"):
			animation_player.play("Idle")
		if animation_player.has_animation("Smoking"):
			animation_player.play("Smoking")
		else:
			push_warning("New Hiếu model has no Smoking animation; keeping Idle.")
	# The new cinematic model contains its own Smoking animation and is only
	# instantiated for this window cutscene; first-person gameplay stays unchanged.
	# Attach visible props directly to the animated hand bones.
	var right_hand_attachment: BoneAttachment3D = null
	var left_hand_attachment: BoneAttachment3D = null
	var skeleton := _find_skeleton_in(cinematic_character)
	if skeleton != null:
		for bone_index in range(skeleton.get_bone_count()):
			var bone_name := skeleton.get_bone_name(bone_index).to_lower().replace("_", "").replace(" ", "")
			if right_hand_attachment == null and (bone_name == "handr" or bone_name.ends_with("righthand")):
				right_hand_attachment = BoneAttachment3D.new()
				right_hand_attachment.name = "CigaretteRightHandAttachment"
				right_hand_attachment.bone_name = skeleton.get_bone_name(bone_index)
				skeleton.add_child(right_hand_attachment)
			elif left_hand_attachment == null and (bone_name == "handl" or bone_name.ends_with("lefthand")):
				left_hand_attachment = BoneAttachment3D.new()
				left_hand_attachment.name = "LighterLeftHandAttachment"
				left_hand_attachment.bone_name = skeleton.get_bone_name(bone_index)
				skeleton.add_child(left_hand_attachment)

	if right_hand_attachment == null or left_hand_attachment == null:
		push_warning("Hiếu rig hand bones were not both found; check imported skeleton bone names.")

	# Keep the cigarette readable even if the imported cigarette prop is missing.
	var cigarette_anchor: Node3D = right_hand_attachment if right_hand_attachment != null else cinematic_character
	var cigarette_prop := Node3D.new()
	cigarette_prop.name = "VisibleCigarette"
	cigarette_prop.position = Vector3(0.038, 0.012, 0.028)
	cigarette_prop.rotation_degrees = Vector3(0.0, 90.0, 12.0)
	cigarette_anchor.add_child(cigarette_prop)
	var cigarette_mesh_instance := MeshInstance3D.new()
	var cigarette_mesh := CylinderMesh.new()
	cigarette_mesh.top_radius = 0.006
	cigarette_mesh.bottom_radius = 0.006
	cigarette_mesh.height = 0.105
	cigarette_mesh_instance.mesh = cigarette_mesh
	cigarette_mesh_instance.material_override = _mat(Color("#eee8dc"), 0.72)
	cigarette_prop.add_child(cigarette_mesh_instance)
	cigarette_prop.scale = Vector3.ONE * 1.25
	var cigarette_tip := MeshInstance3D.new()
	var tip_mesh := CylinderMesh.new()
	tip_mesh.top_radius = 0.0047
	tip_mesh.bottom_radius = 0.0047
	tip_mesh.height = 0.012
	cigarette_tip.mesh = tip_mesh
	cigarette_tip.material_override = _mat(Color("#e66b35"), 0.55)
	cigarette_tip.position = Vector3(0.0, 0.0, -0.058)
	cigarette_prop.add_child(cigarette_tip)

	# A compact lighter is held in the other hand throughout the smoking beat.
	var lighter_anchor: Node3D = left_hand_attachment if left_hand_attachment != null else cinematic_character
	var lighter_prop := Node3D.new()
	lighter_prop.name = "VisibleLighter"
	lighter_prop.position = Vector3(-0.018, -0.012, 0.035)
	lighter_prop.rotation_degrees = Vector3(12.0, 0.0, -8.0)
	lighter_anchor.add_child(lighter_prop)
	var lighter_body := MeshInstance3D.new()
	var lighter_box := BoxMesh.new()
	lighter_box.size = Vector3(0.028, 0.068, 0.016)
	lighter_body.mesh = lighter_box
	lighter_body.material_override = _mat(Color("#b58a43"), 0.38)
	lighter_prop.add_child(lighter_body)
	lighter_prop.scale = Vector3.ONE * 1.18
	var lighter_cap := MeshInstance3D.new()
	var cap_box := BoxMesh.new()
	cap_box.size = Vector3(0.030, 0.012, 0.018)
	lighter_cap.mesh = cap_box
	lighter_cap.material_override = _mat(Color("#d6d0c4"), 0.28)
	lighter_cap.position = Vector3(0.0, 0.039, 0.0)
	lighter_prop.add_child(lighter_cap)
	var lighter_flame := MeshInstance3D.new()
	var flame_mesh := SphereMesh.new()
	flame_mesh.radius = 0.009
	flame_mesh.height = 0.024
	lighter_flame.mesh = flame_mesh
	lighter_flame.material_override = _mat(Color("#ff9a45"), 0.22, 0.0)
	lighter_flame.position = Vector3(0.0, 0.052, 0.0)
	lighter_flame.visible = false
	lighter_prop.add_child(lighter_flame)

	var cinematic_cigarette_ember := OmniLight3D.new()
	cinematic_cigarette_ember.position = Vector3(0.0, 0.0, -0.052)
	cinematic_cigarette_ember.light_color = Color("#ff7845")
	cinematic_cigarette_ember.light_energy = 0.22
	cinematic_cigarette_ember.omni_range = 0.38
	cigarette_prop.add_child(cinematic_cigarette_ember)

	var cinematic_cigarette_smoke := CPUParticles3D.new()
	cinematic_cigarette_smoke.position = Vector3(0.0, 0.012, -0.05)
	cinematic_cigarette_smoke.amount = 10
	cinematic_cigarette_smoke.lifetime = 2.8
	cinematic_cigarette_smoke.emitting = true
	cinematic_cigarette_smoke.direction = Vector3(0.0, 1.0, 0.0)
	cinematic_cigarette_smoke.spread = 5.0
	cinematic_cigarette_smoke.gravity = Vector3(0.0, 0.008, 0.0)
	cinematic_cigarette_smoke.initial_velocity_min = 0.012
	cinematic_cigarette_smoke.initial_velocity_max = 0.025
	cinematic_cigarette_smoke.scale_amount_min = 0.010
	cinematic_cigarette_smoke.scale_amount_max = 0.020
	cinematic_cigarette_smoke.color = Color(0.76, 0.79, 0.82, 0.20)
	var smoke_mesh := SphereMesh.new()
	smoke_mesh.radius = 0.012
	smoke_mesh.height = 0.025
	var smoke_mat := StandardMaterial3D.new()
	smoke_mat.albedo_color = Color(0.76, 0.79, 0.82, 0.20)
	smoke_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	smoke_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	smoke_mesh.material = smoke_mat
	cinematic_cigarette_smoke.mesh = smoke_mesh
	cinematic_cigarette_smoke.visibility_aabb = AABB(Vector3(-0.08, -0.06, -0.08), Vector3(0.16, 0.30, 0.16))
	cigarette_prop.add_child(cinematic_cigarette_smoke)
	# Light the smoking portrait from the camera side so the character cannot disappear
	# into the unlit side of the room. Keep the room's night mood, but never leave the model black.
	var portrait_light := _add_omni_light("HieuWindowKeyLight", hieu_position + Vector3(0.10, 1.85, 2.10), Color("#d8e5f5"), 7.0, 8.0)
	var portrait_fill := _add_omni_light("HieuWindowRimFill", hieu_position + Vector3(-1.15, 1.45, 1.15), Color("#8fb6df"), 4.5, 6.5)
	var portrait_rim := _add_omni_light("HieuWindowBackRim", hieu_position + Vector3(0.0, 1.95, -1.10), Color("#a9c9ef"), 3.0, 5.0)
	await _fade_to(0.0, 0.8)
	# Ensure the fade overlay is fully transparent before revealing the shot.
	fade_rect.color = Color(0.0, 0.0, 0.0, 0.0)
	camera.make_current()
	_show_subtitle("HIẾU", "Làm tí smoke cho bình tĩnh nào, xong lấy đồ về An Lạc.")
	# Keep the portrait camera on the character's front side, far enough away
	# to frame head, shoulders and upper torso instead of clipping into the model.
	var focus := hieu_position + Vector3(0.0, 0.92, -0.02)
	# Upright full-body framing: show Hiếu from head to shoes with the floor line visible.
	var cam_front := hieu_position + Vector3(0.08, 1.30, 3.25)
	var cam_side := hieu_position + Vector3(0.34, 1.26, 3.35)
	var cam_close := hieu_position + Vector3(-0.04, 1.32, 2.95)
	camera.global_position = cam_front
	camera.look_at(focus, Vector3.UP)
	camera.rotation.z = 0.0
	await get_tree().create_timer(2.0).timeout
	# Slow, stable push-in and subtle lateral reveal; no fast snap-pan.
	var shot_tween := create_tween()
	shot_tween.set_parallel(true)
	shot_tween.tween_method(func(amount: float):
		camera.global_position = cam_front.lerp(cam_side, amount)
		camera.look_at(focus, Vector3.UP)
	, 0.0, 1.0, 4.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await shot_tween.finished
	var close_tween := create_tween()
	close_tween.tween_method(func(amount: float):
		camera.global_position = cam_side.lerp(cam_close, amount)
		camera.look_at(focus, Vector3.UP)
	, 0.0, 1.0, 3.4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await close_tween.finished
	camera.look_at(focus, Vector3.UP)
	camera.rotation.z = 0.0
	await get_tree().create_timer(3.2).timeout
	await _fade_to(1.0, 0.65)
	if is_instance_valid(cinematic_cigarette_smoke):
		cinematic_cigarette_smoke.emitting = false
	if is_instance_valid(portrait_light):
		portrait_light.queue_free()
	if is_instance_valid(portrait_fill):
		portrait_fill.queue_free()
	if is_instance_valid(portrait_rim):
		portrait_rim.queue_free()
	if cinematic_character != null and is_instance_valid(cinematic_character):
		cinematic_character.queue_free()
	cinematic_character = null
	cinematic_active = false
	await _fade_to(0.0, 0.8)
	_hide_subtitle()
	camera.position = Vector3(0.0, 1.62, 0.0)
	camera.rotation = Vector3.ZERO
	game_state = "free"
	player_can_move = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _try_smoke_at_window() -> void:
	if window_checked or game_state != "free":
		return
	if survival == null or int(survival.get("cigarettes")) <= 0:
		_set_prompt("KHÔNG CÒN THUỐC LÁ")
		return
	if window_lighter_prop == null or not is_instance_valid(window_lighter_prop) or window_smoke_pack == null or not is_instance_valid(window_smoke_pack):
		_set_prompt("KHÔNG TÌM THẤY BAO THUỐC HOẶC BẬT LỬA")
		return
	# Transfer the single world props into the personal inventory before the cutaway; no duplicate item remains in the room.
	_inventory_add("cigarettes")
	_inventory_add("lighter")
	window_smoke_pack.visible = false
	window_lighter_prop.visible = false
	game_state = "cinematic"
	player_can_move = false
	await _run_hieu_window_cinematic()
	# Hard reset input/movement state after the cutscene so no stale cinematic lock survives.
	cinematic_active = false
	player_can_move = true
	game_state = "free"
	if player != null:
		player.velocity = Vector3.ZERO
	camera.position = Vector3(0.0, 1.62, 0.0)
	camera.rotation = Vector3.ZERO
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	window_checked = true
	if survival != null:
		survival.call("use_cigarette", true)
		_update_survival_hud()
		_update_mental_effects()
	_set_prompt("TINH THẦN ĐÃ ỔN ĐỊNH HƠN. LẤY VÍ, GIẤY TỜ VÀ CHÌA KHÓA.")


func _play_sfx_and_wait(path: String, volume_db: float) -> void:
	if not ResourceLoader.exists(path):
		push_warning("Missing SFX: " + path)
		return
	sfx_player.stream = load(path) as AudioStream
	sfx_player.volume_db = volume_db + linear_to_db(maxf(float(settings.get_value("audio", "ambience", 0.35)), 0.001))
	sfx_player.play()
	await sfx_player.finished


func _show_subtitle(speaker: String, line: String) -> void:
	speaker_label.text = speaker
	dialogue_label.text = line
	dialogue_label.visible_characters = -1
	subtitle_panel.visible = true
	subtitle_panel.modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(subtitle_panel, "modulate:a", 1.0, 0.18)


func _show_bath_switch_feedback() -> void:
	bath_switch_feedback_serial += 1
	var serial := bath_switch_feedback_serial
	_show_subtitle("HIẾU", "Công tắc đã hư, thôi kệ mai sửa.")
	await get_tree().create_timer(5.0).timeout
	if serial == bath_switch_feedback_serial and is_instance_valid(subtitle_panel) and subtitle_panel.visible:
		await _hide_subtitle()


func _hide_subtitle() -> void:
	if subtitle_panel == null:
		return
	var tween := create_tween()
	tween.tween_property(subtitle_panel, "modulate:a", 0.0, 0.18)
	await tween.finished
	subtitle_panel.visible = false


func _fade_to(alpha_value: float, duration: float) -> void:
	var tween := create_tween()
	tween.tween_property(fade_rect, "color:a", alpha_value, duration).set_trans(Tween.TRANS_SINE)
	await tween.finished



func _build_survival_fx() -> void:
	if ResourceLoader.exists(FX_SCRIPT):
		var fx_script := load(FX_SCRIPT) as Script
		if fx_script != null:
			var fx_object: Object = fx_script.new()
			horror_fx = fx_object as CanvasLayer
			if horror_fx != null:
				add_child(horror_fx)
				horror_fx.call("set_quality_profile", 1)
				var preset := load(FX_SUBTLE_PRESET)
				if preset != null:
					horror_fx.call("apply_preset", preset)
				horror_fx.call("set_global_intensity", 0.035)
		fx_tier = 0
	_update_survival_hud()


func _update_survival_hud() -> void:
	if survival != null:
		var mental := float(survival.get("mental"))
		if mental_bar != null:
			mental_bar.value = mental
		if mental_value_label != null:
			mental_value_label.text = "TINH THẦN  %d%%" % roundi(mental)
		if cigarette_count_label != null:
			cigarette_count_label.text = "THUỐC LÁ  %d" % int(survival.get("cigarettes"))
	if stamina_bar != null:
		stamina_bar.value = stamina
	if stamina_value_label != null:
		stamina_value_label.text = "THỂ LỰC  %d%%" % roundi(stamina)


func _update_mental_effects() -> void:
	if horror_fx == null or survival == null:
		return
	var mental := float(survival.get("mental"))
	var panic := float(survival.get("panic"))
	var tier := 0
	if mental < 80.0:
		tier = 1
	if mental < 60.0:
		tier = 2
	if mental < 35.0:
		tier = 3
	if mental <= 0.0:
		tier = 4
	if tier != fx_tier:
		var preset_path := FX_ANALOG_PRESET if tier >= 3 else FX_SUBTLE_PRESET
		var preset := load(preset_path)
		if preset != null:
			horror_fx.call("apply_preset", preset)
		fx_tier = tier
	var levels := [0.035, 0.11, 0.18, 0.29, 0.40]
	var intensity := clampf(float(levels[tier]) + panic * 0.0008, 0.0, 0.46)
	horror_fx.call("set_global_intensity", intensity)
	horror_fx.set("fear_level", panic / 100.0)
	horror_fx.set("insanity_level", (100.0 - mental) / 100.0)


func _update_breathing_state(delta: float) -> void:
	breathe_fast_timer = maxf(0.0, breathe_fast_timer - delta)
	if breath_normal_player == null or breath_fast_player == null:
		return
	if game_state in ["nightmare", "phone_call", "callback", "cinematic", "ending"]:
		breath_normal_player.stop()
		if game_state != "cinematic":
			breath_fast_player.stop()
		return
	if is_sprinting:
		breath_normal_player.stop()
		breath_fast_player.stop()
		return
	var wants_fast := breathe_fast_timer > 0.0 or stamina <= 35.0
	var chosen: AudioStreamPlayer = null
	if wants_fast:
		chosen = breath_fast_player
	elif stamina < 90.0:
		chosen = breath_normal_player
	if chosen == null:
		breath_normal_player.stop()
		breath_fast_player.stop()
		return
	var other := breath_normal_player if chosen == breath_fast_player else breath_fast_player
	other.stop()
	if not chosen.playing:
		chosen.play()
	elif chosen == breath_fast_player and breathe_fast_timer > 0.0 and chosen.get_playback_position() >= chosen.stream.get_length() - 0.08:
		chosen.play()


func _update_footsteps(_delta: float, moving: bool) -> void:
	if walk_steps_player == null or run_steps_player == null:
		return
	if not moving or player == null or not player.is_on_floor():
		if walk_steps_player.playing:
			walk_steps_player.stop()
		if run_steps_player.playing:
			run_steps_player.stop()
		footstep_clock = 0.0
		return
	if is_sprinting:
		if walk_steps_player.playing:
			walk_steps_player.stop()
		if run_steps_player.stream != null and not run_steps_player.playing:
			run_steps_player.play()
		run_steps_player.pitch_scale = 1.08
	else:
		if run_steps_player.playing:
			run_steps_player.stop()
		if walk_steps_player.stream != null and not walk_steps_player.playing:
			walk_steps_player.play()
		walk_steps_player.pitch_scale = 1.0


func _update_hallucination_audio(delta: float) -> void:
	if survival == null or is_paused or game_state not in ["free", "callback_wait"]:
		return
	heartbeat_cooldown = maxf(0.0, heartbeat_cooldown - delta)
	whisper_cooldown = maxf(0.0, whisper_cooldown - delta)
	var mental := float(survival.get("mental"))
	var panic := float(survival.get("panic"))
	if panic >= 65.0 and heartbeat_cooldown <= 0.0 and heartbeat_player != null:
		heartbeat_player.play()
		heartbeat_cooldown = 5.0
	if mental < 60.0 and whisper_cooldown <= 0.0:
		if mental <= 34.0 and presence_player != null and randf() < 0.35:
			presence_player.play()
		elif whisper_player != null:
			whisper_player.play()
		whisper_cooldown = randf_range(28.0, 46.0) if mental <= 34.0 else randf_range(40.0, 58.0)


func _find_animation_player(node: Node) -> AnimationPlayer:
	if node is AnimationPlayer:
		return node as AnimationPlayer
	for child in node.get_children():
		var found := _find_animation_player(child)
		if found != null:
			return found
	return null


func _collect_world_item(item_id: String) -> void:
	if not world_items.has(item_id) or inventory_items.has(item_id):
		return
	var item_node := world_items[item_id] as Node3D
	if item_node != null and is_instance_valid(item_node):
		item_node.visible = false
	var area := interactables.get(item_id) as Area3D
	if area != null and is_instance_valid(area):
		area.monitorable = false
		area.collision_layer = 0
		if target_area == area:
			target_area = null
			target_id = ""
	_inventory_add(item_id)
	_set_prompt(_item_name(item_id) + "  ·  ĐÃ ĐƯỢC CẤT VÀO TÚI")


func _inventory_add(item_id: String) -> void:
	if not inventory_items.has(item_id):
		inventory_items.append(item_id)
		var canonical := ["phone", "wallet", "keys", "cigarettes", "lighter", "notebook"]
		var sorted_items: Array[String] = []
		for candidate in canonical:
			if inventory_items.has(candidate):
				sorted_items.append(candidate)
		inventory_items = sorted_items
		_refresh_inventory_ui()


func _toggle_inventory() -> void:
	if inventory_open:
		_close_inventory()
	else:
		_open_inventory()


func _open_inventory() -> void:
	inventory_open = true
	inventory_panel.visible = true
	_refresh_inventory_ui()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_inventory() -> void:
	inventory_open = false
	inventory_panel.visible = false
	if not is_paused:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _cycle_inventory(direction: int) -> void:
	if inventory_items.is_empty():
		return
	selected_item_index = posmod(selected_item_index + direction, inventory_items.size())
	_refresh_inventory_ui()


func _select_inventory_slot(item_id: String) -> void:
	var found_index := inventory_items.find(item_id)
	if found_index < 0:
		return
	selected_item_index = found_index
	_refresh_inventory_ui()
	# The personal ID/document opens its readable inspection view on left click.
	if item_id == "id_card":
		_show_inspection(item_id)


func _selected_item() -> String:
	if inventory_items.is_empty() or selected_item_index >= inventory_items.size():
		return ""
	return inventory_items[selected_item_index]


func _refresh_inventory_ui() -> void:
	if inventory_slot_buttons.is_empty():
		return
	var ids := ["phone", "wallet", "keys", "cigarettes", "lighter", "notebook"]
	var names := ["ĐIỆN THOẠI", "VÍ TIỀN", "CHÌA KHÓA", "BAO THUỐC", "BẬT LỬA", "SỔ TAY"]
	for index in range(inventory_slot_buttons.size()):
		var id := str(ids[index])
		var has_item := inventory_items.has(id)
		var suffix := "ĐÃ THU THẬP" if has_item else "CHƯA THU THẬP"
		if has_item and id == _selected_item():
			suffix = "ĐANG CHỌN"
		inventory_slot_buttons[index].text = names[index] + "\n" + suffix
		inventory_slot_buttons[index].disabled = not has_item
		inventory_slot_buttons[index].add_theme_stylebox_override("normal", _ui_button_style(has_item and id == _selected_item()))
	var title := inventory_panel.find_child("SelectedItemTitle", true, false) as Label
	var desc := inventory_panel.find_child("SelectedItemDescription", true, false) as Label
	var state := inventory_panel.find_child("SelectedItemState", true, false) as Label
	var selected := _selected_item()
	if selected.is_empty():
		title.text = "CHƯA CÓ VẬT PHẨM"
		desc.text = "Chọn vật phẩm rồi nhấn LẤY để cầm trên tay. Nhấn F để sử dụng điện thoại, bật lửa hoặc thuốc lá; chìa khóa dùng bằng E tại cửa."
		state.text = ""
		return
	title.text = _item_name(selected)
	desc.text = _item_description(selected)
	state.text = "ĐANG CẦM" if current_held_item == selected else "ĐÃ CẤT TRONG TÚI"


func _item_name(item_id: String) -> String:
	match item_id:
		"phone": return "ĐIỆN THOẠI"
		"wallet": return "VÍ TIỀN"
		"id_card": return "GIẤY TỜ CÁ NHÂN"
		"keys": return "CHÙM CHÌA KHÓA"
		"cigarettes": return "BAO THUỐC LÁ"
		"lighter": return "BẬT LỬA"
		"notebook": return "SỔ TAY HƯỚNG DẪN"
	return item_id.to_upper()


func _item_description(item_id: String) -> String:
	match item_id:
		"phone": return "Điện thoại cá nhân của Hiếu. Nhấn LẤY để cầm, sau đó nhấn F để mở giao diện điện thoại. Nhấn F lần nữa để đóng."
		"wallet": return "Ví cá nhân của Hiếu, bên trong có thẻ Căn cước công dân (CCCD). Nhấn LẤY để cầm ví, nhấn F để mở hoặc đóng ví, rồi chọn XEM CCCD để xem thẻ."
		"id_card": return "Giấy tờ cá nhân của Hiếu. Nhấn XEM để xem mặt trước thẻ."
		"keys": return "Chùm chìa khóa cá nhân. Nhấn LẤY để cầm, đến cửa căn hộ và nhấn E để mở khóa."
		"cigarettes": return "Bao thuốc của Hiếu. Nhấn LẤY để cầm điếu thuốc trên tay. Cầm bật lửa đã châm trước, sau đó cầm thuốc và nhấn F để hút. Mỗi lần hút tiêu hao một điếu và hồi lại một phần tinh thần."
		"lighter": return "Bật lửa kim loại. Nhấn LẤY để cầm, sau đó nhấn F để bật hoặc tắt lửa. Khi lửa đang cháy, cất bật lửa, lấy điếu thuốc và nhấn F để hút."
		"notebook": return "Sổ Tay Hướng Dẫn. Nhấn LẤY để cầm rồi nhấn F để mở. Lăn chuột để lật trang, nhấn F lần nữa để đóng."
	return "Vật phẩm cá nhân."


func _inventory_take() -> void:
	var item_id := _selected_item()
	if item_id.is_empty():
		return
	if current_held_item == item_id:
		return
	_remove_held_visual()
	current_held_item = item_id
	_set_held_visual(item_id)
	_refresh_inventory_ui()


func _inventory_stow() -> void:
	if current_held_item.is_empty():
		return
	if current_held_item == "lighter":
		lighter_is_lit = false
	current_held_item = ""
	_remove_held_visual()
	_refresh_inventory_ui()


func _inventory_inspect() -> void:
	var item_id := _selected_item()
	if item_id.is_empty():
		return
	_show_inspection(item_id)


func _inventory_use() -> void:
	var item_id := _selected_item()
	if item_id.is_empty():
		return
	if item_id == "cigarettes":
		if survival == null:
			_set_prompt("HỆ THỐNG TINH THẦN CHƯA SẴN SÀNG")
			return
		if survival.call("use_cigarette", true):
			if current_held_item == "cigarettes":
				current_held_item = ""
				_remove_held_visual()
			if breath_normal_player != null and not breath_normal_player.playing:
				breath_normal_player.play()
			_update_survival_hud()
			_update_mental_effects()
			_refresh_inventory_ui()
			_set_prompt("HIẾU ĐÃ HÚT MỘT ĐIẾU  ·  TINH THẦN +20  ·  HOẢNG LOẠN -8")
		else:
			_set_prompt("KHÔNG CÒN THUỐC LÁ")
		return
	if item_id in ["keys", "phone", "lighter", "notebook"]:
		_inventory_take()
	else:
		_show_inspection(item_id)


func _open_wallet() -> void:
	if current_held_item != "wallet" or wallet_open:
		return
	wallet_open = true
	for child in inspection_panel.get_children():
		child.queue_free()
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_bottom", 24)
	inspection_panel.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 16)
	margin.add_child(column)
	var title := Label.new()
	title.text = "VÍ CÁ NHÂN"
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 27)
	title.add_theme_color_override("font_color", GOLD)
	column.add_child(title)
	_add_ui_divider(column)
	var info := Label.new()
	info.text = "Bên trong ví có thẻ Căn cước công dân của Hiếu. Chọn XEM CCCD để mở thẻ."
	info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info.add_theme_font_override("font", load(FONT_UI) as Font)
	info.add_theme_font_size_override("font_size", 18)
	info.add_theme_color_override("font_color", TEXT)
	column.add_child(info)
	var card := TextureRect.new()
	card.texture = load("res://assets/props/opening/id_card_front.png") as Texture2D
	card.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	card.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	card.custom_minimum_size = Vector2(620, 350)
	column.add_child(card)
	var buttons := HBoxContainer.new()
	buttons.add_theme_constant_override("separation", 12)
	column.add_child(buttons)
	buttons.add_child(_make_ui_button("XEM CCCD", func(): _show_inspection("id_card")))
	buttons.add_child(_make_ui_button("ĐÓNG VÍ  ·  F", func(): _close_wallet()))
	inspection_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _close_wallet() -> void:
	wallet_open = false
	inspection_panel.visible = false
	if not inventory_open and not is_paused:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _show_inspection(item_id: String) -> void:
	for child in inspection_panel.get_children():
		child.queue_free()
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 24)
	margin.add_theme_constant_override("margin_bottom", 24)
	inspection_panel.add_child(margin)
	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 20)
	margin.add_child(column)
	var title := Label.new()
	title.text = _item_name(item_id)
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 27)
	title.add_theme_color_override("font_color", GOLD)
	column.add_child(title)
	_add_ui_divider(column)
	if item_id == "id_card":
		var card := TextureRect.new()
		card.texture = load("res://assets/props/opening/id_card_front.png") as Texture2D
		card.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		card.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		card.custom_minimum_size = Vector2(600, 338)
		column.add_child(card)
	else:
		var description := Label.new()
		description.text = _item_description(item_id)
		description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		description.add_theme_font_override("font", load(FONT_UI) as Font)
		description.add_theme_font_size_override("font_size", 18)
		description.add_theme_color_override("font_color", TEXT)
		column.add_child(description)
	var close := _make_ui_button("ĐÓNG", _close_wallet)
	column.add_child(close)
	inspection_panel.visible = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _set_held_visual(item_id: String) -> void:
	_remove_held_visual()
	var root := Node3D.new()
	root.name = "Held_" + item_id
	if item_id == "phone":
		var phone := _make_phone_prop(Vector3.ZERO, true)
		root.add_child(phone)
	elif item_id == "keys":
		var keys_scene := load(MODEL_KEYS) as PackedScene
		if keys_scene != null:
			root.add_child(keys_scene.instantiate())
	elif item_id == "wallet":
		var wallet_scene := load(MODEL_WALLET) as PackedScene
		if wallet_scene != null:
			root.add_child(wallet_scene.instantiate())
	elif item_id == "lighter":
		var lighter_scene := load(MODEL_LIGHTER) as PackedScene
		if lighter_scene != null:
			root.add_child(lighter_scene.instantiate())
	elif item_id == "cigarettes":
		# One aligned cigarette assembly. All cylinders use their native Y axis;
		# the parent rotates the complete cigarette so filter and ember cannot detach.
		var cigarette_visual := Node3D.new()
		cigarette_visual.name = "HeldCigaretteAssembly"
		cigarette_visual.rotation_degrees = Vector3(0.0, 0.0, 90.0)
		root.add_child(cigarette_visual)
		var cigarette_body := MeshInstance3D.new()
		cigarette_body.name = "HeldCigaretteBody"
		var cigarette_shape := CylinderMesh.new()
		cigarette_shape.top_radius = 0.0055
		cigarette_shape.bottom_radius = 0.0055
		cigarette_shape.height = 0.105
		cigarette_shape.radial_segments = 12
		cigarette_body.mesh = cigarette_shape
		cigarette_body.material_override = _mat(Color("#eee7d9"), 0.82)
		cigarette_visual.add_child(cigarette_body)
		var filter := MeshInstance3D.new()
		filter.name = "HeldCigaretteFilter"
		var filter_shape := CylinderMesh.new()
		filter_shape.top_radius = 0.0056
		filter_shape.bottom_radius = 0.0056
		filter_shape.height = 0.025
		filter_shape.radial_segments = 12
		filter.mesh = filter_shape
		filter.material_override = _mat(Color("#b77a43"), 0.78)
		filter.position = Vector3(0.0, -0.064, 0.0)
		cigarette_visual.add_child(filter)
		var ember := MeshInstance3D.new()
		ember.name = "HeldCigaretteEmber"
		var ember_shape := SphereMesh.new()
		ember_shape.radius = 0.006
		ember_shape.height = 0.012
		ember.mesh = ember_shape
		ember.material_override = _mat(Color("#d75b32"), 0.45)
		ember.position = Vector3(0.0, 0.058, 0.0)
		cigarette_visual.add_child(ember)
	elif item_id == "notebook":
		var cover := MeshInstance3D.new()
		var cover_mesh := BoxMesh.new()
		cover_mesh.size = Vector3(0.105, 0.145, 0.012)
		cover.mesh = cover_mesh
		cover.material_override = _mat(Color("#49352a"), 0.94)
		root.add_child(cover)
		var paper := MeshInstance3D.new()
		var paper_mesh := BoxMesh.new()
		paper_mesh.size = Vector3(0.096, 0.136, 0.002)
		paper.mesh = paper_mesh
		paper.position.z = -0.007
		paper.material_override = _mat(Color("#e5dcc8"), 0.98)
		root.add_child(paper)
		var spine := MeshInstance3D.new()
		var spine_mesh := BoxMesh.new()
		spine_mesh.size = Vector3(0.012, 0.145, 0.014)
		spine.mesh = spine_mesh
		spine.position.x = -0.047
		spine.material_override = _mat(Color("#241b17"), 0.92)
		root.add_child(spine)
		var title := Label3D.new()
		title.text = "SỔ TAY"
		title.font_size = 24
		title.pixel_size = 0.0007
		title.position = Vector3(0.0, 0.018, 0.008)
		title.modulate = Color("#e8d6b5")
		root.add_child(title)
	elif item_id == "id_card":
		var card := MeshInstance3D.new()
		var quad := QuadMesh.new()
		quad.size = Vector2(0.09, 0.056)
		card.mesh = quad
		var material := StandardMaterial3D.new()
		material.albedo_texture = load("res://assets/props/opening/id_card_front.png") as Texture2D
		card.material_override = material
		root.add_child(card)
	root.position = Vector3.ZERO
	root.rotation = Vector3(deg_to_rad(-8.0), deg_to_rad(12.0), deg_to_rad(5.0))
	held_anchor.add_child(root)
	held_visual = root


func _remove_held_visual() -> void:
	if held_visual != null and is_instance_valid(held_visual):
		held_visual.queue_free()
	held_visual = null


func _play_window_jam_feedback() -> void:
	if window_jam_feedback_active or game_state != "free":
		return
	window_jam_attempted = true
	window_jam_feedback_active = true
	if door_jam_player != null and door_jam_player.stream != null:
		door_jam_player.stop()
		door_jam_player.play()
	_show_subtitle("HIẾU", "Cửa sổ hình như đã bị kẹt, không thể mở ra được.")
	await get_tree().create_timer(3.2).timeout
	if is_instance_valid(subtitle_panel) and game_state == "free":
		await _hide_subtitle()
	window_jam_feedback_active = false
	_set_prompt("E  ·  KIỂM TRA BAO THUỐC VÀ BẬT LỬA")


func _try_exit_door() -> void:
	if door_unlocked:
		_set_prompt("")
		await _fade_to(1.0, 1.2)
		_show_ending_card()
		return
	if current_held_item != "keys":
		_set_prompt("CHỌN CHÌA KHÓA TRONG TÚI ĐỒ ĐỂ MỞ CỬA")
		return
	if door_body == null or not is_instance_valid(door_body):
		push_warning("Không tìm thấy mô hình cửa ra vào để mở.")
		return
	door_unlocked = true
	var tween := create_tween()
	tween.tween_property(door_body, "rotation:y", PI * 0.48, 0.65).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await tween.finished
	_set_prompt("E  ·  ĐI RA NGOÀI")


func _show_ending_card() -> void:
	game_state = "ending"
	var end_panel := PanelContainer.new()
	end_panel.position = Vector2(400, 300)
	end_panel.size = Vector2(800, 300)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#090b0e", 0.98)
	style.border_color = GOLD
	style.set_border_width_all(1)
	end_panel.add_theme_stylebox_override("panel", style)
	ui_layer.add_child(end_panel)
	var column := VBoxContainer.new()
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	column.add_theme_constant_override("separation", 24)
	end_panel.add_child(column)
	var label := Label.new()
	label.text = "CHUNG CƯ AN LẠC"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", load(FONT_TITLE) as Font)
	label.add_theme_font_size_override("font_size", 33)
	label.add_theme_color_override("font_color", TEXT)
	column.add_child(label)
	var sub := Label.new()
	sub.text = "PHẦN TIẾP THEO ĐANG ĐƯỢC CHUẨN BỊ"
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.add_theme_font_override("font", load(FONT_UI) as Font)
	sub.add_theme_font_size_override("font_size", 13)
	sub.add_theme_color_override("font_color", MUTED)
	column.add_child(sub)
	column.add_child(_make_ui_button("VỀ MENU CHÍNH", Callable(self, "_return_to_menu")))


func _pause_game() -> void:
	if game_state in ["title", "transition_sleep", "waking", "cinematic", "ending"]:
		return
	is_paused = true
	pause_backdrop.visible = true
	pause_panel.visible = true
	get_tree().paused = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _resume_game() -> void:
	is_paused = false
	pause_panel.visible = false
	pause_backdrop.visible = false
	if settings_panel != null and is_instance_valid(settings_panel):
		settings_panel.visible = false
	get_tree().paused = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _open_pause_settings() -> void:
	settings_draft = _settings_to_dictionary()
	if settings_panel != null and is_instance_valid(settings_panel):
		settings_panel.queue_free()
	settings_panel = _make_settings_panel()
	ui_layer.add_child(settings_panel)


func _make_settings_panel() -> PanelContainer:
	if settings_draft.is_empty():
		settings_draft = _settings_to_dictionary()
	var panel := PanelContainer.new()
	panel.position = Vector2(300, 56)
	panel.size = Vector2(1000, 790)
	panel.process_mode = Node.PROCESS_MODE_ALWAYS
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#101317", 0.99)
	style.border_color = GOLD
	style.set_border_width_all(2)
	style.set_corner_radius_all(7)
	style.content_margin_left = 28
	style.content_margin_right = 28
	style.content_margin_top = 20
	style.content_margin_bottom = 20
	panel.add_theme_stylebox_override("panel", style)
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 10)
	panel.add_child(outer)
	var title := Label.new()
	title.text = "CÀI ĐẶT"
	title.add_theme_font_override("font", load(FONT_TITLE) as Font)
	title.add_theme_font_size_override("font_size", 27)
	title.add_theme_color_override("font_color", TEXT)
	outer.add_child(title)
	_add_ui_divider(outer)
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	outer.add_child(scroll)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 7)
	scroll.add_child(column)
	_add_setting_slider_with_value(column, "ĐỘ SÁNG", "brightness", 0.65, 1.25, 0.01, float(settings_draft["brightness"]))
	_add_setting_slider_with_value(column, "ĐỘ NHẠY CHUỘT", "sensitivity", 0.0005, 0.0040, 0.0001, float(settings_draft["sensitivity"]))
	_add_setting_slider_with_value(column, "ÂM LƯỢNG TỔNG", "master", 0.0, 1.0, 0.01, float(settings_draft["master"]))
	_add_setting_slider_with_value(column, "ÂM LƯỢNG NHẠC NỀN", "music", 0.0, 1.0, 0.01, float(settings_draft["music"]))
	_add_setting_slider_with_value(column, "ÂM LƯỢNG THOẠI", "voice", 0.0, 1.0, 0.01, float(settings_draft["voice"]))
	_add_setting_slider_with_value(column, "ÂM LƯỢNG MÔI TRƯỜNG", "ambience", 0.0, 1.0, 0.01, float(settings_draft["ambience"]))
	_add_setting_slider_with_value(column, "ÂM LƯỢNG MƯA", "rain", 0.0, 1.0, 0.01, float(settings_draft["rain"]))
	_add_setting_option(column, "GIỚI HẠN FPS", "fps", ["30", "60", "90", "120", "144", "Không giới hạn"], _fps_option_index(int(settings_draft["fps"])))
	_add_setting_option(column, "ĐỘ PHÂN GIẢI", "resolution", ["1280 × 720", "1600 × 900", "1920 × 1080"], int(settings_draft["resolution_index"]))
	_add_setting_option(column, "CHẤT LƯỢNG ĐỒ HỌA", "quality", ["Low", "Medium", "High"], int(settings_draft["quality"]))
	_add_setting_option(column, "NGÔN NGỮ", "language", ["Tiếng Việt", "English"], 0 if str(settings_draft["language"]) == "vi" else 1)
	var fullscreen := CheckBox.new()
	fullscreen.text = "TOÀN MÀN HÌNH"
	fullscreen.button_pressed = bool(settings_draft["fullscreen"])
	fullscreen.add_theme_color_override("font_color", TEXT)
	fullscreen.toggled.connect(func(value: bool): settings_draft["fullscreen"] = value)
	column.add_child(fullscreen)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 10)
	outer.add_child(actions)
	actions.add_child(_make_ui_button("ÁP DỤNG", func():
		_apply_settings_dictionary(settings_draft)
		settings_draft.clear()
		if settings_panel != null and is_instance_valid(settings_panel): settings_panel.queue_free()
	))
	actions.add_child(_make_ui_button("KHÔI PHỤC MẶC ĐỊNH", func():
		settings_draft = _default_settings_dictionary()
		if settings_panel != null and is_instance_valid(settings_panel): settings_panel.queue_free()
		settings_panel = _make_settings_panel()
		ui_layer.add_child(settings_panel)
	))
	actions.add_child(_make_ui_button("HỦY", func():
		settings_draft.clear()
		if settings_panel != null and is_instance_valid(settings_panel): settings_panel.queue_free()
	))
	return panel


func _default_settings_dictionary() -> Dictionary:
	return {"brightness": 1.0, "sensitivity": 0.0018, "master": 0.82, "music": 0.48, "voice": 1.0, "ambience": 0.35, "rain": 0.30, "fps": 60, "resolution_index": 1, "quality": 1, "fullscreen": false, "language": "vi"}


func _settings_to_dictionary() -> Dictionary:
	return {
		"brightness": float(settings.get_value("video", "brightness", 1.0)),
		"sensitivity": float(settings.get_value("controls", "mouse_sensitivity", 0.0018)),
		"master": float(settings.get_value("audio", "master", 0.82)),
		"music": float(settings.get_value("audio", "music", 0.48)),
		"voice": float(settings.get_value("audio", "voice", 1.0)),
		"ambience": float(settings.get_value("audio", "ambience", 0.35)),
		"rain": float(settings.get_value("audio", "rain", 0.30)),
		"fps": int(settings.get_value("video", "fps_limit", 60)),
		"resolution_index": int(settings.get_value("display", "resolution_index", 1)),
		"quality": int(settings.get_value("video", "quality", 1)),
		"fullscreen": bool(settings.get_value("display", "fullscreen", false)),
		"language": str(settings.get_value("ui", "language", "vi"))
	}


func _fps_option_index(value: int) -> int:
	match value:
		30: return 0
		60: return 1
		90: return 2
		120: return 3
		144: return 4
		_: return 5


func _add_setting_slider_with_value(parent: Control, label_text: String, key: String, minimum: float, maximum: float, step: float, value: float) -> void:
	var row := VBoxContainer.new()
	row.add_theme_constant_override("separation", 2)
	parent.add_child(row)
	var line := HBoxContainer.new()
	line.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(line)
	var label := Label.new()
	label.text = label_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	label.add_theme_font_size_override("font_size", 12)
	label.add_theme_color_override("font_color", MUTED)
	line.add_child(label)
	var value_label := Label.new()
	value_label.custom_minimum_size.x = 80
	value_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	value_label.add_theme_font_override("font", load(FONT_UI) as Font)
	value_label.add_theme_font_size_override("font_size", 12)
	value_label.add_theme_color_override("font_color", TEXT)
	line.add_child(value_label)
	var slider := HSlider.new()
	slider.min_value = minimum
	slider.max_value = maximum
	slider.step = step
	slider.value = value
	slider.custom_minimum_size = Vector2(0, 20)
	var format_value := func(v: float) -> String:
		if key in ["master", "music", "voice", "ambience", "rain"]:
			return "%d%%" % roundi(v * 100.0)
		if key == "sensitivity":
			return "%.4f" % v
		return "%.2f" % v
	value_label.text = format_value.call(value)
	slider.value_changed.connect(func(new_value: float):
		settings_draft[key] = new_value
		value_label.text = format_value.call(new_value)
	)
	row.add_child(slider)


func _add_setting_option(parent: Control, label_text: String, key: String, values: Array, selected: int) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	parent.add_child(row)
	var label := Label.new()
	label.text = label_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_override("font", load(FONT_UI_BOLD) as Font)
	label.add_theme_font_size_override("font_size", 12)
	label.add_theme_color_override("font_color", MUTED)
	row.add_child(label)
	var option := OptionButton.new()
	option.custom_minimum_size = Vector2(230, 32)
	for item in values:
		option.add_item(str(item))
	option.select(clampi(selected, 0, values.size() - 1))
	option.item_selected.connect(func(index: int):
		match key:
			"fps":
				var fps_values := [30, 60, 90, 120, 144, 0]
				settings_draft["fps"] = fps_values[index]
			"resolution": settings_draft["resolution_index"] = index
			"quality": settings_draft["quality"] = index
			"language": settings_draft["language"] = "vi" if index == 0 else "en"
	)
	row.add_child(option)


func _apply_settings_dictionary(values: Dictionary) -> void:
	settings.set_value("video", "brightness", float(values["brightness"]))
	settings.set_value("controls", "mouse_sensitivity", float(values["sensitivity"]))
	settings.set_value("audio", "master", float(values["master"]))
	settings.set_value("audio", "music", float(values["music"]))
	settings.set_value("audio", "voice", float(values["voice"]))
	settings.set_value("audio", "ambience", float(values["ambience"]))
	settings.set_value("audio", "rain", float(values["rain"]))
	settings.set_value("video", "fps_limit", int(values["fps"]))
	settings.set_value("display", "resolution_index", int(values["resolution_index"]))
	settings.set_value("video", "quality", int(values["quality"]))
	settings.set_value("display", "fullscreen", bool(values["fullscreen"]))
	settings.set_value("ui", "language", str(values["language"]))
	settings.save(SETTINGS_PATH)
	mouse_sensitivity = float(values["sensitivity"])
	current_settings_brightness = float(values["brightness"])
	Engine.max_fps = int(values["fps"]) if int(values["fps"]) > 0 else 0
	AudioServer.set_bus_volume_db(0, linear_to_db(maxf(float(values["master"]), 0.001)))
	if dialogue_player != null: dialogue_player.volume_db = linear_to_db(maxf(float(values["voice"]), 0.001))
	if ambience_player != null: ambience_player.volume_db = -10.0 + linear_to_db(maxf(float(values["ambience"]), 0.001))
	if rain_player != null: rain_player.volume_db = linear_to_db(maxf(float(values["rain"]), 0.001))
	_apply_opening_audio_mix()
	var resolutions: Array[Vector2i] = [Vector2i(1280, 720), Vector2i(1600, 900), Vector2i(1920, 1080)]
	var res: Vector2i = resolutions[clampi(int(values["resolution_index"]), 0, 2)]
	if bool(values["fullscreen"]):
		_set_game_fullscreen(true)
	else:
		_set_game_fullscreen(false, res)
	var quality := int(values["quality"])
	get_viewport().msaa_3d = Viewport.MSAA_DISABLED if quality == 0 else Viewport.MSAA_2X if quality == 1 else Viewport.MSAA_4X
	if str(values["language"]) != "vi":
		push_warning("English selection is saved; the opening story/dialogue remains Vietnamese until the full translation pass.")
	_apply_visual_settings()

func _apply_visual_settings() -> void:
	if world_environment != null and world_environment.environment != null:
		world_environment.environment.adjustment_brightness = current_settings_brightness
	Engine.max_fps = int(settings.get_value("video", "fps_limit", 60))
	var quality := clampi(int(settings.get_value("video", "quality", 1)), 0, 2)
	get_viewport().msaa_3d = Viewport.MSAA_DISABLED if quality == 0 else Viewport.MSAA_2X if quality == 1 else Viewport.MSAA_4X
	if world_environment != null and world_environment.environment != null:
		world_environment.environment.glow_enabled = quality >= 1
		world_environment.environment.glow_intensity = 0.16 if quality == 1 else 0.24
	if horror_fx != null:
		horror_fx.call("set_quality_profile", quality)


func _restart_opening() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _return_to_menu() -> void:
	_save_checkpoint()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _save_checkpoint() -> void:
	var data: Dictionary = {
		"player_position": player.global_position if player != null else Vector3.ZERO,
		"player_rotation": player.rotation if player != null else Vector3.ZERO,
		"camera_rotation": camera.rotation if camera != null else Vector3.ZERO,
		"player_yaw": player_yaw,
		"inventory_items": inventory_items.duplicate(),
		"stamina": stamina,
		"door_unlocked": door_unlocked,
		"call_running": call_running,
		"callback_done": callback_done,
		"work_intro_done": work_intro_done,
		"phone_picked": phone_picked,
		"window_checked": window_checked,
		"window_jam_attempted": window_jam_attempted
	}
	if survival != null:
		data["mental"] = float(survival.get("mental"))
		data["panic"] = float(survival.get("panic"))
		data["cigarettes"] = int(survival.get("cigarettes"))
	var file := FileAccess.open("user://c13_continue.save", FileAccess.WRITE)
	if file != null:
		file.store_var(data, true)
		file.close()


func _restore_checkpoint() -> void:
	var file := FileAccess.open("user://c13_continue.save", FileAccess.READ)
	if file == null:
		call_deferred("_start_title_and_work_sequence")
		return
	var data: Variant = file.get_var(true)
	file.close()
	if not data is Dictionary:
		call_deferred("_start_title_and_work_sequence")
		return
	if player != null:
		player.global_position = data.get("player_position", player.global_position)
		player.rotation = data.get("player_rotation", player.rotation)
	if camera != null:
		camera.rotation = data.get("camera_rotation", camera.rotation)
	player_yaw = float(data.get("player_yaw", player_yaw))
	inventory_items = data.get("inventory_items", inventory_items)
	stamina = float(data.get("stamina", stamina))
	for key in ["door_unlocked", "call_running", "callback_done", "work_intro_done", "phone_picked", "window_checked", "window_jam_attempted"]:
		if data.has(key):
			set(key, data[key])
	if survival != null:
		survival.set("mental", float(data.get("mental", survival.get("mental"))))
		survival.set("panic", float(data.get("panic", survival.get("panic"))))
		survival.set("cigarettes", int(data.get("cigarettes", survival.get("cigarettes"))))
		if survival.has_method("_emit_state"):
			survival.call("_emit_state")
	game_state = "free"
	player_can_move = true
	story_intro_active = false
	narration_typing = false
	if title_card != null:
		title_card.visible = false
	_hide_subtitle()
	_set_prompt("ĐÃ TIẾP TỤC TỪ VỊ TRÍ TRƯỚC ĐÓ")
	_refresh_inventory_ui()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
