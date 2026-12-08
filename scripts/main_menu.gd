extends Node3D

const MODEL_DOOR: String = "res://assets/models/low-poly_door.glb"
const MODEL_NOTICE: String = "res://assets/models/lowpoly_notice_board.glb"
const MODEL_LIGHT: String = "res://assets/models/ceiling_fluorescent_light.glb"
const MODEL_CCTV: String = "res://assets/models/security_cameras_low_polygon__game_ready.glb"
const MODEL_EXTINGUISHER: String = "res://assets/props/fire_extinguisher.glb"
const MODEL_WALL_PLAIN: String = "res://assets/models/modular/Wall_Plain.glb"
const MODEL_WALL_BRICK: String = "res://assets/models/modular/Wall_Brick_Home.glb"
const MODEL_WALL_DOORWAY: String = "res://assets/models/modular/Wall_Doorway.glb"
const MODEL_WALL_WINDOW: String = "res://assets/models/modular/Wall_Window.glb"
const MODEL_PLANT_LARGE: String = "res://assets/models/plant_pot_large.glb"
const MODEL_PLANT_SMALL: String = "res://assets/models/plant_small.glb"

const AUDIO_THEME: String = "res://assets/audio/menu/menu_theme_prototype.wav"
const AUDIO_DARK_DRONE: String = "res://assets/audio/menu/dark_drone.ogg"
const AUDIO_FLUORESCENT: String = "res://assets/audio/menu/fluorescent_rooms.ogg"
const AUDIO_RAIN: String = "res://assets/audio/menu_rain.wav"
const AUDIO_UI_CLICK: String = "res://assets/audio/menu/ui_click.ogg"
const AUDIO_UI_HOVER: String = "res://assets/audio/menu/ui_hover.ogg"
const SETTINGS_PATH: String = "user://canho13_settings.cfg"
const CONTINUE_FLAG_PATH: String = "user://c13_continue.save"
const OPENING_COMPLETE_FLAG_PATH: String = "user://c13_opening_complete.flag"
const CHAPTER_1_UNLOCK_FLAG_PATH: String = "user://c13_chapter_01_unlocked.flag"

const VIEWPORT_SIZE := Vector2(1600.0, 900.0)
const COLOR_RED := Color("#a52d2b")
const COLOR_RED_BRIGHT := Color("#c84a40")
const COLOR_TEXT := Color("#e8e0d6")
const COLOR_MUTED := Color("#b3a69a")

var ui_root: Control
var menu_environment: Environment
var popup_layer: Control
var settings := ConfigFile.new()
var settings_draft: Dictionary = {}
var font_bold: FontFile
var font_semibold: FontFile
var font_regular: FontFile
var current_language: String = "vi"
var menu_button_refs: Dictionary = {}
var presents_label: Label
var footer_label: Label

const UI_TEXT := {
	"vi": {
		"start": "BẮT ĐẦU", "continue": "TIẾP TỤC", "chapters": "CHỌN CHƯƠNG",
		"settings": "CÀI ĐẶT", "credits": "CREDITS", "quit": "THOÁT GAME",
		"settings_title": "CÀI ĐẶT", "language": "NGÔN NGỮ",
		"master": "ÂM LƯỢNG TỔNG", "music": "NHẠC NỀN", "voice": "ÂM LƯỢNG THOẠI",
		"ambience": "ÂM THANH MÔI TRƯỜNG", "rain": "TIẾNG MƯA",
		"fullscreen": "TOÀN MÀN HÌNH", "close": "ĐÓNG",
		"start_status": "BẢN DỰNG ĐANG PHÁT TRIỂN",
		"start_message": "Menu 3D và hệ thống âm thanh đang được hoàn thiện. Phần mở đầu 'Cuộc gọi lúc 1 giờ sáng' sẽ được triển khai theo đúng kịch bản đã thống nhất.\n\nĐây chưa phải bản chơi hoàn chỉnh.",
		"fiction_footer": "TÁC PHẨM HƯ CẤU  •  AN LẠC KHÔNG PHẢI ĐỊA DANH CÓ THẬT"
	},
	"en": {
		"start": "NEW GAME", "continue": "CONTINUE", "chapters": "CHAPTER SELECT",
		"settings": "SETTINGS", "credits": "CREDITS", "quit": "QUIT GAME",
		"settings_title": "SETTINGS", "language": "LANGUAGE",
		"master": "MASTER VOLUME", "music": "MUSIC", "voice": "VOICE VOLUME", "ambience": "AMBIENCE",
		"rain": "RAIN", "fullscreen": "FULLSCREEN", "close": "CLOSE",
		"start_status": "IN DEVELOPMENT",
		"start_message": "The 3D menu and audio system are being prepared. The opening chapter, 'The 1 AM Phone Call', will follow the approved story outline.\n\nThis is not the complete game yet.",
		"fiction_footer": "A WORK OF FICTION  •  AN LAC IS NOT A REAL PLACE"
	}
}

var music_player: AudioStreamPlayer
var drone_player: AudioStreamPlayer
var fluorescent_player: AudioStreamPlayer
var rain_player: AudioStreamPlayer
var ui_click_player: AudioStreamPlayer
var ui_hover_player: AudioStreamPlayer

var flicker_records: Array[Dictionary] = []
var rng := RandomNumberGenerator.new()
var elapsed := 0.0


func _ready() -> void:
	rng.randomize()
	_load_fonts()
	_load_settings()
	_build_environment()
	_build_menu_ui()
	_start_menu_audio()
	_apply_saved_settings()
	ui_root.modulate.a = 0.0
	var intro_tween := create_tween()
	intro_tween.tween_property(ui_root, "modulate:a", 1.0, 1.6).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)


func _process(delta: float) -> void:
	elapsed += delta
	_update_flicker(delta)


func _load_fonts() -> void:
	font_bold = load("res://assets/fonts/BeVietnamPro-Bold.ttf") as FontFile
	font_semibold = load("res://assets/fonts/BeVietnamPro-SemiBold.ttf") as FontFile
	font_regular = load("res://assets/fonts/BeVietnamPro-Regular.ttf") as FontFile


func _load_settings() -> void:
	settings.load(SETTINGS_PATH)
	current_language = str(settings.get_value("ui", "language", "vi"))
	if current_language != "vi" and current_language != "en":
		current_language = "vi"


func _tr(key: String) -> String:
	var table: Dictionary = UI_TEXT.get(current_language, UI_TEXT["vi"])
	return str(table.get(key, key))


func _apply_saved_settings() -> void:
	var master := float(settings.get_value("audio", "master", 0.82))
	AudioServer.set_bus_volume_db(0, linear_to_db(maxf(master, 0.001)))
	_set_player_level(music_player, float(settings.get_value("audio", "music", 0.48)))
	_set_player_level(drone_player, float(settings.get_value("audio", "ambience", 0.20)))
	_set_player_level(fluorescent_player, float(settings.get_value("audio", "ambience", 0.20)) * 0.38)
	_set_player_level(rain_player, float(settings.get_value("audio", "rain", 0.34)))
	_apply_display_settings()
	Engine.max_fps = int(settings.get_value("video", "fps_limit", 60))
	_apply_quality_settings(int(settings.get_value("video", "quality", 1)))
	_apply_menu_brightness(float(settings.get_value("video", "brightness", 1.0)))


