extends Node2D

@onready var buttonmain:TextureButton = $"CanvasLayer/Main Button"

const save_path = "user://userdata.save"

var score = 0
var highchance = 100
var sixchance = 100
var currentroll = ""
var multiplier = 1
var rebirth = 0
var chances = {"1" : 100,
				"2" : 100,
				"3" : 100,
				"4" : highchance,
				"5" : highchance,
				"6" : sixchance}
var drng = RandomNumberGenerator.new()

signal score_changed
signal highchance_changed
signal sixchance_changed
signal multiplier_changed
signal rebirth_changed

func save_data():
	var data = {
		"score" : score,
		"highchance" : highchance,
		"sixchance" : sixchance,
		"multiplier" : multiplier,
		"rebirth" : rebirth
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
			highchance = data.get("highchance" , 100)
			sixchance = data.get("sixchance" , 100)
			multiplier = data.get("multiplier" , 1)
			rebirth = data.get("rebirth" , 0)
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
	currentroll = getdice()
	if currentroll == "1":
		score += (multiplier * 1)
	elif currentroll == "2":
		score += (multiplier * 2)
	elif currentroll == "3":
		score += (multiplier * 3)
	elif currentroll == "4":
		score += (multiplier * 4)
	elif currentroll == "5":
		score += (multiplier * 5)
	elif currentroll == "6":
		score += (multiplier * 6)
	emit_signal("score_changed")
	save_data()


func getdice():
	drng.randomize()
	var ii = 0
	for i in chances:
		ii += chances[i]
	var roll = drng.randi_range(0 , ii)
	for i in chances:
		if roll <= chances[i]:
			return i
		roll -= chances[i]



func _on_autosave_timeout():
	emit_signal("score_changed")
	emit_signal("highchance_changed")
	emit_signal("sixchance_changed")
	emit_signal("multiplier_changed")
	save_data()
