extends CharacterBody2D


@export var speed=300
@export var cooldown=3

var bullet_s=preload("res://Scenes/bullet.tscn")
var cooldown_left=0

func _draw():
	draw_circle(Vector2.ZERO,12,Color.BLUE)
	var progress=1-cooldown_left/cooldown
	draw_arc(Vector2.ZERO,22,0,TAU,64,Color(1,1,1,0.2),3)
	draw_arc(Vector2.ZERO,22,-PI/2,-PI/2+TAU*progress,64,Color.CYAN,3)
func _physics_process(delta):
	var direction=Input.get_vector("left","right","up","down")
	velocity=direction*speed
	move_and_slide()
	if cooldown_left>0:
		cooldown_left=max(0,cooldown_left-delta)
		queue_redraw()
	if Input.is_action_just_pressed("shoot") and cooldown_left<=0:
		shoot()
func shoot():
	var bullet=bullet_s.instantiate()
	var direction=global_position.direction_to(get_global_mouse_position())
	get_tree().current_scene.add_child(bullet)
	bullet.global_position=global_position+direction*16
	bullet.direction=direction
	cooldown_left=cooldown
	queue_redraw()
