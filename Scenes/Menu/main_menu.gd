extends Control

func _on_play_pressed() -> void:
	if Global.data[0] == "initials = 000":
		get_tree().change_scene_to_file("res://Scenes/Game/Set Initials.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/Game/game.tscn")

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Settings/settings.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_button_pressed() -> void:
	print("pressed lowk")
