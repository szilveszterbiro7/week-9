extends CanvasLayer


func _ready():
	process_mode=Node.PROCESS_MODE_ALWAYS
	hide()
	$Resume.pressed.connect(resume)
	$Restart.pressed.connect(restart)
	$MainMenu.pressed.connect(main_menu)
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			resume()
		else:
			pause()
func pause():
	Input.mouse_mode=Input.MOUSE_MODE_VISIBLE
	get_tree().paused=true
	show()
	$Resume.grab_focus()
func resume():
	Input.mouse_mode=Input.MOUSE_MODE_HIDDEN
	SoundManager.play(SoundManager.click)
	get_tree().paused=false
	hide()
func restart():
	SoundManager.play(SoundManager.click)
	get_tree().paused=false
	get_tree().reload_current_scene()
func main_menu():
	SoundManager.play(SoundManager.click)
	get_tree().paused=false
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
