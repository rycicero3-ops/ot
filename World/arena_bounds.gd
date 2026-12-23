extends Node2D

@onready var background: Sprite2D = $Background
@onready var player: CharacterBody2D = $Player
var arena_rect: Rect2
var walk_area: Rect2
var obstacles: Array[Rect2] = []
var grid = AStarGrid2D.new()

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
	walk_area = map_rect(Rect2(34, 180, 1580, 600))
	for body in [$Player]:
		body.collision_mask |= 16
	for r in [Rect2(400,310,120,80), Rect2(1130,310,120,80), Rect2(758,445,133,82), Rect2(390,595,125,82), Rect2(1135,595,130,82), Rect2(35,320,120,265), Rect2(1492,320,120,265), Rect2(510,80,630,170), Rect2(150,77,142,145), Rect2(1175,110,100,100), Rect2(1325,85,125,165), Rect2(1470,112,65,86), Rect2(55,658,58,85), Rect2(1537,658,55,85), Rect2(50,115,60,96), Rect2(330,105,60,95), Rect2(1540,115,60,96)]:
		add_obstacle(map_rect(r))
	grid.region = Rect2i(Vector2i.ZERO, Vector2i((walk_area.size / 24.0).ceil()))
	grid.cell_size = Vector2(24,24)
	grid.offset = walk_area.position + Vector2(12,12)
	grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES
	grid.update()
	for y in range(grid.region.size.y):
		for x in range(grid.region.size.x):
			var id = Vector2i(x,y)
			var p = grid.get_point_position(id)
			if not walk_area.grow(-12).has_point(p) or blocked(p):
				grid.set_point_solid(id)
	player.position = nearest_open(player.position)

func _physics_process(_delta):
	var safe_area = walk_area.grow(-12.0)
	player.position = player.position.clamp(safe_area.position, safe_area.end)

func keep_spawn_inside(point: Vector2) -> Vector2:
	var safe_area = walk_area.grow(-12.0)
	return to_global(nearest_open(to_local(point).clamp(safe_area.position, safe_area.end)))

func map_rect(r: Rect2) -> Rect2:
	var ratio = arena_rect.size / Vector2(1648,928)
	return Rect2(arena_rect.position + r.position * ratio, r.size * ratio)

func add_obstacle(r: Rect2):
	obstacles.append(r)
	var body = StaticBody2D.new()
	body.collision_layer = 16
	body.collision_mask = 0
	body.position = r.get_center()
	var shape = CollisionShape2D.new()
	var rectangle = RectangleShape2D.new()
	rectangle.size = r.size
	shape.shape = rectangle
	body.add_child(shape)
	add_child(body)

func blocked(p: Vector2) -> bool:
	for r in obstacles:
		if r.grow(12).has_point(p):
			return true
	return false

func nearest_id(p: Vector2) -> Vector2i:
	var best = Vector2i.ZERO
	var distance = INF
	var center = Vector2i(((p - grid.offset) / grid.cell_size).round())
	for radius in range(0, 12):
		for y in range(center.y-radius, center.y+radius+1):
			for x in range(center.x-radius, center.x+radius+1):
				var id = Vector2i(x,y)
				if not grid.region.has_point(id) or grid.is_point_solid(id):
					continue
				var d = grid.get_point_position(id).distance_squared_to(p)
				if d < distance:
					best = id
					distance = d
		if distance < INF:
			return best
	return best

func nearest_open(p: Vector2) -> Vector2:
	return grid.get_point_position(nearest_id(p))

func enemy_route(from: Vector2, target: Vector2) -> PackedVector2Array:
	return grid.get_point_path(nearest_id(to_local(from)), nearest_id(to_local(target)))
