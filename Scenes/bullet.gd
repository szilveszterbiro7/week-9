extends Area2D


@export var speed=900
@export var max_distance=300

var direction=Vector2.ZERO
var traveled=0

func _ready():
	body_entered.connect(_on_body_entered)
func _draw():
	draw_circle(Vector2.ZERO,4,Color.WHITE)
func _physics_process(delta):
	global_position+=direction*speed*delta
	traveled+=speed*delta
	if traveled>=max_distance:
		queue_free()
func _on_body_entered(body):
	if body.is_in_group("alien") and not is_queued_for_deletion():
		body.queue_free()
		SoundManager.play(SoundManager.alien_death)
		queue_free()
	if body is StaticBody2D:
		queue_free()
		