func _apply_display_settings() -> void:
	var fullscreen := bool(settings.get_value("display", "fullscreen", false))
	var resolution_index := clampi(int(settings.get_value("display", "resolution_index", 1)), 0, 2)
	var resolutions := [Vector2i(1280, 720), Vector2i(1600, 900), Vector2i(1920, 1080)]
	if fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		var size: Vector2i = resolutions[resolution_index]
		DisplayServer.window_set_size(size)
		var screen_size := DisplayServer.screen_get_size()
		DisplayServer.window_set_position((screen_size - size) / 2.0)


func _apply_quality_settings(quality: int) -> void:
	var viewport := get_viewport()
	var profile := clampi(quality, 0, 2)
	match profile:
		0: viewport.msaa_3d = Viewport.MSAA_DISABLED
		1: viewport.msaa_3d = Viewport.MSAA_2X
		2: viewport.msaa_3d = Viewport.MSAA_4X
	if menu_environment != null:
		menu_environment.glow_enabled = profile >= 1
		menu_environment.glow_intensity = 0.32 if profile == 1 else 0.46


func _apply_menu_brightness(value: float) -> void:
	if menu_environment == null:
		return
	if is_equal_approx(value, 1.0):
		menu_environment.adjustment_enabled = false
	else:
		menu_environment.adjustment_enabled = true
		menu_environment.adjustment_brightness = value


func _set_player_level(player: AudioStreamPlayer, value: float) -> void:
	if player != null:
		player.volume_db = linear_to_db(maxf(value, 0.001))


func _save_setting(section: String, key: String, value: Variant) -> void:
	settings.set_value(section, key, value)
	settings.save(SETTINGS_PATH)


func _build_environment() -> void:
	var world := WorldEnvironment.new()
	var env := Environment.new()
	menu_environment = env
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#070b10")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color("#7d858b")
	env.ambient_light_energy = 0.22
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.fog_enabled = true
	env.fog_light_color = Color("#101a22")
	env.fog_density = 0.012
	env.glow_enabled = true
	env.glow_intensity = 0.42
	env.glow_strength = 0.55
	world.environment = env
	add_child(world)

	var corridor := Node3D.new()
	corridor.name = "AnLacMenuCorridor"
	add_child(corridor)

	# Dark, non-checker wet tile floor. The former black/white checker model is intentionally removed.
	var grout := _make_material(Color("#17191b"), 0.82, 0.0)
	_add_box(corridor, Vector3(4.15, 0.10, 12.7), Vector3(0, -0.12, 0), grout, "FloorBase")
	var tile_colors: Array[Color] = [Color("#303236"), Color("#343538"), Color("#292c30"), Color("#383839")]
	for row in range(6):
		var z_pos := 5.0 - float(row) * 2.0
		for col in range(2):
			var x_pos := -1.0 + float(col) * 2.0
			var tile_material := _make_material(tile_colors[(row * 3 + col * 2) % tile_colors.size()], 0.24, 0.10)
			_add_box(corridor, Vector3(1.985, 0.035, 1.985), Vector3(x_pos, -0.048, z_pos), tile_material, "WetFloorTile_%02d_%02d" % [row, col])

	# Ceiling, skirting and dark corridor structure.
	_add_box(corridor, Vector3(4.18, 0.18, 12.7), Vector3(0, 3.10, 0), _make_material(Color("#111315"), 0.92), "CeilingSlab")
	_add_box(corridor, Vector3(0.10, 0.16, 12.2), Vector3(-1.96, 0.10, 0), _make_material(Color("#211e1c"), 0.88), "LeftSkirting")
	_add_box(corridor, Vector3(0.10, 0.16, 12.2), Vector3(1.96, 0.10, 0), _make_material(Color("#211e1c"), 0.88), "RightSkirting")

	# Modular walls: real supplied MegaKit pieces, darkened but with their original textures preserved.
	for row in range(6):
		var z_pos := 5.0 - float(row) * 2.0
		var left_path := MODEL_WALL_PLAIN
		var right_path := MODEL_WALL_PLAIN
		if row == 0:
			left_path = MODEL_WALL_BRICK
		if row == 2:
			left_path = MODEL_WALL_DOORWAY
		if row == 4:
			right_path = MODEL_WALL_WINDOW
		_add_model(corridor, left_path, Vector3(-2.0, 0.0, z_pos), Vector3.ONE, Vector3(0, PI / 2.0, 0), "LeftWall_%02d" % row, Color("#77716b"))
		_add_model(corridor, right_path, Vector3(2.0, 0.0, z_pos), Vector3.ONE, Vector3(0, -PI / 2.0, 0), "RightWall_%02d" % row, Color("#66696d"))

	# Door 13 and the supplied building props.
	_add_model(corridor, MODEL_DOOR, Vector3(-2.0, 0.0, 1.0), Vector3(0.78, 0.92, 0.92), Vector3(0, PI / 2.0, 0), "ApartmentDoor13", Color("#9a8170"))
	_add_door_number(corridor, Vector3(-1.84, 1.82, 1.0))
	_add_model(corridor, MODEL_NOTICE, Vector3(1.84, 1.48, -1.35), Vector3(0.58, 0.58, 0.58), Vector3(0, -PI / 2.0, 0), "NoticeBoard", Color("#a39a8d"))
	_add_model(corridor, MODEL_CCTV, Vector3(1.82, 2.58, -2.45), Vector3(0.0045, 0.0045, 0.0045), Vector3(0, -PI / 2.0, 0), "SecurityCamera", Color("#777d82"))
	_add_model(corridor, MODEL_EXTINGUISHER, Vector3(1.78, 0.18, -4.1), Vector3.ONE, Vector3(0, -PI / 2.0, 0), "FireExtinguisher", Color("#9b6b61"))
	_add_model(corridor, MODEL_PLANT_LARGE, Vector3(-1.48, 0.0, -3.35), Vector3(0.76, 0.76, 0.76), Vector3.ZERO, "LargeCorridorPlant", Color("#8d947b"))
	_add_model(corridor, MODEL_PLANT_SMALL, Vector3(1.42, 0.0, -5.15), Vector3(0.92, 0.92, 0.92), Vector3.ZERO, "SmallCorridorPlant", Color("#87917b"))

	# Open balcony view at the far end; background blocks are distant low-poly buildings, not a flat picture.
	_add_box(corridor, Vector3(0.16, 3.0, 0.20), Vector3(-1.92, 1.50, -6.25), _make_material(Color("#242628"), 0.88), "BalconyLeftPillar")
	_add_box(corridor, Vector3(0.16, 3.0, 0.20), Vector3(1.92, 1.50, -6.25), _make_material(Color("#242628"), 0.88), "BalconyRightPillar")
	_add_box(corridor, Vector3(3.95, 0.13, 0.14), Vector3(0, 0.72, -6.18), _make_material(Color("#343638"), 0.50, 0.36), "BalconyRailTop")
	for post in range(9):
		var x_post := -1.75 + float(post) * 0.44
		_add_box(corridor, Vector3(0.035, 0.72, 0.045), Vector3(x_post, 0.36, -6.18), _make_material(Color("#282b2e"), 0.48, 0.35), "BalconyRailPost_%02d" % post)
	_add_city_silhouettes(corridor)
	_add_rain_particles(corridor)

	# Restore three clearly visible ceiling fluorescent fixtures using the supplied GLB.
	# Their positions stay near the corridor edges; the title art gets a subtle dark backing
	# so the transparent gaps in the logo are not visually crossed by the lamps.
	_add_fluorescent_fixture(corridor, Vector3(-1.22, 2.955, 1.55), "CeilingFluorescentNearLeft", Color("#f1d5aa"), 0.72, 4.6)
	_add_fluorescent_fixture(corridor, Vector3(1.22, 2.955, -1.85), "CeilingFluorescentMiddleRight", Color("#d8dce0"), 0.54, 4.0)
	_add_fluorescent_fixture(corridor, Vector3(-1.18, 2.955, -5.10), "CeilingFluorescentFarLeft", Color("#b8c9d8"), 0.40, 3.8)
	_add_omni_light(corridor, Vector3(0, 1.5, -6.0), Color("#41627c"), 0.30, 5.5, "RainyBalconyBlueFill")

	var camera := Camera3D.new()
	camera.name = "MenuCamera"
	camera.position = Vector3(0.0, 1.65, 8.15)
	camera.fov = 53.0
	add_child(camera)
	# Node3D look_at() requires the camera to be inside the active scene tree.
	camera.look_at(Vector3(0.0, 1.48, -3.7), Vector3.UP)
	camera.make_current()

	var fill := DirectionalLight3D.new()
	fill.name = "VerySoftNightFill"
	fill.rotation_degrees = Vector3(-35, -25, 0)
	fill.light_color = Color("#81909c")
	fill.light_energy = 0.050
	fill.shadow_enabled = false
	add_child(fill)


