extends Node2D
class_name ScrollingObject


signal left_screen

@export var sprite: Sprite2D


func _process(delta: float) -> void:
	if global_position.x < -sprite.get_rect().size.x:
		left_screen.emit()
		queue_free()
