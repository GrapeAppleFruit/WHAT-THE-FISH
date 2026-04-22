extends Node

var data = ["initials = 000", "score = 0"]
var letr_inits

func _ready() -> void:
	if FileAccess.file_exists(".data"):
		_load_data()
		_get_initials()
		_get_score()
		print("loaded")
	else:
		_save_data()
		print("created")

func _process(delta: float) -> void:
	pass

func _save_data():
	var file = FileAccess.open(".data", FileAccess.WRITE)
	file.store_line(data[0] + ", " + data[1])

func _load_data():
	var file = FileAccess.open(".data", FileAccess.READ)
	var content = file.get_as_text()
	return content

func _get_initials():
	var load = _load_data()
	var get_inits = load.get_slice(" ", 2)
	var inits = get_inits.remove_chars(",")
	letr_inits = inits
	Global.data.set(0, "initials = " + inits)

func _get_score():
	var load = _load_data()
	var get_score = load.get_slice(" ", 5)
	var score = get_score.remove_chars("\n")
	Global.data.set(1, "score = " + score)
