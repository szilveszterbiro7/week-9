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
		alien_particles(body.global_position)
		body.queue_free()
		SoundManager.play(SoundManager.alien_death)
		queue_free()
	if body is StaticBody2D:
		queue_free()
func alien_particles(pos):
	var particles=CPUParticles2D.new()
	particles.emitting=false
	particles.amount=20
	particles.lifetime=0.5
	particles.one_shot=true
	particles.explosiveness=1
	particles.direction=Vector2.RIGHT
	particles.spread=180
	particles.gravity=Vector2.ZERO
	particles.initial_velocity_min=60
	particles.initial_velocity_max=180
	particles.scale_amount_min=3
	particles.scale_amount_max=6
	particles.color=Color("#55ff33")
	var gradient=Gradient.new()
	gradient.set_color(0,Color.WHITE)
	gradient.set_color(1,Color(1,1,1,0))
	particles.color_ramp=gradient
	get_tree().current_scene.add_child(particles)
	particles.global_position=pos
	particles.finished.connect(particles.queue_free)
	particles.emitting=true
