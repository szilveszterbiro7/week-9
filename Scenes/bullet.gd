extends Area2D


@export var speed=900

var direction=Vector2.ZERO

func _ready():
	body_entered.connect(_on_body_entered)
	await get_tree().create_timer(3).timeout
	queue_free()
func _draw():
	draw_circle(Vector2.ZERO,4,Color.WHITE)
func _physics_process(delta):
	global_position+=direction*speed*delta
func _on_body_entered(body):
	if body.is_in_group("alien") and not is_queued_for_deletion():
		body.queue_free()
		queue_free()
