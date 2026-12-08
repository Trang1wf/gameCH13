extends Control

const MENU_SCENE: String = "res://scenes/main_menu.tscn"
const EMBLEM_PATH: String = "res://assets/branding/hit_master_official_crest.png"
const CINZEL_PATH: String = "res://assets/fonts/Cinzel-SemiBold.ttf"
const BE_VIETNAM_PATH: String = "res://assets/fonts/BeVietnamPro-SemiBold.ttf"
const AUDIO_PATH: String = "res://assets/audio/intro/hit_master_logo_sting.mp3"

const BASE_VIEWPORT := Vector2(1600.0, 900.0)

var emblem: TextureRect
var wordmark: Label
var wordmark_shadow: Label
var studio_caption: Label
var skip_hint: Label
var sting_player: AudioStreamPlayer
var glow_layer: ColorRect
var glow_material: ShaderMaterial
var sweep_layer: ColorRect
var sweep_material: ShaderMaterial
var transitioning: bool = false
var can_skip: bool = false


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_build_intro_ui()
	_play_intro_timeline()


func _build_intro_ui() -> void:
	var viewport_size: Vector2 = get_viewport_rect().size
	var ui_scale: float = minf(viewport_size.x / BASE_VIEWPORT.x, viewport_size.y / BASE_VIEWPORT.y)
	ui_scale = clampf(ui_scale, 0.72, 1.12)

	var black := ColorRect.new()
	black.name = "BlackBackground"
	black.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	black.color = Color("#030304")
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(black)

	# A restrained crimson bloom, centered behind the full HIT crest.
	glow_layer = ColorRect.new()
	glow_layer.name = "CrimsonAtmosphere"
	glow_layer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	glow_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var glow_shader := Shader.new()
	glow_shader.code = """
	shader_type canvas_item;
	uniform float intensity : hint_range(0.0, 1.0) = 0.0;
	void fragment() {
		vec2 center = vec2(0.5, 0.405);
		float d = distance(UV, center);
		float broad = exp(-d * 5.4);
		float core = exp(-d * 13.0);
		float alpha = (broad * 0.16 + core * 0.20) * intensity;
		COLOR = vec4(0.28, 0.006, 0.018, alpha);
	}
	"""
	glow_material = ShaderMaterial.new()
	glow_material.shader = glow_shader
	glow_material.set_shader_parameter("intensity", 0.0)
	glow_layer.material = glow_material
	add_child(glow_layer)

	# Very sparse red dust; the mark itself remains the focal point.
	var particles := CPUParticles2D.new()
	particles.name = "SlowRedDust"
	particles.position = Vector2(viewport_size.x * 0.5, viewport_size.y * 0.80)
	particles.amount = 18
	particles.lifetime = 4.2
	particles.preprocess = 1.8
	particles.emitting = true
	particles.direction = Vector2(0.0, -1.0)
	particles.spread = 24.0
	particles.gravity = Vector2(0.0, -3.0)
	particles.initial_velocity_min = 3.0
	particles.initial_velocity_max = 8.0
	particles.scale_amount_min = 0.45
	particles.scale_amount_max = 1.10
	particles.color = Color(0.72, 0.035, 0.055, 0.22)
	particles.z_index = 1
	add_child(particles)

	# Use the exact full-resolution crest supplied by HIT. Do not crop out the clock,
	# armored figure, circular border, or the original H monogram.
	emblem = TextureRect.new()
	emblem.name = "HITMasterOfficialCrest"
	emblem.texture = load(EMBLEM_PATH) as Texture2D
	emblem.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	emblem.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	emblem.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	var emblem_size := Vector2(390.0, 390.0) * ui_scale
	emblem.size = emblem_size
	emblem.position = Vector2((viewport_size.x - emblem_size.x) * 0.5, 110.0 * ui_scale)
	emblem.pivot_offset = emblem_size * 0.5
	emblem.scale = Vector2(0.90, 0.90)
	emblem.modulate = Color(1.0, 1.0, 1.0, 0.0)
	emblem.mouse_filter = Control.MOUSE_FILTER_IGNORE
	emblem.z_index = 3
	add_child(emblem)

	# Cinzel SemiBold is used only for the studio wordmark. Be Vietnam Pro remains
	# the UI font for Vietnamese menus and supporting text.
	var cinzel := load(CINZEL_PATH) as Font
	var be_vietnam := load(BE_VIETNAM_PATH) as Font
	var wordmark_size := Vector2(720.0, 84.0) * ui_scale
	var wordmark_position := Vector2((viewport_size.x - wordmark_size.x) * 0.5, 545.0 * ui_scale)

	wordmark_shadow = Label.new()
	wordmark_shadow.name = "HITMasterWordmarkShadow"
	wordmark_shadow.text = "HIT MASTER"
	wordmark_shadow.position = wordmark_position + Vector2(0.0, 3.0 * ui_scale)
	wordmark_shadow.size = wordmark_size
	wordmark_shadow.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	wordmark_shadow.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	wordmark_shadow.add_theme_font_size_override("font_size", int(48.0 * ui_scale))
	wordmark_shadow.add_theme_color_override("font_color", Color("#650d16"))
	wordmark_shadow.add_theme_constant_override("character_spacing", int(6.0 * ui_scale))
	if cinzel != null:
		wordmark_shadow.add_theme_font_override("font", cinzel)
	wordmark_shadow.modulate.a = 0.0
	wordmark_shadow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wordmark_shadow.z_index = 4
	add_child(wordmark_shadow)

	wordmark = Label.new()
	wordmark.name = "HITMasterWordmark"
	wordmark.text = "HIT MASTER"
	wordmark.position = wordmark_position
	wordmark.size = wordmark_size
	wordmark.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	wordmark.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	wordmark.add_theme_font_size_override("font_size", int(48.0 * ui_scale))
	wordmark.add_theme_color_override("font_color", Color("#e7dfd3"))
	wordmark.add_theme_color_override("font_outline_color", Color("#241316"))
	wordmark.add_theme_constant_override("outline_size", int(1.0 * ui_scale))
	wordmark.add_theme_constant_override("character_spacing", int(6.0 * ui_scale))
	if cinzel != null:
		wordmark.add_theme_font_override("font", cinzel)
	wordmark.modulate.a = 0.0
	wordmark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	wordmark.z_index = 5
	add_child(wordmark)

	# One narrow, soft sweep passes behind the wordmark rather than obscuring it.
	sweep_layer = ColorRect.new()
	sweep_layer.name = "WordmarkLightSweep"
	sweep_layer.position = wordmark_position + Vector2(0.0, 12.0 * ui_scale)
	sweep_layer.size = Vector2(wordmark_size.x, 68.0 * ui_scale)
	sweep_layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sweep_shader := Shader.new()
	sweep_shader.code = """
	shader_type canvas_item;
	uniform float sweep_position : hint_range(-0.5, 1.5) = -0.4;
	uniform float sweep_strength : hint_range(0.0, 1.0) = 0.0;
	void fragment() {
		float x = UV.x + (UV.y - 0.5) * 0.10;
		float d = abs(x - sweep_position);
		float band = exp(-d * 65.0);
		float vertical_falloff = smoothstep(0.0, 0.22, UV.y) * (1.0 - smoothstep(0.78, 1.0, UV.y));
		float a = band * vertical_falloff * 0.18 * sweep_strength;
		COLOR = vec4(0.90, 0.30, 0.20, a);
	}
	"""
	sweep_material = ShaderMaterial.new()
	sweep_material.shader = sweep_shader
	sweep_material.set_shader_parameter("sweep_position", -0.4)
	sweep_material.set_shader_parameter("sweep_strength", 0.0)
	sweep_layer.material = sweep_material
	sweep_layer.modulate.a = 1.0
	sweep_layer.z_index = 4
	add_child(sweep_layer)

	studio_caption = Label.new()
	studio_caption.name = "StudioCaption"
	studio_caption.text = "GAME DEVELOPMENT STUDIO"
	studio_caption.position = Vector2(0.0, 646.0 * ui_scale)
	studio_caption.size = Vector2(viewport_size.x, 30.0 * ui_scale)
	studio_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	studio_caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	studio_caption.add_theme_font_size_override("font_size", int(12.0 * ui_scale))
	studio_caption.add_theme_color_override("font_color", Color("#b8aaa0"))
	studio_caption.add_theme_constant_override("character_spacing", int(3.0 * ui_scale))
	if be_vietnam != null:
		studio_caption.add_theme_font_override("font", be_vietnam)
	studio_caption.modulate.a = 0.0
	studio_caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	studio_caption.z_index = 7
	add_child(studio_caption)

	skip_hint = Label.new()
	skip_hint.name = "SkipHint"
	skip_hint.text = "PRESS ANY KEY TO SKIP"
	skip_hint.position = Vector2(0.0, viewport_size.y - 58.0 * ui_scale)
	skip_hint.size = Vector2(viewport_size.x, 24.0 * ui_scale)
	skip_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	skip_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	skip_hint.add_theme_font_size_override("font_size", int(11.0 * ui_scale))
	skip_hint.add_theme_color_override("font_color", Color("#766e68"))
	skip_hint.add_theme_constant_override("character_spacing", int(2.0 * ui_scale))
	if be_vietnam != null:
		skip_hint.add_theme_font_override("font", be_vietnam)
	skip_hint.modulate.a = 0.0
	skip_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	skip_hint.z_index = 8
	add_child(skip_hint)

	sting_player = AudioStreamPlayer.new()
	sting_player.name = "HITMasterLogoSting"
	sting_player.stream = load(AUDIO_PATH) as AudioStream
	sting_player.volume_db = -7.0
	sting_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(sting_player)


