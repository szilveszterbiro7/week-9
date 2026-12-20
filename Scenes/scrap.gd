extends Area2D


var time=0

func _ready():
	body_entered.connect(_on_body_entered)
func _process(delta):
	time+=delta
	queue_redraw()
func _draw():
	var glow=0.15+sin(time*3)*0.05
	draw_rect(Rect2(-16,-16,32,32),Color(1,0.8,0,glow))
	draw_rect(Rect2(-10,-10,20,20),Color("#FFD700"))
	draw_rect(Rect2(-7,-7,14,14),Color("#FFEA55"))
func _on_body_entered(body):
	if body.is_in_group("player"):
		body.collect_scrap()
		scrap_particles()
		queue_free()
func scrap_particles():
	var particles=CPUParticles2D.new()
	particles.emitting=false
	particles.amount=15
	particles.lifetime=0.6
	particles.one_shot=true
	particles.explosiveness=1
	particles.direction=Vector2.UP
	particles.spread=180
	particles.gravity=Vector2.ZERO
	particles.initial_velocity_min=40
	particles.initial_velocity_max=120
	particles.scale_amount_min=2
	particles.scale_amount_max=5
	particles.color=Color("#FFD700")
	var gradient=Gradient.new()
	gradient.set_color(0,Color.WHITE)
	gradient.set_color(1,Color(1,1,1,0))
	particles.color_ramp=gradient
	get_tree().current_scene.add_child(particles)
	particles.global_position=global_position
	particles.finished.connect(particles.queue_free)
	particles.emitting=true
