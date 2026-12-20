extends Node


var shoot=preload("res://Assets/Sounds/shoot.mp3")
var alien_death=preload("res://Assets/Sounds/alien_death.mp3")
var death=preload("res://Assets/Sounds/death.mp3")
var scrap=preload("res://Assets/Sounds/scrap.mp3")
var music=preload("res://Assets/Sounds/music.mp3")
var click=preload("res://Assets/Sounds/click.mp3")
var damage=preload("res://Assets/Sounds/damage.mp3")
var complete=preload("res://Assets/Sounds/level_complete.mp3")
var music_player=AudioStreamPlayer.new()

func play(sound):
	var audio=AudioStreamPlayer.new()
	audio.stream=sound
	audio.volume_db=-10
	add_child(audio)
	audio.finished.connect(audio.queue_free)
	audio.play()
func _ready():
	music.loop=true
	music_player.stream=music
	music_player.volume_db=-12
	add_child(music_player)
	music_player.play()
	process_mode=Node.PROCESS_MODE_ALWAYS