func _play_intro_timeline() -> void:
	await get_tree().create_timer(0.18).timeout
	if transitioning:
		return
	can_skip = true
	if sting_player.stream != null:
		sting_player.play()

	# Beat 1: restrained red bloom, followed by the full crest appearing from darkness.
	var crest_tween := create_tween().set_parallel(true)
	crest_tween.tween_property(glow_material, "shader_parameter/intensity", 0.78, 1.45).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	crest_tween.tween_property(emblem, "modulate:a", 1.0, 1.55).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	crest_tween.tween_property(emblem, "scale", Vector2.ONE, 1.55).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await crest_tween.finished
	if transitioning:
		return

	var settle := create_tween()
	settle.tween_property(emblem, "scale", Vector2(1.012, 1.012), 0.22).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await settle.finished
	if transitioning:
		return

	# Beat 2: studio name enters below the crest in Cinzel SemiBold, not a generic sans font.
	var word_tween := create_tween().set_parallel(true)
	word_tween.tween_property(wordmark, "modulate:a", 1.0, 0.92).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	word_tween.tween_property(wordmark_shadow, "modulate:a", 0.72, 0.92).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	word_tween.tween_property(wordmark, "position:y", 574.0 * minf(get_viewport_rect().size.x / BASE_VIEWPORT.x, get_viewport_rect().size.y / BASE_VIEWPORT.y), 0.92).from(wordmark.position.y + 20.0).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	word_tween.tween_property(wordmark_shadow, "position:y", 577.0 * minf(get_viewport_rect().size.x / BASE_VIEWPORT.x, get_viewport_rect().size.y / BASE_VIEWPORT.y), 0.92).from(wordmark_shadow.position.y + 20.0).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	word_tween.tween_property(studio_caption, "modulate:a", 0.85, 0.65).set_delay(0.22).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	word_tween.tween_property(skip_hint, "modulate:a", 0.65, 0.55).set_delay(0.42).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await word_tween.finished
	if transitioning:
		return

	# Beat 3: a subtle crimson sweep glides under the letters.
	sweep_material.set_shader_parameter("sweep_strength", 1.0)
	var sweep := create_tween()
	sweep.tween_property(sweep_material, "shader_parameter/sweep_position", 1.38, 1.0).from(-0.28).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await sweep.finished
	if transitioning:
		return
	sweep_material.set_shader_parameter("sweep_strength", 0.0)

	# Beat 4: pause on the finished identity, then transition cleanly to the title menu.
	var hold := create_tween().set_parallel(true)
	hold.tween_property(glow_material, "shader_parameter/intensity", 0.68, 0.55).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	hold.tween_property(emblem, "scale", Vector2.ONE, 0.55).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await hold.finished
	if transitioning:
		return
	await get_tree().create_timer(1.40).timeout
	if transitioning:
		return

	var fade := create_tween()
	fade.tween_property(self, "modulate:a", 0.0, 0.82).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	await fade.finished
	if transitioning:
		return
	_open_main_menu()


func _input(event: InputEvent) -> void:
	if transitioning or not can_skip:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		_skip_intro()
	elif event is InputEventMouseButton and event.pressed:
		_skip_intro()


func _skip_intro() -> void:
	if transitioning:
		return
	_open_main_menu()


func _open_main_menu() -> void:
	if transitioning:
		return
	transitioning = true
	if sting_player != null and sting_player.playing:
		sting_player.stop()
	get_tree().change_scene_to_file(MENU_SCENE)
