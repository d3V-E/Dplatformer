extends Node2D

@onready var buttonmain:TextureButton = $"CanvasLayer/Main Button"

const save_path = "user://userdata.save"

var score = 0

signal score_changed


func save_data():
	var data = {
		"score" : score
	}
	var file = FileAccess.open(save_path , FileAccess.WRITE)
	file.store_var(data)
	file.close()


func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path , FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			score = data.get("score" , 0)
	else:
		save_data()



func _ready():
	load_data()




func _on_texture_button_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(buttonmain , "scale" , Vector2(.9, .9), .1)




func _on_main_button_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(buttonmain , "scale" , Vector2(1, 1), .1)
	score += 1
	emit_signal("score_changed")
	save_data()
