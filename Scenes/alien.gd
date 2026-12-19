extends CharacterBody2D


@export var speed=250
@export var detection_range=450
@export var knock=500
@export var stun=0.5

@onready var player=get_tree().get_first_node_in_group("player")

var chasing=false
var stunned=false

func _draw():
	draw_circle(Vector2.ZERO,12,Color("#55ff33"))
	if not chasing:
		draw_circle(Vector2.ZERO,detection_range,Color(0.3, 1, 0.2, 0.05))
		for i in range(60):
			var angle=i*TAU/60
			draw_arc(Vector2.ZERO,detection_range,angle,angle + 0.06, 5,Color(0.3, 1, 0.2, 0.5), 1.5)
func _physics_process(delta):
	if not is_instance_valid(player):
		return
	if stunned:
		velocity=velocity.move_toward(Vector2.ZERO, 1200*delta)
		move_and_slide()
		return
	if not chasing:
		if global_position.distance_to(player.global_position)<=detection_range:
			chasing=true
			queue_redraw()
	if chasing:
		var direction=global_position.direction_to(player.global_position)
		velocity=direction*speed
		move_and_slide()
		for i in range(get_slide_collision_count()):
			var collision=get_slide_collision(i)
			var body=collision.get_collider()
			if body.is_in_group("player"):
				body.damage()
				knockback()
				break
func knockback():
	stunned=true
	var direction=player.global_position.direction_to(global_position)
	velocity=direction*knock
	await get_tree().create_timer(stun).timeout
	stunned=false
