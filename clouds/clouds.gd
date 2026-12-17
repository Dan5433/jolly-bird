extends Node2D


@export var clouds: Array[Texture2D]
@export var cloud_prefab: PackedScene
@export var speed := 50.0
@export var height_variation := 30.0
var viewport_width: float


func _ready() -> void:
	randomize()
	
	viewport_width = get_viewport_rect().size.x
	spawn_cloud(viewport_width * 1 / 5)
	spawn_cloud(viewport_width / 2)
	spawn_cloud(viewport_width * 4 / 5)
	spawn_cloud(viewport_width * 6 / 5)


func _process(delta: float) -> void:
	for cloud: Node2D in get_children():
		cloud.position.x -= speed * delta
	
	
func spawn_cloud(x: float):
	var cloud := cloud_prefab.instantiate() as ScrollingObject
	
	cloud.texture = clouds.pick_random()
	cloud.flip_h = randf() > 0.5
	cloud.flip_v = randf() > 0.5
	
	cloud.position.x = x
	cloud.position.y = randf_range(-height_variation, height_variation)
	cloud.left_screen.connect(new_cloud)
	add_child(cloud)

func new_cloud():
	spawn_cloud(viewport_width * 6 / 5)


func _on_player_retry() -> void:
	for cloud: Node2D in get_children():
		cloud.free()
		
	_ready()
