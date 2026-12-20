extends Control


var current=0

var images=[preload("res://Assets/Cutscenes/cutscene1.png"),preload("res://Assets/Cutscenes/cutscene2.png"),preload("res://Assets/Cutscenes/cutscene3.png")]
var titles=["FAR FROM HOME", "SYSTEM FAILURE", "STRANDED"]
var texts=["Somewhere in the depths of space, thousands of light-years away from Earth, a lone explorer was returning home after a long expedition.","Suddenly, the navigation system failed. Warning lights filled the cockpit as the spaceship rapidly descended toward an unknown planet.","You survived the crash, but your spaceship is severely damaged. Gather the scattered scraps, repair your ship and find a way home.\nAnd remember... you're not alone."]
var typing=false
var text_tween:Tween

@export var typing_speed=0.04

func _ready():
	$Continue.pressed.connect(next)
	show_cutscene()
func show_cutscene():
	$TextureRect.texture=images[current]
	$Title.text=titles[current]
	$Text.text=texts[current]
	$Text.visible_characters=0
	typing=true
	var length=texts[current].length()
	text_tween=create_tween()
	text_tween.tween_property($Text,"visible_characters",length,length*typing_speed)
	await text_tween.finished
	typing=false
func next():
	SoundManager.play(SoundManager.click)
	if typing:
		text_tween.kill()
		$Text.visible_characters=-1
		typing=false
		return
	current+=1
	if current>=3:
		get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
	else:
		show_cutscene()
func _unhandled_input(event):
	if event.is_action_pressed("ui_accept"):
		next()
