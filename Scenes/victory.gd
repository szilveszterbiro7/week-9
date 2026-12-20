extends Control


var text="The engines roar back to life. As your spaceship rises above the planet, the alien world slowly disappears beneath you.\n\nAfter everything you've survived, you're finally going home."
var typing=true
var text_tween:Tween

func _ready():
	$PlayAgain.hide()
	$MainMenu.hide()
	$Exit.hide()
	$PlayAgain.pressed.connect(play_again)
	$MainMenu.pressed.connect(main_menu)
	$Exit.pressed.connect(exit_game)
	$Label.text=text
	$Label.visible_characters=0
	text_tween=create_tween()
	text_tween.tween_property($Label,"visible_characters",text.length(),text.length()*0.04)
	text_tween.finished.connect(show_buttons)
func show_buttons():
	typing=false
	$Label.visible_characters=-1
	$PlayAgain.show()
	$MainMenu.show()
	$Exit.show()
	$PlayAgain.grab_focus()
func play_again():
	SoundManager.play(SoundManager.click)
	get_tree().change_scene_to_file("res://Scenes/level_1.tscn")
func main_menu():
	SoundManager.play(SoundManager.click)
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
func exit_game():
	SoundManager.play(SoundManager.click)
	await get_tree().create_timer(0.3).timeout
	get_tree().quit()