func _add_city_silhouettes(parent: Node3D) -> void:
	var building_colors: Array[Color] = [Color("#101820"), Color("#151b20"), Color("#1a2025")]
	for i in range(5):
		var x := -5.2 + float(i) * 2.6
		var height := 4.0 + float((i * 7) % 4) * 1.15
		var _building := _add_box(parent, Vector3(2.25, height, 0.85), Vector3(x, height * 0.5 - 0.5, -10.4 - float(i % 2) * 0.7), _make_material(building_colors[i % building_colors.size()], 0.98), "DistantBuilding_%02d" % i)
		for floor_index in range(3):
			for col in range(2):
				if (i + floor_index + col) % 3 == 0:
					var window_material := StandardMaterial3D.new()
					window_material.albedo_color = Color("#bd8950")
					window_material.emission_enabled = true
					window_material.emission = Color("#bd8950")
					window_material.emission_energy_multiplier = 0.42
					_add_box(parent, Vector3(0.18, 0.25, 0.025), Vector3(x - 0.42 + float(col) * 0.78, 0.1 + float(floor_index) * 0.75, -9.95 - float(i % 2) * 0.7), window_material, "DistantWindow_%02d_%02d_%02d" % [i, floor_index, col])


func _add_rain_particles(parent: Node3D) -> void:
	# CPU particles are used because this project targets Godot's Compatibility renderer.
	var particles := CPUParticles3D.new()
	particles.name = "BalconyRainParticles"
	particles.amount = 110
	particles.lifetime = 1.35
	particles.preprocess = 0.8
	particles.position = Vector3(0.0, 2.2, -6.95)
	particles.visibility_aabb = AABB(Vector3(-4.0, -14.0, -0.5), Vector3(8.0, 20.0, 1.0))
	particles.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	particles.emission_box_extents = Vector3(3.7, 2.7, 0.08)
	particles.direction = Vector3(-0.05, -1.0, -0.02)
	particles.spread = 2.0
	particles.initial_velocity_min = 8.0
	particles.initial_velocity_max = 12.0
	particles.gravity = Vector3(0.0, -1.0, 0.0)
	particles.color = Color(0.52, 0.66, 0.76, 0.35)
	var drop := BoxMesh.new()
	drop.size = Vector3(0.006, 0.15, 0.006)
	var drop_material := StandardMaterial3D.new()
	drop_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	drop_material.albedo_color = Color(0.42, 0.58, 0.70, 0.34)
	drop_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	drop.material = drop_material
	particles.mesh = drop
	parent.add_child(particles)
	particles.emitting = true


