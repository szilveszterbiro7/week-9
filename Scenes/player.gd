extends CharacterBody2D


@export var speed=300

func _draw():
	draw_circle(Vector2.ZERO,12,Color.BLUE)
func _physics_process(_delta):
	var direction=Input.get_vector("left","right","up","down")
	velocity=direction*speed
	move_and_slide()
