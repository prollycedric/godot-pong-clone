class_name Ball

extends Area2D

const SPEED: float = 200.0

signal goal

func _physics_process(delta: float) -> void:
	position.x += delta * SPEED
	check_goal()

func check_goal() -> void:
	if get_viewport_rect().end.x < position.x:
		goal.emit()
		print("Off Screen")
		set_physics_process(false)
		queue_free() # Removed from game and que
