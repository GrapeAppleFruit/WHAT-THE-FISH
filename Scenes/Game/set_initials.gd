extends Control
@onready var init_tedit = $Initials_Tedit

var initials = "initials = "

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_initials_tedit_text_changed(new_text: String) -> void:
	initials = ("initials = " + new_text)
	print(initials)

func _on_initials_tedit_text_submitted(new_text: String) -> void:
	if new_text.is_empty():
		print("Is Empty")
	else:
		Global.data.set(0, initials)
		Global._save_data()
		get_tree().change_scene_to_file("res://Scenes/Game/game.tscn")