func _make_material(color: Color, roughness: float = 0.88, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	material.specular_mode = BaseMaterial3D.SPECULAR_SCHLICK_GGX
	return material


func _add_box(parent: Node3D, box_size: Vector3, box_position: Vector3, material: Material, node_name: String) -> MeshInstance3D:
	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = node_name
	var box := BoxMesh.new()
	box.size = box_size
	mesh_instance.mesh = box
	mesh_instance.material_override = material
	mesh_instance.position = box_position
	parent.add_child(mesh_instance)
	return mesh_instance


func _add_model(parent: Node3D, path: String, model_position: Vector3, model_scale: Vector3, model_rotation: Vector3, node_name: String, tint: Color = Color.WHITE) -> Node3D:
	if not ResourceLoader.exists(path):
		push_warning("Missing menu model: " + path)
		return Node3D.new()
	var packed := load(path) as PackedScene
	if packed == null:
		push_warning("Could not load menu model: " + path)
		return Node3D.new()
	var instance := packed.instantiate() as Node3D
	if instance == null:
		push_warning("Model root is not Node3D: " + path)
		return Node3D.new()
	instance.name = node_name
	instance.position = model_position
	instance.scale = model_scale
	instance.rotation = model_rotation
	parent.add_child(instance)
	if tint != Color.WHITE:
		_tint_model_materials(instance, tint)
	return instance


func _tint_model_materials(root: Node, tint: Color) -> void:
	var mesh_nodes := root.find_children("*", "MeshInstance3D", true, false)
	if root is MeshInstance3D:
		mesh_nodes.append(root)
	for node in mesh_nodes:
		var mesh_instance := node as MeshInstance3D
		if mesh_instance == null or mesh_instance.mesh == null:
			continue
		for surface in range(mesh_instance.mesh.get_surface_count()):
			var source_material := mesh_instance.get_active_material(surface)
			if source_material is StandardMaterial3D:
				var clone := (source_material as StandardMaterial3D).duplicate() as StandardMaterial3D
				clone.albedo_color = clone.albedo_color * tint
				clone.roughness = maxf(clone.roughness, 0.78)
				mesh_instance.set_surface_override_material(surface, clone)


func _add_door_number(parent: Node3D, plaque_position: Vector3) -> void:
	var plaque_material := _make_material(Color("#806b4f"), 0.72, 0.18)
	var plaque := _add_box(parent, Vector3(0.30, 0.18, 0.025), plaque_position, plaque_material, "Apartment13Plaque")
	plaque.rotation.y = PI / 2.0
	var number := Label3D.new()
	number.name = "DoorNumber13"
	number.text = "13"
	number.font_size = 64
	number.pixel_size = 0.0018
	number.modulate = Color("#211912")
	number.position = plaque_position + Vector3(0.016, 0.0, 0.0)
	number.rotation.y = PI / 2.0
	parent.add_child(number)


func _add_fluorescent_fixture(parent: Node3D, fixture_position: Vector3, node_name: String, light_color: Color, energy: float, distance: float) -> void:
	# Keep the downloaded fluorescent model, and add a small emissive diffuser so it reads
	# clearly in Godot's Compatibility renderer even when the source material is subdued.
	var fixture := _add_model(parent, MODEL_LIGHT, fixture_position, Vector3(0.0085, 0.0085, 0.0085), Vector3(0.0, 0.0, PI / 2.0), node_name, Color("#d1c7ae"))
	fixture.name = node_name
	var casing := MeshInstance3D.new()
	casing.name = node_name + "_Casing"
	var casing_mesh := BoxMesh.new()
	casing_mesh.size = Vector3(0.68, 0.055, 0.20)
	casing.mesh = casing_mesh
	casing.material_override = _make_material(Color("#343332"), 0.72, 0.12)
	casing.position = fixture_position + Vector3(0.0, -0.035, 0.0)
	parent.add_child(casing)
	var diffuser := MeshInstance3D.new()
	diffuser.name = node_name + "_Diffuser"
	var diffuser_mesh := BoxMesh.new()
	diffuser_mesh.size = Vector3(0.54, 0.018, 0.125)
	diffuser.mesh = diffuser_mesh
	var diffuser_material := StandardMaterial3D.new()
	diffuser_material.albedo_color = light_color.lightened(0.10)
	diffuser_material.roughness = 0.45
	diffuser_material.emission_enabled = true
	diffuser_material.emission = light_color
	diffuser_material.emission_energy_multiplier = 1.25
	diffuser.material_override = diffuser_material
	diffuser.position = fixture_position + Vector3(0.0, -0.073, 0.0)
	parent.add_child(diffuser)
	_add_flicker_light(parent, fixture_position + Vector3(0.0, -0.18, 0.0), light_color, energy, distance, node_name + "_Glow", true)


func _add_flicker_light(parent: Node3D, light_position: Vector3, color: Color, energy: float, distance: float, node_name: String, cast_shadows: bool = false) -> void:
	var light := OmniLight3D.new()
	light.name = node_name
	light.position = light_position
	light.light_color = color
	light.light_energy = energy
	light.omni_range = distance
	light.shadow_enabled = cast_shadows
	parent.add_child(light)
	flicker_records.append({"light": light, "base": energy, "target": energy, "timer": rng.randf_range(0.15, 1.0), "phase": rng.randf_range(0.0, TAU)})


func _add_omni_light(parent: Node3D, light_position: Vector3, color: Color, energy: float, distance: float, node_name: String) -> void:
	var light := OmniLight3D.new()
	light.name = node_name
	light.position = light_position
	light.light_color = color
	light.light_energy = energy
	light.omni_range = distance
	light.shadow_enabled = false
	parent.add_child(light)


func _update_flicker(delta: float) -> void:
	for record in flicker_records:
		var light := record.get("light") as OmniLight3D
		if light == null or not is_instance_valid(light):
			continue
		var timer := float(record.get("timer", 0.3)) - delta
		if timer <= 0.0:
			var base := float(record.get("base", 1.0))
			var roll := rng.randf()
			var target := base * rng.randf_range(0.91, 1.04)
			if roll < 0.09:
				target = base * rng.randf_range(0.12, 0.36)
			elif roll < 0.24:
				target = base * rng.randf_range(0.68, 0.84)
			record["target"] = target
			timer = rng.randf_range(0.06, 0.18) if roll < 0.24 else rng.randf_range(0.35, 1.25)
		light.light_energy = lerpf(light.light_energy, float(record.get("target", 1.0)), minf(1.0, delta * 13.0))
		record["timer"] = timer


func _load_loop(path: String) -> AudioStream:
	if not ResourceLoader.exists(path):
		push_warning("Missing audio: " + path)
		return null
	var stream := load(path) as AudioStream
	if stream is AudioStreamWAV:
		var wav := stream as AudioStreamWAV
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
		wav.loop_begin = 0
		var bytes_per_sample := 1 if wav.format == AudioStreamWAV.FORMAT_8_BITS else 2
		var channel_count := 2 if wav.stereo else 1
		wav.loop_end = floori(float(wav.data.size()) / float(bytes_per_sample * channel_count))
	elif stream is AudioStreamOggVorbis:
		(stream as AudioStreamOggVorbis).loop = true
	return stream


func _make_audio_player(node_name: String, path: String, default_level: float) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.name = node_name
	player.stream = _load_loop(path)
	player.volume_db = linear_to_db(maxf(default_level, 0.001))
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(player)
	if player.stream != null:
		player.play()
	return player


func _start_menu_audio() -> void:
	music_player = _make_audio_player("OriginalMenuTheme", AUDIO_THEME, 0.48)
	drone_player = _make_audio_player("DarkDroneAmbience", AUDIO_DARK_DRONE, 0.20)
	fluorescent_player = _make_audio_player("FluorescentRoomAmbience", AUDIO_FLUORESCENT, 0.07)
	rain_player = _make_audio_player("RainAmbience", AUDIO_RAIN, 0.34)
	ui_click_player = AudioStreamPlayer.new()
	ui_click_player.name = "UIClick"
	ui_click_player.stream = load(AUDIO_UI_CLICK) if ResourceLoader.exists(AUDIO_UI_CLICK) else null
	ui_click_player.volume_db = -9.0
	add_child(ui_click_player)
	ui_hover_player = AudioStreamPlayer.new()
	ui_hover_player.name = "UIHover"
	ui_hover_player.stream = load(AUDIO_UI_HOVER) if ResourceLoader.exists(AUDIO_UI_HOVER) else null
	ui_hover_player.volume_db = -17.0
	add_child(ui_hover_player)


func _play_ui_click() -> void:
	if ui_click_player != null and ui_click_player.stream != null:
		ui_click_player.play()


func _play_ui_hover() -> void:
	if ui_hover_player != null and ui_hover_player.stream != null:
		ui_hover_player.play()


func _build_menu_ui() -> void:
	var layer := CanvasLayer.new()
	layer.name = "MenuUI"
	add_child(layer)
	ui_root = Control.new()
	ui_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(ui_root)

	var vignette := ColorRect.new()
	vignette.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	vignette.color = Color(0.0, 0.0, 0.0, 0.20)
	vignette.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_root.add_child(vignette)

	var viewport_size: Vector2 = get_viewport().get_visible_rect().size
	var ui_scale: float = minf(viewport_size.x / VIEWPORT_SIZE.x, viewport_size.y / VIEWPORT_SIZE.y)
	ui_scale = clampf(ui_scale, 0.72, 1.25)
	var center_x: float = viewport_size.x * 0.5

	var hit_emblem := TextureRect.new()
	hit_emblem.name = "HITCreatorMark"
	hit_emblem.texture = load("res://assets/branding/hit_h_emblem_transparent.png") as Texture2D
	hit_emblem.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	hit_emblem.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	hit_emblem.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	hit_emblem.position = Vector2(center_x - 25.0 * ui_scale, 8.0 * ui_scale)
	hit_emblem.size = Vector2(50.0, 64.0) * ui_scale
	hit_emblem.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_root.add_child(hit_emblem)

	presents_label = Label.new()
	presents_label.name = "HitPresents"
	presents_label.text = "H I T   M A S T E R"
	presents_label.position = Vector2(center_x - 150.0 * ui_scale, 76.0 * ui_scale)
	presents_label.size = Vector2(300.0, 22.0) * ui_scale
	presents_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	presents_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	presents_label.add_theme_font_size_override("font_size", int(12.0 * ui_scale))
	presents_label.add_theme_color_override("font_color", Color("#d0c4b7"))
	if font_semibold != null:
		presents_label.add_theme_font_override("font", font_semibold)
	ui_root.add_child(presents_label)

	# Use the original approved title lockup artwork with its building backdrop and complete lettering.
	# Only the old HIT PRESENTS header was cropped from the source; HIT MASTER is rendered above it.
	# This is intentionally an opaque artwork panel: corridor geometry/lights can no longer show
	# through the distressed letters and create the false horizontal-cut appearance.
	var title_art := TextureRect.new()
	title_art.name = "ApprovedCanHo13TitleArtwork"
	title_art.texture = load("res://assets/branding/canho13_title_master_lockup.png") as Texture2D
	title_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	title_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	title_art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	title_art.position = Vector2(center_x - 370.0 * ui_scale, 137.0 * ui_scale)
	title_art.size = Vector2(740.0, 326.4) * ui_scale
	title_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_root.add_child(title_art)

	var panel := PanelContainer.new()
	panel.name = "CenteredMenuPanel"
	# Slightly more compact menu; keep the approved logo artwork completely unobstructed.
	panel.position = Vector2(center_x - 180.0 * ui_scale, 478.0 * ui_scale)
	# Six 40 px buttons + five 5 px gaps + 24 px vertical margins = 289 px.
	panel.size = Vector2(360.0, 296.0) * ui_scale
	panel.add_theme_stylebox_override("panel", _menu_panel_style())
	ui_root.add_child(panel)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 13)
	margin.add_theme_constant_override("margin_right", 13)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_bottom", 12)
	panel.add_child(margin)
	var menu_buttons := VBoxContainer.new()
	menu_buttons.add_theme_constant_override("separation", 5)
	margin.add_child(menu_buttons)
	menu_button_refs.clear()
	_add_menu_button(menu_buttons, "start", _on_start_pressed, true)
	_add_menu_button(menu_buttons, "continue", _on_continue_pressed, false, false)
	_add_menu_button(menu_buttons, "chapters", _open_chapter_select, false, false)
	_add_menu_button(menu_buttons, "settings", _open_settings, false)
	_add_menu_button(menu_buttons, "credits", _open_credits, false)
	_add_menu_button(menu_buttons, "quit", _on_quit_pressed, false)
	_refresh_continue_button_state()

	footer_label = Label.new()
	footer_label.text = _tr("fiction_footer")
	footer_label.position = Vector2(center_x - 360.0 * ui_scale, 855.0 * ui_scale)
	footer_label.size = Vector2(720.0, 22.0) * ui_scale
	footer_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer_label.add_theme_font_size_override("font_size", int(10.0 * ui_scale))
	footer_label.add_theme_color_override("font_color", Color("#978a7d"))
	if font_regular != null:
		footer_label.add_theme_font_override("font", font_regular)
	ui_root.add_child(footer_label)

	popup_layer = Control.new()
	popup_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	popup_layer.visible = false
	ui_root.add_child(popup_layer)


