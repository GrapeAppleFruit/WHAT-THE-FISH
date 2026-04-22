extends Control

@onready var mast_aud_slide = $"Audio Mixer/mast_aud_slide"
@onready var mast_aud_lab = $"Audio Mixer/mast_aud_lab"

@onready var sfx_aud_slide = $"Audio Mixer/sfx_aud_slide"
@onready var sfx_aud_label = $"Audio Mixer/sfx_aud_lab"

@onready var music_aud_slide = $"Audio Mixer/music_aud_slide"
@onready var music_aud_label = $"Audio Mixer/music_aud_lab"

@onready var fps_label = $"Graphics/FPS Buttons/FPS Label"

var master_audio = 100
var sfx_audio = 100
var music_audio = 100
var fps_cap
var fps_options = [15, 30, 60, 120, 150, 200, "∞"]
var fps_selected = 3
var smooth_drag = false

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if fps_selected == 6:
		Engine.max_fps = 0
	else:
		Engine.max_fps = fps_options[fps_selected]
	fps_cap = fps_options[fps_selected]
	fps_label.text = str(fps_options[fps_selected])

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://Scenes/Menu/main_menu.tscn")
	
	if event.is_action_pressed("shift"):
		smooth_drag = true
		mast_aud_slide.step = 0
		sfx_aud_slide.step = 0
		music_aud_slide.step = 0
	elif event.is_action_released("shift"):
		smooth_drag = false
		mast_aud_slide.step = 10
		sfx_aud_slide.step = 10
		music_aud_slide.step = 10
		
func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Menu/main_menu.tscn")

func _on_mast_aud_slide_value_changed(value: float) -> void:
	mast_aud_lab.text = "Master Audio: " + str(value)

func _on_sfx_aud_slide_value_changed(value: float) -> void:
	sfx_aud_label.text = "SFX Audio: " + str(value)

func _on_music_aud_slide_value_changed(value: float) -> void:
	music_aud_label.text = "Music Audio: " + str(value)

func _on_fps_back_pressed() -> void:
	if fps_selected == 0:
		pass
	else:
		fps_selected -= 1

func _on_fps_forward_pressed() -> void:
	if fps_selected == 6:
		pass
	else:
		fps_selected += 1
