extends CharacterBody2D


const JUMP_VELOCITY = -250.0
@onready var sprite: Sprite2D = $Sprite2D


func _physics_process(delta: float) -> void:
	velocity += get_gravity() * delta
		
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		
	sprite.rotation_degrees = lerp(-25, 40, velocity.y / 600.0)
	
	move_and_slide()