func _refresh_menu_texts() -> void:
	for key in menu_button_refs.keys():
		var button := menu_button_refs[key] as Button
		if button != null:
			button.text = _tr(str(key))
	if footer_label != null:
		footer_label.text = _tr("fiction_footer")


func _create_title_label(text_value: String, font_size: int, color: Color, font: Font) -> Label:
	var label := Label.new()
	label.text = text_value
	label.custom_minimum_size = Vector2(0, 78)
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.86))
	label.add_theme_constant_override("outline_size", 3)
	if font != null:
		label.add_theme_font_override("font", font)
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	return label


func _menu_panel_style() -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.020, 0.018, 0.017, 0.76)
	style.border_color = Color(0.42, 0.31, 0.25, 0.58)
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	style.shadow_color = Color(0, 0, 0, 0.60)
	style.shadow_size = 20
	style.shadow_offset = Vector2(0, 8)
	return style


func _add_menu_button(parent: VBoxContainer, translation_key: String, callback: Callable, primary: bool, disabled: bool = false) -> Button:
	var button := Button.new()
	button.text = _tr(translation_key)
	menu_button_refs[translation_key] = button
	button.custom_minimum_size = Vector2(0, 40)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.disabled = disabled
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 15 if primary else 14)
	if font_semibold != null:
		button.add_theme_font_override("font", font_semibold)
	button.add_theme_color_override("font_color", COLOR_TEXT if not disabled else Color("#77716b"))
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	button.add_theme_color_override("font_pressed_color", Color.WHITE)
	button.add_theme_stylebox_override("normal", _button_style(primary, false, disabled))
	button.add_theme_stylebox_override("hover", _button_style(primary, true, disabled))
	button.add_theme_stylebox_override("pressed", _button_style(primary, true, disabled))
	button.add_theme_stylebox_override("disabled", _button_style(false, false, true))
	if not disabled:
		button.mouse_entered.connect(_play_ui_hover)
		button.pressed.connect(_play_ui_click)
		button.pressed.connect(callback)
	parent.add_child(button)
	return button


func _button_style(primary: bool, hover: bool, disabled: bool = false) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.14, 0.035, 0.030, 0.82) if primary else Color(0.045, 0.043, 0.041, 0.70)
	if hover:
		style.bg_color = Color(0.35, 0.065, 0.055, 0.94) if primary else Color(0.16, 0.085, 0.070, 0.88)
	if disabled:
		style.bg_color = Color(0.025, 0.025, 0.025, 0.40)
	style.border_color = Color("#bd4b3e") if primary else Color(0.55, 0.46, 0.37, 0.58)
	style.set_border_width_all(2 if primary or hover else 1)
	style.set_corner_radius_all(3)
	if primary or hover:
		style.shadow_color = Color(0.55, 0.07, 0.04, 0.34)
		style.shadow_size = 8 if hover else 4
	style.content_margin_left = 18.0
	style.content_margin_right = 18.0
	return style


func _show_popup(title_text: String, size: Vector2 = Vector2(680, 560)) -> VBoxContainer:
	for child in popup_layer.get_children():
		child.queue_free()
	popup_layer.visible = true
	var dim := ColorRect.new()
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0.0, 0.0, 0.0, 0.82)
	popup_layer.add_child(dim)
	var panel := PanelContainer.new()
	panel.position = (VIEWPORT_SIZE - size) * 0.5
	panel.size = size
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#171717")
	panel_style.border_color = Color("#70403a")
	panel_style.set_border_width_all(1)
	panel_style.set_corner_radius_all(4)
	panel.add_theme_stylebox_override("panel", panel_style)
	popup_layer.add_child(panel)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 26)
	margin.add_theme_constant_override("margin_bottom", 24)
	panel.add_child(margin)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 14)
	margin.add_child(box)
	_add_ui_label(box, title_text, Vector2.ZERO, Vector2(size.x - 60, 52), 26, COLOR_TEXT, font_bold)
	var divider := ColorRect.new()
	divider.custom_minimum_size = Vector2(0, 1)
	divider.color = Color("#713d37")
	box.add_child(divider)
	return box


func _close_popup() -> void:
	popup_layer.visible = false
	for child in popup_layer.get_children():
		child.queue_free()


func _add_close_button(parent: VBoxContainer) -> void:
	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	parent.add_child(spacer)
	var close := Button.new()
	close.text = _tr("close")
	close.custom_minimum_size = Vector2(150, 44)
	close.add_theme_font_size_override("font_size", 15)
	close.add_theme_color_override("font_color", COLOR_TEXT)
	close.add_theme_stylebox_override("normal", _button_style(false, false))
	close.mouse_entered.connect(_play_ui_hover)
	close.pressed.connect(_play_ui_click)
	close.pressed.connect(_close_popup)
	parent.add_child(close)


func _open_settings() -> void:
	settings_draft = _read_settings_draft()
	_build_settings_popup()


