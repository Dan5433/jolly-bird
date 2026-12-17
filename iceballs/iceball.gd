extends RigidBody2D


func _process(delta: float) -> void:
	if global_position.y > 400:
		queue_free()
