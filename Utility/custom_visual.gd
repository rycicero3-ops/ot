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
		var run_sheet = preload("res://Textures/custom/Spritesheet de Corrida em Pixel Art.png")
		var run_image = run_sheet.get_image()
		var run_ratio = Vector2(run_image.get_size()) / Vector2(2048, 682)
		player_frames.add_animation("run")
		player_frames.set_animation_speed("run", 10)
		player_frames.set_animation_loop("run", true)
		for bounds in [Vector2i(50, 280), Vector2i(330, 575), Vector2i(595, 850), Vector2i(875, 1150), Vector2i(1170, 1405), Vector2i(1445, 1675), Vector2i(1725, 1998)]:
			var crop = run_image.get_region(Rect2i(Vector2i(Vector2(bounds.x, 160) * run_ratio), Vector2i(Vector2(bounds.y - bounds.x, 370) * run_ratio)))
			var width = roundi(float(crop.get_width()) / crop.get_height() * 235.0)
			crop.resize(width, 235, Image.INTERPOLATE_NEAREST)
			crop.convert(Image.FORMAT_RGBA8)
			var frame_image = Image.create(300, 250, false, Image.FORMAT_RGBA8)
			frame_image.blit_rect(crop, Rect2i(0, 0, width, 235), Vector2i(roundi((300 - width) / 2.0), 15))
			player_frames.add_frame("run", ImageTexture.create_from_image(frame_image))
		add_frames(player_frames, "attack", PLAYER, [Rect2(962,420,108,225),Rect2(1104,420,105,225),Rect2(1245,420,105,225),Rect2(1390,420,146,225)], Vector2(300,250), 12, false)
		add_frames(player_frames, "death", PLAYER, [Rect2(350,710,110,240),Rect2(465,750,125,200),Rect2(575,810,150,140),Rect2(695,870,240,80)], Vector2(300,250), 6, false)
		var bike_path = "res://Textures/custom/skills/magrela.png"
		if ResourceLoader.exists(bike_path):
			var bike_sheet = load(bike_path) as Texture2D
			if bike_sheet != null:
				player_frames.add_animation("magrela")
				player_frames.set_animation_speed("magrela", 8)
				player_frames.set_animation_loop("magrela", true)
				for frame_index in range(4):
					var bike_frame = AtlasTexture.new()
					bike_frame.atlas = bike_sheet
					bike_frame.region = Rect2(frame_index * 432, 0, 432, 576)
					player_frames.add_frame("magrela", bike_frame)
		else:
			push_warning("Magrela sprite not found: " + bike_path)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = player_frames
	node.scale = Vector2(0.36,0.36) / (PLAYER.get_size()/Vector2(1536,1024))
	node.position.y = -30
	node.play("idle")
	return node

static var lula_frames: SpriteFrames

static func make_lula() -> AnimatedSprite2D:
	if lula_frames == null:
		lula_frames = SpriteFrames.new()
		var sheet = preload("res://Textures/custom/enemies/lula_walk_spritesheet.png")
		var frame_size = Vector2(sheet.get_width() / 4.0, sheet.get_height())
		lula_frames.add_animation("run")
		lula_frames.set_animation_speed("run", 6)
		lula_frames.set_animation_loop("run", true)
		for frame_index in [0, 1]:
			var frame = AtlasTexture.new()
			frame.atlas = sheet
			frame.region = Rect2(Vector2(frame_index * frame_size.x, 0), frame_size)
			lula_frames.add_frame("run", frame)
		lula_frames.add_animation("death")
		lula_frames.set_animation_speed("death", 3)
		lula_frames.set_animation_loop("death", false)
		for frame_index in [2, 3]:
			var frame = AtlasTexture.new()
			frame.atlas = sheet
			frame.region = Rect2(Vector2(frame_index * frame_size.x, 0), frame_size)
			lula_frames.add_frame("death", frame)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = lula_frames
	node.scale = Vector2(0.18, 0.18)
	node.position.y = -42
	node.play("run")
	return node

static func make_enemy() -> AnimatedSprite2D:
	if enemy_frames == null:
		enemy_frames = SpriteFrames.new()
		add_frames(enemy_frames, "run", ENEMY, [Rect2(45,55,310,450),Rect2(385,55,330,450),Rect2(735,55,345,450),Rect2(1120,55,365,450)], Vector2(570,450), 8, true)
		add_frames(enemy_frames, "death", ENEMY, [Rect2(20,560,270,420),Rect2(285,550,330,430),Rect2(590,550,445,430),Rect2(970,730,566,250)], Vector2(570,450), 6, false)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = enemy_frames
	node.scale = Vector2(0.20,0.20) / (ENEMY.get_size()/Vector2(1536,1024))
	node.position.y = -30
	node.play("run")
	return node


static var mister_esquemas_frames: SpriteFrames

static func make_mister_esquemas() -> AnimatedSprite2D:
	if mister_esquemas_frames == null:
		mister_esquemas_frames = SpriteFrames.new()
		var sheet = preload("res://Textures/custom/enemies/mister esquemas final boss.png")
		var frame_size = Vector2(224, 252)
		mister_esquemas_frames.add_animation("run")
		mister_esquemas_frames.set_animation_speed("run", 8)
		mister_esquemas_frames.set_animation_loop("run", true)
		for frame_index in range(6):
			var frame = AtlasTexture.new()
			frame.atlas = sheet
			frame.region = Rect2(Vector2(frame_index * frame_size.x, 0), frame_size)
			mister_esquemas_frames.add_frame("run", frame)
		mister_esquemas_frames.add_animation("hurt")
		mister_esquemas_frames.set_animation_speed("hurt", 8)
		mister_esquemas_frames.set_animation_loop("hurt", false)
		for frame_index in range(4):
			var frame = AtlasTexture.new()
			frame.atlas = sheet
			frame.region = Rect2(Vector2(frame_index * frame_size.x, frame_size.y), frame_size)
			mister_esquemas_frames.add_frame("hurt", frame)
		mister_esquemas_frames.add_animation("death")
		mister_esquemas_frames.set_animation_speed("death", 6)
		mister_esquemas_frames.set_animation_loop("death", false)
		for frame_index in range(6):
			var frame = AtlasTexture.new()
			frame.atlas = sheet
			frame.region = Rect2(Vector2(frame_index * frame_size.x, frame_size.y * 2), frame_size)
			mister_esquemas_frames.add_frame("death", frame)
	var node = AnimatedSprite2D.new()
	node.sprite_frames = mister_esquemas_frames
	node.scale = Vector2(0.9, 0.9)
	node.position.y = -82
	node.play("run")
	return node