func _build_settings_popup() -> void:
	var box := _show_popup(_tr("settings_title"), Vector2(720, 760))
	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.custom_minimum_size = Vector2(0, 535)
	box.add_child(scroll)
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 9)
	scroll.add_child(column)
	_add_menu_setting_slider(column, _tr("master"), "master", 0.0, 1.0, 0.01)
	_add_menu_setting_slider(column, _tr("music"), "music", 0.0, 1.0, 0.01)
	_add_menu_setting_slider(column, _tr("voice"), "voice", 0.0, 1.0, 0.01)
	_add_menu_setting_slider(column, _tr("ambience"), "ambience", 0.0, 1.0, 0.01)
	_add_menu_setting_slider(column, _tr("rain"), "rain", 0.0, 1.0, 0.01)
	_add_menu_setting_slider(column, "ĐỘ SÁNG", "brightness", 0.65, 1.25, 0.01)
	_add_menu_setting_slider(column, "ĐỘ NHẠY CHUỘT", "sensitivity", 0.0005, 0.0040, 0.0001)
	_add_menu_setting_option(column, "GIỚI HẠN FPS", "fps", ["30", "60", "90", "120", "144", "Không giới hạn"], _fps_option_index(int(settings_draft["fps"])))
	_add_menu_setting_option(column, "ĐỘ PHÂN GIẢI", "resolution", ["1280 × 720", "1600 × 900", "1920 × 1080"], int(settings_draft["resolution_index"]))
	_add_menu_setting_option(column, "CHẤT LƯỢNG ĐỒ HỌA", "quality", ["Low", "Medium", "High"], int(settings_draft["quality"]))
	_add_menu_setting_option(column, _tr("language"), "language", ["Tiếng Việt", "English"], 0 if str(settings_draft["language"]) == "vi" else 1)
	var fullscreen := CheckBox.new()
	fullscreen.text = _tr("fullscreen")
	fullscreen.button_pressed = bool(settings_draft["fullscreen"])
	fullscreen.add_theme_color_override("font_color", COLOR_TEXT)
	fullscreen.toggled.connect(func(value: bool): settings_draft["fullscreen"] = value)
	column.add_child(fullscreen)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 10)
	box.add_child(actions)
	var apply_button := _make_settings_action("ÁP DỤNG", func():
		_apply_menu_settings(settings_draft)
		settings_draft.clear()
		_close_popup()
	)
	actions.add_child(apply_button)
	actions.add_child(_make_settings_action("KHÔI PHỤC MẶC ĐỊNH", func():
		settings_draft = _default_menu_settings()
		_build_settings_popup()
	))
	actions.add_child(_make_settings_action("HỦY", func():
		settings_draft.clear()
		_close_popup()
	))


func _default_menu_settings() -> Dictionary:
	return {"master": 0.82, "music": 0.48, "voice": 1.0, "ambience": 0.20, "rain": 0.34, "brightness": 1.0, "sensitivity": 0.0018, "fps": 60, "resolution_index": 1, "quality": 1, "fullscreen": false, "language": "vi"}


func _read_settings_draft() -> Dictionary:
	return {
		"master": float(settings.get_value("audio", "master", 0.82)),
		"music": float(settings.get_value("audio", "music", 0.48)),
		"voice": float(settings.get_value("audio", "voice", 1.0)),
		"ambience": float(settings.get_value("audio", "ambience", 0.20)),
		"rain": float(settings.get_value("audio", "rain", 0.34)),
		"brightness": float(settings.get_value("video", "brightness", 1.0)),
		"sensitivity": float(settings.get_value("controls", "mouse_sensitivity", 0.0018)),
		"fps": int(settings.get_value("video", "fps_limit", 60)),
		"resolution_index": int(settings.get_value("display", "resolution_index", 1)),
		"quality": int(settings.get_value("video", "quality", 1)),
		"fullscreen": bool(settings.get_value("display", "fullscreen", false)),
		"language": current_language
	}


func _fps_option_index(value: int) -> int:
	match value:
		30: return 0
		60: return 1
		90: return 2
		120: return 3
		144: return 4
		_: return 5


func _add_menu_setting_slider(parent: Control, title_text: String, key: String, minimum: float, maximum: float, step: float) -> void:
	var row := VBoxContainer.new()
	row.add_theme_constant_override("separation", 2)
	parent.add_child(row)
	var header := HBoxContainer.new()
	row.add_child(header)
	var label := Label.new()
	label.text = title_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", 13)
	label.add_theme_color_override("font_color", COLOR_MUTED)
	if font_semibold != null: label.add_theme_font_override("font", font_semibold)
	header.add_child(label)
	var number := Label.new()
	number.custom_minimum_size.x = 86
	number.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	number.add_theme_font_size_override("font_size", 13)
	number.add_theme_color_override("font_color", COLOR_TEXT)
	if font_regular != null: number.add_theme_font_override("font", font_regular)
	header.add_child(number)
	var slider := HSlider.new()
	slider.min_value = minimum
	slider.max_value = maximum
	slider.step = step
	slider.value = float(settings_draft[key])
	slider.custom_minimum_size = Vector2(0, 22)
	var update_number := func(value: float) -> String:
		if key in ["master", "music", "voice", "ambience", "rain"]: return "%d%%" % roundi(value * 100.0)
		if key == "sensitivity": return "%.4f" % value
		return "%.2f" % value
	number.text = update_number.call(slider.value)
	slider.value_changed.connect(func(value: float):
		settings_draft[key] = value
		number.text = update_number.call(value)
	)
	row.add_child(slider)


func _add_menu_setting_option(parent: Control, title_text: String, key: String, choices: Array, selected: int) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	parent.add_child(row)
	var label := Label.new()
	label.text = title_text
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.add_theme_font_size_override("font_size", 13)
	label.add_theme_color_override("font_color", COLOR_MUTED)
	if font_semibold != null: label.add_theme_font_override("font", font_semibold)
	row.add_child(label)
	var option := OptionButton.new()
	option.custom_minimum_size = Vector2(250, 36)
	for choice in choices: option.add_item(str(choice))
	option.select(clampi(selected, 0, choices.size() - 1))
	option.add_theme_font_size_override("font_size", 13)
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


func _make_settings_action(caption: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(0, 42)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 13)
	button.add_theme_color_override("font_color", COLOR_TEXT)
	button.add_theme_stylebox_override("normal", _button_style(false, false))
	button.add_theme_stylebox_override("hover", _button_style(false, true))
	button.pressed.connect(_play_ui_click)
	button.pressed.connect(callback)
	return button


func _apply_menu_settings(values: Dictionary) -> void:
	settings.set_value("audio", "master", float(values["master"]))
	settings.set_value("audio", "music", float(values["music"]))
	settings.set_value("audio", "voice", float(values["voice"]))
	settings.set_value("audio", "ambience", float(values["ambience"]))
	settings.set_value("audio", "rain", float(values["rain"]))
	settings.set_value("video", "brightness", float(values["brightness"]))
	settings.set_value("video", "fps_limit", int(values["fps"]))
	settings.set_value("video", "quality", int(values["quality"]))
	settings.set_value("controls", "mouse_sensitivity", float(values["sensitivity"]))
	settings.set_value("display", "resolution_index", int(values["resolution_index"]))
	settings.set_value("display", "fullscreen", bool(values["fullscreen"]))
	settings.set_value("ui", "language", str(values["language"]))
	settings.save(SETTINGS_PATH)
	current_language = str(values["language"])
	_refresh_menu_texts()
	_apply_saved_settings()



