extends Node2D

signal pipe_passed

@export var icicles_prefab: PackedScene
@export var speed := 50.0
@export var height_variation := 12.5


func _ready() -> void:
	spawn_icicles(get_viewport_rect().size.x * -1 / 3)
	spawn_icicles(0)
	spawn_icicles(get_viewport_rect().size.x * 1 / 3)


func _process(delta: float) -> void:
	for icicle: Node2D in get_children():
		icicle.position.x -= speed * delta
	
	
func spawn_icicles(x: float):
	var icicles := icicles_prefab.instantiate() as ScrollingObject
	
	icicles.position.x = x
	icicles.position.y = randf_range(-height_variation, height_variation)
	icicles.left_screen.connect(new_icicle)
	add_child(icicles)

func new_icicle():
	spawn_icicles(0)
	
	pipe_passed.emit()


func _on_player_retry() -> void:
	for icicle: Node2D in get_children():
		icicle.free()
	
	_ready()
