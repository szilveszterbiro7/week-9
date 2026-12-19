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
		queue_free()