func _open_credits() -> void:
	# Credits uses a dedicated scroll area so the creator info, acknowledgements,
	# fiction notice, and support QR remain readable without making the popup oversized.
	var box := _show_popup(_tr("credits"), Vector2(900, 690))
	var scroll := ScrollContainer.new()
	scroll.name = "CreditsScroll"
	scroll.custom_minimum_size = Vector2(0, 485)
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	box.add_child(scroll)

	var content := VBoxContainer.new()
	content.name = "CreditsScrollableContent"
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 16)
	scroll.add_child(content)

	# Creator identity block.
	var identity := HBoxContainer.new()
	identity.add_theme_constant_override("separation", 22)
	content.add_child(identity)
	var identity_images := VBoxContainer.new()
	identity_images.add_theme_constant_override("separation", 8)
	identity.add_child(identity_images)
	var brand_logo := TextureRect.new()
	brand_logo.custom_minimum_size = Vector2(112, 112)
	brand_logo.texture = load("res://assets/branding/hit_creator_emblem_credits_only.jpg") as Texture2D
	brand_logo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	brand_logo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	brand_logo.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	identity_images.add_child(brand_logo)
	var portrait := TextureRect.new()
	portrait.custom_minimum_size = Vector2(150, 150)
	portrait.texture = load("res://assets/branding/hit_profile.jpg") as Texture2D
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	portrait.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	identity_images.add_child(portrait)

	var identity_text := VBoxContainer.new()
	identity_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	identity_text.add_theme_constant_override("separation", 7)
	identity.add_child(identity_text)
	_add_credit_heading(identity_text, "HIT")
	_add_credit_body(identity_text, "CREATOR & CREATIVE DIRECTOR")
	_add_credit_heading(identity_text, "STORY CONCEPT")
	_add_credit_body(identity_text, "HIT & TRANG")
	_add_credit_heading(identity_text, "CONTACT")
	_add_credit_body(identity_text, "hitohmatm@gmail.com")

	_add_credit_divider(content)
	_add_credit_heading(content, "THANK YOU FOR PLAYING" if current_language == "en" else "CẢM ƠN BẠN ĐÃ TRẢI NGHIỆM GAME")
	var thank_you := Label.new()
	if current_language == "en":
		thank_you.text = "Thank you for spending your time with CĂN HỘ 13 – ĐÊM TRỞ VỀ. Your support means a lot to our small development team. If you enjoyed the experience and would like to encourage us to continue creating the next part, you can support the team by scanning the QR code below. Every contribution, no matter the amount, is sincerely appreciated. Thank you for helping HIT & TRANG keep making games."
	else:
		thank_you.text = "Cảm ơn bạn đã dành thời gian trải nghiệm CĂN HỘ 13 – ĐÊM TRỞ VỀ. Sự ủng hộ của bạn là nguồn động lực rất lớn đối với nhóm phát triển. Nếu bạn yêu thích trò chơi và muốn tiếp thêm động lực để chúng mình tiếp tục thực hiện phần tiếp theo, bạn có thể donate ủng hộ team bằng cách quét mã QR bên dưới. Mọi sự ủng hộ, dù lớn hay nhỏ, đều vô cùng đáng quý. Cảm ơn bạn đã đồng hành cùng HIT & TRANG."
	thank_you.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	thank_you.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	thank_you.custom_minimum_size = Vector2(0, 112)
	thank_you.add_theme_font_size_override("font_size", 15)
	thank_you.add_theme_color_override("font_color", COLOR_TEXT)
	if font_regular != null:
		thank_you.add_theme_font_override("font", font_regular)
	content.add_child(thank_you)

	var donate_heading := Label.new()
	donate_heading.text = "SCAN TO SUPPORT THE TEAM" if current_language == "en" else "QUÉT MÃ QR ĐỂ ỦNG HỘ TEAM"
	donate_heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	donate_heading.add_theme_font_size_override("font_size", 16)
	donate_heading.add_theme_color_override("font_color", Color("#d7b9a6"))
	if font_semibold != null:
		donate_heading.add_theme_font_override("font", font_semibold)
	content.add_child(donate_heading)

	var qr := TextureRect.new()
	qr.name = "SupportQRCode"
	qr.texture = load("res://assets/branding/donate_qr_hit.jpg") as Texture2D
	qr.custom_minimum_size = Vector2(250, 237)
	qr.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	qr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	qr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	# Keep the original supplied QR artwork; do not crop or recolor it.
	qr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	content.add_child(qr)

	var qr_caption := Label.new()
	qr_caption.text = "THANK YOU FOR YOUR SUPPORT" if current_language == "en" else "CẢM ƠN BẠN ĐÃ ỦNG HỘ"
	qr_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	qr_caption.add_theme_font_size_override("font_size", 13)
	qr_caption.add_theme_color_override("font_color", COLOR_MUTED)
	content.add_child(qr_caption)

	_add_credit_divider(content)
	_add_credit_heading(content, "FICTION DISCLAIMER")
	var disclaimer := Label.new()
	disclaimer.text = "This game is a work of fiction. All characters, names, locations, organizations, events, and situations depicted in this game are fictional or used fictitiously. Any resemblance to actual persons, living or dead, or real events and places is purely coincidental. This game is created for entertainment purposes only."
	if current_language == "vi":
		disclaimer.text = "Trò chơi này là tác phẩm hư cấu. Tất cả nhân vật, tên gọi, địa điểm, tổ chức, sự kiện và tình huống xuất hiện trong game đều do hư cấu hoặc được sử dụng theo hình thức hư cấu. Mọi sự trùng hợp với cá nhân có thật, dù còn sống hay đã mất, hoặc sự kiện và địa điểm có thật đều hoàn toàn ngẫu nhiên. Trò chơi được tạo ra chỉ nhằm mục đích giải trí."
	disclaimer.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	disclaimer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	disclaimer.custom_minimum_size = Vector2(0, 100)
	disclaimer.add_theme_font_size_override("font_size", 12)
	disclaimer.add_theme_color_override("font_color", COLOR_MUTED)
	content.add_child(disclaimer)

	var attribution := Label.new()
	attribution.text = "Asset attributions and third-party licenses are documented in docs/ASSET_ATTRIBUTION.md."
	attribution.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	attribution.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	attribution.add_theme_font_size_override("font_size", 11)
	attribution.add_theme_color_override("font_color", Color("#8d867d"))
	content.add_child(attribution)

	# Fixed close button remains visible while the credits content scrolls.
	var close := Button.new()
	close.text = _tr("close")
	close.custom_minimum_size = Vector2(150, 40)
	close.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close.add_theme_font_size_override("font_size", 14)
	close.add_theme_color_override("font_color", COLOR_TEXT)
	close.add_theme_stylebox_override("normal", _button_style(false, false))
	close.add_theme_stylebox_override("hover", _button_style(false, true))
	close.mouse_entered.connect(_play_ui_hover)
	close.pressed.connect(_play_ui_click)
	close.pressed.connect(_close_popup)
	box.add_child(close)


func _add_credit_heading(parent: Control, text_value: String) -> void:
	var label := Label.new()
	label.text = text_value
	label.add_theme_font_size_override("font_size", 15)
	label.add_theme_color_override("font_color", Color("#d7b9a6"))
	if font_semibold != null:
		label.add_theme_font_override("font", font_semibold)
	parent.add_child(label)


