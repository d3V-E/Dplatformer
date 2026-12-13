extends Node2D

@onready var buttonmain:TextureButton = $"CanvasLayer/Main Button"
@onready var anim:AnimationPlayer = $"CanvasLayer/Main Button/AnimationPlayer"
@onready var d1:Sprite2D = $CanvasLayer/One
@onready var d2:Sprite2D = $CanvasLayer/Two
@onready var d3:Sprite2D = $CanvasLayer/Three
@onready var d4:Sprite2D = $CanvasLayer/Four
@onready var d5:Sprite2D = $CanvasLayer/Five
@onready var d6:Sprite2D = $CanvasLayer/Six
@onready var p1:CPUParticles2D = $CanvasLayer/Part1
@onready var p2:CPUParticles2D = $CanvasLayer/Part2
@onready var p3:CPUParticles2D = $CanvasLayer/Part3
@onready var p4:CPUParticles2D = $CanvasLayer/Part4
@onready var p5:CPUParticles2D = $CanvasLayer/Part5
@onready var p6:CPUParticles2D = $CanvasLayer/Part6



const save_path = "user://userdata.save"


var rolling = false
var score = 0
var highchance = 100
var sixchance = 100
var currentroll = ""
var multiplier = 1
var rebirth = 0
var lnum = ""
var combo = 0
var added = 0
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
	showdieall()
	load_data()
	$CanvasLayer/Score.text = str(score)

func showdieall():
	d1.visible = true
	d2.visible = true
	d3.visible = true
	d4.visible = true
	d5.visible = true
	d6.visible = true

func hidedieall():
	d1.visible = false
	d2.visible = false
	d3.visible = false
	d4.visible = false
	d5.visible = false
	d6.visible = false



func _on_texture_button_button_down():
	var tween = get_tree().create_tween()
	tween.tween_property(buttonmain , "scale" , Vector2(.9, .9), .1)




func _on_main_button_button_up():
	var tween = get_tree().create_tween()
	tween.tween_property(buttonmain , "scale" , Vector2(1, 1), .1)
	var tweendr = get_tree().create_tween()
	tweendr.tween_property(d1 , "scale" , Vector2(4 , 4) , .1)
	tweendr.tween_property(d2 , "scale" , Vector2(4 , 4) , .1)
	tweendr.tween_property(d3 , "scale" , Vector2(4 , 4) , .1)
	tweendr.tween_property(d4 , "scale" , Vector2(4 , 4) , .1)
	tweendr.tween_property(d5 , "scale" , Vector2(4 , 4) , .1)
	tweendr.tween_property(d6 , "scale" , Vector2(4 , 4) , .1)
	if rolling == false:
		rolling = true
		currentroll = getdice()
		if currentroll == lnum:
			combo += 1
		else:
			combo = 1
		lnum = currentroll
		if combo > 1:
			$CanvasLayer/Combo.text = str(combo) + " X COMBO !"
		else:
			$CanvasLayer/Combo.text = ""
		anim.play("Roll")
		await anim.animation_finished
		hidedieall()
		if currentroll == "1":
			added = (multiplier * 1 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d1.visible = true
			p1.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d1 , "scale" , Vector2(4.3 , 4.3) , .1)
		elif currentroll == "2":
			added = (multiplier * 2 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d2.visible = true
			p2.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d2 , "scale" , Vector2(4.3 , 4.3) , .1)
		elif currentroll == "3":
			added = (multiplier * 3 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d3.visible = true
			p3.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d3 , "scale" , Vector2(4.3 , 4.3) , .1)
		elif currentroll == "4":
			added = (multiplier * 4 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d4.visible = true
			p4.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d4 , "scale" , Vector2(4.3 , 4.3) , .1)
		elif currentroll == "5":
			added = (multiplier * 5 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d5.visible = true
			p5.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d5 , "scale" , Vector2(4.3 , 4.3) , .1)
		elif currentroll == "6":
			added = (multiplier * 6 * combo)
			$"CanvasLayer/Added num".text = "+ " + str(added)
			score += added
			d6.visible = true
			p6.emitting = true
			var tweend = get_tree().create_tween()
			tweend.tween_property(d6 , "scale" , Vector2(4.3 , 4.3) , .1)
		rolling = false
		emit_signal("score_changed")
		save_data()
		$CanvasLayer/Score.text = str(score)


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
	$CanvasLayer/Score.text = str(score)
	emit_signal("score_changed")
	emit_signal("highchance_changed")
	emit_signal("sixchance_changed")
	emit_signal("multiplier_changed")
	save_data()
