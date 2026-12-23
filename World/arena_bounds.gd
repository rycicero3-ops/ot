extends Node2D

@onready var background: Sprite2D = $Background
@onready var player: CharacterBody2D = $Player
var arena_rect: Rect2

func _ready():
	var image_size = background.texture.get_size()
	var factor = maxf(1600.0 / image_size.x, 1000.0 / image_size.y)
	background.scale = Vector2.ONE * factor
	var world_size = image_size * factor
	arena_rect = Rect2(-world_size / 2.0, world_size)
	var camera = player.get_node("Camera2D") as Camera2D
	camera.limit_left = floori(arena_rect.position.x)
	camera.limit_top = floori(arena_rect.position.y)
	camera.limit_right = ceili(arena_rect.end.x)
	camera.limit_bottom = ceili(arena_rect.end.y)
	process_physics_priority = 100

func _physics_process(_delta):
	var safe_area = arena_rect.grow(-16.0)
	player.position = player.position.clamp(safe_area.position, safe_area.end)

func keep_spawn_inside(point: Vector2) -> Vector2:
	var safe_area = arena_rect.grow(-16.0)
	return to_global(to_local(point).clamp(safe_area.position, safe_area.end))
