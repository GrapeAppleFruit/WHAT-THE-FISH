extends Node2D

@onready var inits_label = $initials_label
@onready var score_label = $score_label

var debug = false

var game_over = false
var total_score = 0

var score = 0
var initials = Global.letr_inits

#Game over nodes
@onready var game_over_node = $"Game Over Nodes"
@onready var total_score_label = $"Game Over Nodes/Total Score"

#Debug nodes for the debug stuff
@onready var debug_nodes = $"Debug Nodes"
@onready var fps_label = $"Debug Nodes/fps_label"

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	inits_label.text = initials
	score_label.text = str(score)
	
	# Debug Stuff -- Not rlly needed tho :/
	fps_label.text = str(Engine.get_frames_per_second())
	if debug == false:
		debug_nodes.hide()
	else:
		debug_nodes.show()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("debug"):
		if debug == false:
			debug = true
			print(Global.data)
			print("debug on")
		elif debug == true:
			debug = false
			print("debug off")
	if event.is_action_pressed("esc"):
		Global.data.set(1, "score = 1000")
		Global._save_data()
	if game_over == true:
		if event.is_action_pressed("esc"):
			get_tree().change_scene_to_file("res://Scenes/Menu/main_menu.tscn")

func _on_end_game_pressed() -> void:
	game_over = true
	total_score_label.text = ("Total Score: " + str(total_score))
	game_over_node.show()
