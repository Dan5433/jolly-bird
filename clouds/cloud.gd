extends Sprite2D
class_name Cloud


signal left_screen


func _process(delta: float) -> void:
	if position.x < -get_rect().size.x:
		left_screen.emit()
		queue_free()
