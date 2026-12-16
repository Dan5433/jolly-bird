extends CharacterBody2D


const JUMP_VELOCITY = -200.0
@onready var sprite: Sprite2D = $Sprite2D

var height: int


func _ready() -> void:
	height = sprite.texture.get_height()


func _physics_process(delta: float) -> void:
	velocity += get_gravity() * delta
		
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
	
	if global_position.y < -height or global_position.y > get_viewport_rect().size.y + height:
		print("dead")
		
	
	
	move_and_slide()
