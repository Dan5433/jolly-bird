extends CharacterBody2D


signal death
signal start
signal retry

const JUMP_VELOCITY = -250.0
@onready var sprite: Sprite2D = $Sprite2D

var alive := true
var started := false

var restart_position: Vector2


func _ready() -> void:
	restart_position = position
	get_tree().paused = true


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		if not alive:
			restart()
			return
			
		velocity.y = JUMP_VELOCITY
		
		if not started:
			start.emit()
			started = true
			get_tree().paused = false
			
	if not started:
		return
	
	velocity += get_gravity() * delta
	sprite.rotation_degrees = lerp(-25, 40, velocity.y / 600.0)
	
	if get_slide_collision_count() > 0:
		die()
		
	move_and_slide()

func die():
	velocity.y = JUMP_VELOCITY
	
	alive = false
	collision_mask = 0
	death.emit()
	
	get_tree().paused = true

func restart():
	started = false
	alive = true
	
	velocity = Vector2.ZERO
	position = restart_position
	set_collision_mask_value(2, true)
	
	sprite.rotation_degrees = 0
	
	retry.emit()
