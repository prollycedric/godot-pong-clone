extends Node2D

const BALL = preload("res://Scenes/Ball.tscn")
const MARGIN: float = 80.0
#const STOPPABLE_GROUP: String = "stoppable"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_ball()
	#pause_all()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func spawn_ball() -> void:
	var new_ball: Ball = BALL.instantiate()
	
	var view_port: Rect2 = get_viewport_rect()
	var new_x: float = randf_range(
		view_port.position.x + MARGIN, 
		view_port.end.x - MARGIN
	)
	var new_y: float = randf_range(
		view_port.position.y + MARGIN, 
		view_port.end.y - MARGIN
	)
	
	new_ball.position = Vector2(new_x, new_y)
	add_child(new_ball)
		
		
#func pause_all() -> void:
	#var to_stop: Array[Node] = get_tree().get_nodes_in_group(STOPPABLE_GROUP)		
	#for item in to_stop:
		#item.set_physics_process(false)
	
func _on_ball_goal() -> void:
	print("game over")
