extends RefCounted

const PLAYER = preload("res://Textures/custom/Prancha de Sprites do Funcionário Pixelado.png")
const ENEMY = preload("res://Textures/custom/Sprite de Cliente Fast-Food em Pixel Art.png")
static var player_frames: SpriteFrames
static var enemy_frames: SpriteFrames

static func add_frames(frames: SpriteFrames, name: String, sheet: Texture2D, rects: Array, canvas: Vector2, fps: float, loop: bool):
	frames.add_animation(name)
	frames.set_animation_speed(name, fps)
	frames.set_animation_loop(name, loop)
	var ratio = sheet.get_size() / Vector2(1536, 1024)
	for r in rects:
		var tex = AtlasTexture.new()
		tex.atlas = sheet
		tex.region = Rect2(r.position * ratio, r.size * ratio)
		tex.margin = Rect2(Vector2((canvas.x-r.size.x)/2, canvas.y-r.size.y)*ratio, (canvas-r.size)*ratio)
		tex.filter_clip = true
		frames.add_frame(name, tex)

static func make_player() -> AnimatedSprite2D:
	if player_frames == null:
		player_frames = SpriteFrames.new()
		add_frames(player_frames, "idle", PLAYER, [Rect2(40,90,115,260),Rect2(165,90,120,260),Rect2(305,90,115,260)], Vector2(300,270), 5, true)
		add_frames(player_frames, "run", PLAYER, [Rect2(5,415,150,235),Rect2(115,415,165,235),Rect2(260,415,145,235),Rect2(380,415,150,235),Rect2(510,415,145,235),Rect2(630,415,150,235),Rect2(745,415,155,235)], Vector2(300,250), 10, true)
		add_frames(player_frames, "attack", PLAYER, [Rect2(955,415,150,235),Rect2(1080,415,165,235),Rect2(1215,415,160,235),Rect2(1350,415,186,235)], Vector2(300,250), 12, false)
		add_frames(player_frames, "death", PLAYER, [Rect2(350,710,110,240),Rect2(465,750,125,200),Rect2(575,810,150,140),Rect2(695,870,240,80)], Vector2(300,250), 6, false)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = player_frames
	node.scale = Vector2(0.09,0.09) / (PLAYER.get_size()/Vector2(1536,1024))
	node.play("idle")
	return node

static func make_enemy() -> AnimatedSprite2D:
	if enemy_frames == null:
		enemy_frames = SpriteFrames.new()
		add_frames(enemy_frames, "run", ENEMY, [Rect2(45,55,310,450),Rect2(385,55,330,450),Rect2(735,55,345,450),Rect2(1120,55,365,450)], Vector2(570,450), 8, true)
		add_frames(enemy_frames, "death", ENEMY, [Rect2(20,560,270,420),Rect2(285,550,330,430),Rect2(590,550,445,430),Rect2(970,730,566,250)], Vector2(570,450), 6, false)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = enemy_frames
	node.scale = Vector2(0.045,0.045) / (ENEMY.get_size()/Vector2(1536,1024))
	node.play("run")
	return node
