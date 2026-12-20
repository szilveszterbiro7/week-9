extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	$Back.hide()
	$ControlsLabel.hide()
	$Play.pressed.connect(play)
	$Controls.pressed.connect(controls)
	$Exit.pressed.connect(exit)
	$Back.pressed.connect(back)
	$Play.grab_focus()
func play():
	SoundManager.play(SoundManager.click)
	get_tree().change_scene_to_file("res://Scenes/intro.tscn")
func controls():
	SoundManager.play(SoundManager.click)
	$Play.hide()
	$Controls.hide()
	$Exit.hide()
	$Back.show()
	$ControlsLabel.show()
	$Back.grab_focus()
func exit():
	SoundManager.play(SoundManager.click)
	await get_tree().create_timer(0.3).timeout
	get_tree().quit()
func back():
	SoundManager.play(SoundManager.click)
	$Play.show()
	$Controls.show()
	$Exit.show()
	$ControlsLabel.hide()
	$Back.hide()
	$Play.grab_focus()
