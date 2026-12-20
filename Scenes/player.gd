extends CharacterBody2D


@export var speed=300
@export var cooldown=3.0
@export var max_health=3
@export var range=300

@onready var health_label=$HUD/Health
@onready var scrap_label=$HUD/Scrap

var bullet_s=preload("res://Scenes/bullet.tscn")
var cooldown_left=0
var health=3
var invincible=false
var scraps=0
var required_scrap=5
var aim_color=Color.DARK_RED

func _ready():
	health=max_health
	update_health()
	update_scraps()
	$HUD/PauseButton.pressed.connect(open_pause)
	Input.mouse_mode=Input.MOUSE_MODE_HIDDEN
func _draw():
	draw_circle(Vector2.ZERO,12,Color.BLUE)
	var progress=1-cooldown_left/cooldown
	draw_arc(Vector2.ZERO,22,0,TAU,64,Color(1,1,1,0.2),3)
	draw_arc(Vector2.ZERO,22,-PI/2,-PI/2+TAU*progress,64,Color.CYAN,3)
	var mouse=get_local_mouse_position()
	var direction=Vector2.ZERO.direction_to(mouse)
	if cooldown_left>0:
		aim_color=Color.DIM_GRAY
	else:
		aim_color=Color.DARK_RED
	for i in range(32,range,12):
		draw_circle(direction*i,1.5,Color(aim_color,0.5))
	draw_circle(direction*range,3,aim_color)
	draw_line(mouse+Vector2(-14,0),mouse+Vector2(-5,0),aim_color,2)
	draw_line(mouse+Vector2(14,0),mouse+Vector2(5,0),aim_color,2)
	draw_line(mouse+Vector2(0,-14),mouse+Vector2(0,-5),aim_color,2)
	draw_line(mouse+Vector2(0,14),mouse+Vector2(0,5),aim_color,2)
	draw_circle(mouse,2,aim_color)
func _physics_process(delta):
	var direction=Input.get_vector("left","right","up","down")
	velocity=direction*speed
	move_and_slide()
	if cooldown_left>0:
		cooldown_left=max(0,cooldown_left-delta)
		queue_redraw()
func shoot():
	SoundManager.play(SoundManager.shoot)
	var bullet=bullet_s.instantiate()
	var direction=global_position.direction_to(get_global_mouse_position())
	get_tree().current_scene.add_child(bullet)
	bullet.global_position=global_position+direction*16
	bullet.direction=direction
	cooldown_left=cooldown
	queue_redraw()
func damage():
	if invincible:
		return
	health-=1
	shake()
	SoundManager.play(SoundManager.damage)
	update_health()
	invincible=true
	if health<=0:
		SoundManager.play(SoundManager.death)
		get_tree().call_deferred("reload_current_scene")
		return
	for i in range(5):
		modulate.a=0.3
		await get_tree().create_timer(0.15).timeout
		modulate.a=1
		await get_tree().create_timer(0.15).timeout
	invincible=false
func update_health():
	health_label.text=""
	for i in range(health):
		health_label.text+="♥"
func  update_scraps():
	scrap_label.text="SCRAP "+str(scraps)+"/"+str(required_scrap)
	if scraps>=required_scrap:
		scrap_label.text="RETURN TO SHIP"
		scrap_label.modulate=Color.GREEN
func collect_scrap():
	SoundManager.play(SoundManager.scrap)
	scraps+=1
	update_scraps()
func open_pause():
	SoundManager.play(SoundManager.click)
	$Pause.pause()
func _unhandled_input(event):
	if event.is_action_pressed("shoot") and cooldown_left<=0:
		shoot()
func _process(_delta):
	queue_redraw()
func _exit_tree():
	Input.mouse_mode=Input.MOUSE_MODE_VISIBLE
func shake():
	for i in range(6):
		$Camera2D.offset=Vector2(randf_range(-6,6),randf_range(-6,6))
		await get_tree().create_timer(0.03,false).timeout
	$Camera2D.offset=Vector2.ZERO
