extends Area2D


@export var next_level:PackedScene

@onready var player=get_tree().get_first_node_in_group("player")
@onready var label=$Label

var ready_to_leave=false
var completed=false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
func _process(_delta):
	if not is_instance_valid(player):
		return
	if player.scraps>=player.required_scrap and not ready_to_leave:
		ready_to_leave=true
		queue_redraw()
func _draw():
	var color=Color(1,1,1,0.5)
	if ready_to_leave:
		color=Color.GREEN
	draw_circle(Vector2.ZERO,140,Color(color.r,color.g,color.b,0.08))
	for i in range(12):
		var angle=i*TAU/12
		draw_arc(Vector2.ZERO, 140, angle, angle+0.38,15,color,4)
func _on_body_entered(body):
	if body.is_in_group("player"):
		if body.scraps>=body.required_scrap:
			complete_level()
		else:
			label.text="Collect all scraps first!"
func _on_body_exited(body):
	if body.is_in_group("player"):
		label.text=""
func complete_level():
	SoundManager.play(SoundManager.complete)
	if completed:
		return
	completed=true
	label.text="Level completed!"
	await get_tree().create_timer(1.5).timeout
	if next_level:
		get_tree().change_scene_to_packed(next_level)