func _add_credit_body(parent: Control, text_value: String) -> void:
	var label := Label.new()
	label.text = text_value
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", 14)
	label.add_theme_color_override("font_color", COLOR_TEXT)
	if font_regular != null:
		label.add_theme_font_override("font", font_regular)
	parent.add_child(label)


func _add_credit_divider(parent: Control) -> void:
	var line := ColorRect.new()
	line.custom_minimum_size = Vector2(0, 1)
	line.color = Color("#713d37")
	parent.add_child(line)


func _refresh_continue_button_state() -> void:
	var continue_button := menu_button_refs.get("continue") as Button
	if continue_button == null:
		return
	# Keep the action available even on a first launch: without a save, Continue
	# starts the opening scene instead of appearing dead/disabled.
	continue_button.disabled = false
	continue_button.add_theme_color_override("font_color", COLOR_TEXT)
	continue_button.add_theme_stylebox_override("normal", _button_style(false, false, false))
	continue_button.add_theme_stylebox_override("hover", _button_style(false, true, false))
	continue_button.add_theme_stylebox_override("pressed", _button_style(false, true, false))
	continue_button.add_theme_stylebox_override("disabled", _button_style(false, false, true))


func _open_chapter_select() -> void:
	if popup_layer == null:
		return
	for child in popup_layer.get_children():
		child.queue_free()
	popup_layer.visible = true
	popup_layer.mouse_filter = Control.MOUSE_FILTER_STOP

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.0, 0.0, 0.0, 0.82)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	popup_layer.add_child(shade)

	var panel := PanelContainer.new()
	panel.name = "ChapterSelectPanel"
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.position = Vector2(-300.0, -245.0)
	panel.size = Vector2(600.0, 490.0)
	panel.add_theme_stylebox_override("panel", _menu_panel_style())
	popup_layer.add_child(panel)

	var margin := MarginContainer.new()
	for side in ["margin_left", "margin_right", "margin_top", "margin_bottom"]:
		margin.add_theme_constant_override(side, 22)
	panel.add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	margin.add_child(content)

	var heading := Label.new()
	heading.text = "CHỌN GIAI ĐOẠN"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 23)
	heading.add_theme_color_override("font_color", COLOR_TEXT)
	if font_semibold != null:
		heading.add_theme_font_override("font", font_semibold)
	content.add_child(heading)

	var hint := Label.new()
	hint.text = "Tiến trình đã mở khóa được lưu trên máy này."
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_size_override("font_size", 13)
	hint.add_theme_color_override("font_color", Color("#b7aaa0"))
	content.add_child(hint)

	var divider := HSeparator.new()
	content.add_child(divider)

	var intro_done := FileAccess.file_exists(OPENING_COMPLETE_FLAG_PATH)
	var chapter_unlocked := intro_done or FileAccess.file_exists(CHAPTER_1_UNLOCK_FLAG_PATH)
	var intro_button := Button.new()
	intro_button.text = "PHẦN MỞ ĐẦU  ·  ĐÊM TRỞ VỀ  ·  " + ("ĐÃ HOÀN THÀNH" if intro_done else "CHƯA HOÀN THÀNH")
	intro_button.custom_minimum_size = Vector2(0, 62)
	intro_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	intro_button.add_theme_font_size_override("font_size", 15)
	intro_button.add_theme_color_override("font_color", COLOR_TEXT)
	intro_button.add_theme_stylebox_override("normal", _button_style(false, false, false))
	intro_button.add_theme_stylebox_override("hover", _button_style(false, true, false))
	intro_button.pressed.connect(_play_ui_click)
	intro_button.pressed.connect(_replay_opening_from_chapters)
	content.add_child(intro_button)

	var chapter_button := Button.new()
	if chapter_unlocked:
		chapter_button.text = "CHƯƠNG 1  ·  ĐÃ MỞ KHÓA  ·  ĐANG PHÁT TRIỂN"
	else:
		chapter_button.text = "CHƯƠNG 1  ·  KHÓA – HOÀN THÀNH PHẦN MỞ ĐẦU ĐỂ MỞ"
	chapter_button.custom_minimum_size = Vector2(0, 62)
	chapter_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	chapter_button.disabled = not chapter_unlocked
	chapter_button.add_theme_font_size_override("font_size", 14)
	chapter_button.add_theme_color_override("font_color", COLOR_TEXT if chapter_unlocked else Color("#77716b"))
	chapter_button.add_theme_stylebox_override("normal", _button_style(false, false, not chapter_unlocked))
	chapter_button.add_theme_stylebox_override("hover", _button_style(false, true, not chapter_unlocked))
	chapter_button.add_theme_stylebox_override("disabled", _button_style(false, false, true))
	content.add_child(chapter_button)

	var status := Label.new()
	status.text = "Chương 1 đã được mở khóa và sẽ giữ trạng thái sau khi thoát game. Nội dung chơi đang được tích hợp ở bản phát triển tiếp theo." if chapter_unlocked else "Hoàn thành toàn bộ phần mở đầu để mở khóa Chương 1."
	status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status.custom_minimum_size = Vector2(0, 54)
	status.add_theme_font_size_override("font_size", 13)
	status.add_theme_color_override("font_color", Color("#c5b8aa"))
	content.add_child(status)
	if chapter_unlocked:
		chapter_button.pressed.connect(_play_ui_click)
		chapter_button.pressed.connect(func():
			status.text = "CHƯƠNG 1 ĐÃ MỞ KHÓA. Nội dung chương đang được phát triển; tiến trình mở khóa đã được lưu."
		)

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_child(spacer)

	var close_button := Button.new()
	close_button.text = "QUAY LẠI MENU"
	close_button.custom_minimum_size = Vector2(0, 42)
	close_button.add_theme_font_size_override("font_size", 14)
	close_button.add_theme_color_override("font_color", COLOR_TEXT)
	close_button.add_theme_stylebox_override("normal", _button_style(false, false, false))
	close_button.add_theme_stylebox_override("hover", _button_style(false, true, false))
	close_button.pressed.connect(_play_ui_click)
	close_button.pressed.connect(_close_chapter_select)
	content.add_child(close_button)


func _close_chapter_select() -> void:
	if popup_layer != null:
		popup_layer.visible = false


func _replay_opening_from_chapters() -> void:
	_close_chapter_select()
	_on_start_pressed()

func _on_continue_pressed() -> void:
	# The checkpoint is read by opening.gd in _ready(); without one this safely starts the opening.
	var error := get_tree().change_scene_to_file("res://scenes/opening.tscn")
	if error != OK:
		push_error("Không thể mở phần tiếp tục: %s" % error)


func _on_start_pressed() -> void:
	# Starting a new game clears the menu's continue marker.
	if FileAccess.file_exists(CONTINUE_FLAG_PATH):
		DirAccess.remove_absolute(ProjectSettings.globalize_path(CONTINUE_FLAG_PATH))
	get_tree().change_scene_to_file("res://scenes/opening.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _add_ui_label(parent: Control, text_value: String, ui_position: Vector2, size: Vector2, font_size: int, color: Color, font: Font, outline: int = 0) -> Label:
	var label := Label.new()
	label.text = text_value
	label.position = ui_position
	label.size = size
	label.custom_minimum_size = size
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	if font != null:
		label.add_theme_font_override("font", font)
	if outline > 0:
		label.add_theme_constant_override("outline_size", outline)
		label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.75))
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(label)
	return label


func _on_quit_pressed_unused() -> void:
	get_tree().quit()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and popup_layer != null and popup_layer.visible:
		_close_popup()
