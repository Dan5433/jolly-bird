extends Node2D


@export var iceball: PackedScene
@export var cooldown := 2.0
@export var height_variation := 20.0
@export var x_force_range = Vector2(-10,-20)
@export var y_force_range = Vector2(-10,-20)
var timer: float


func _ready() -> void:
	timer = cooldown


func _process(delta: float) -> void:
	timer -= delta
	
	if timer <= 0:
		launch_iceball()
		timer = cooldown


func launch_iceball():
	var instance := iceball.instantiate() as RigidBody2D
	instance.position.y = randf_range(-height_variation, height_variation)
	
	var force = Vector2(randf_range(x_force_range.x,x_force_range.y),randf_range(y_force_range.x,y_force_range.y))
	instance.apply_central_impulse(force)
	add_child(instance)


func _on_player_retry() -> void:
	for child in get_children():
		child.free()
	
	_ready()
