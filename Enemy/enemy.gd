extends CharacterBody2D


@export var movement_speed = 20.0
@export var hp = 10
@export var knockback_recovery = 3.5
@export var experience = 1
@export var enemy_damage = 2
var knockback = Vector2.ZERO
const CustomVisual = preload("res://Utility/custom_visual.gd")
var visual: AnimatedSprite2D
var dying = false
var route = PackedVector2Array()
var route_timer = 0.0

@onready var player = get_tree().get_first_node_in_group("player")
@onready var loot_base = get_tree().get_first_node_in_group("loot")
@onready var sprite = $Sprite2D
@onready var anim = $AnimationPlayer
@onready var snd_hit = $snd_hit
@onready var hitBox = $HitBox

var death_anim = preload("res://Enemy/explosion.tscn")
var exp_gem = preload("res://Objects/experience_gem.tscn")

signal remove_from_array(object)


func _ready():
	collision_mask |= 16
	if scene_file_path == "res://Enemy/enemy_kobold_weak.tscn":
		visual = CustomVisual.make_enemy()
		add_child(visual)
		sprite.hide()
	elif scene_file_path == "res://Enemy/enemy_juggernaut.tscn":
		# The arena pathfinder routes Lula around obstacles; disable direct obstacle-body blocking so his wider body cannot snag on corners.
		collision_mask &= ~16
		visual = CustomVisual.make_lula()
		add_child(visual)
		sprite.hide()
	elif scene_file_path == "res://Enemy/enemy_super.tscn":
		visual = CustomVisual.make_mister_esquemas()
		visual.animation_finished.connect(_on_custom_visual_animation_finished)
		add_child(visual)
		sprite.hide()
	else:
		anim.play("walk")
	hitBox.damage = enemy_damage

func _physics_process(_delta):
	knockback = knockback.move_toward(Vector2.ZERO, knockback_recovery)
	var direction = global_position.direction_to(player.global_position)
	var world = get_tree().current_scene
	if world.has_method("enemy_route"):
		route_timer -= _delta
		if route_timer <= 0.0:
			route = world.enemy_route(global_position, player.global_position)
			route_timer = 0.4 + randf() * 0.2
		while route.size() > 1 and global_position.distance_to(world.to_global(route[0])) < 18.0:
			route.remove_at(0)
		if route.size() > 1:
			direction = global_position.direction_to(world.to_global(route[0]))
	velocity = direction*movement_speed
	velocity += knockback
	move_and_slide()
	
	if is_instance_valid(visual) and visual.animation == "hurt" and visual.is_playing():
		return
	if direction.x > 0.1:
		sprite.flip_h = true
		if is_instance_valid(visual):
			visual.flip_h = false
	elif direction.x < -0.1:
		sprite.flip_h = false
		if is_instance_valid(visual):
			visual.flip_h = true

func death():
	if dying:
		return
	dying = true
	emit_signal("remove_from_array",self)
	if is_instance_valid(visual):
		var corpse = AnimatedSprite2D.new()
		corpse.sprite_frames = visual.sprite_frames
		corpse.scale = visual.scale
		corpse.global_position = visual.global_position
		corpse.flip_h = visual.flip_h
		corpse.z_index = visual.z_index
		corpse.play("death")
		corpse.animation_finished.connect(corpse.queue_free)
		get_parent().call_deferred("add_child", corpse)
	else:
		var enemy_death = death_anim.instantiate()
		enemy_death.scale = sprite.scale
		enemy_death.global_position = global_position
		get_parent().call_deferred("add_child",enemy_death)
	var new_gem = exp_gem.instantiate()
	new_gem.global_position = global_position
	new_gem.experience = experience * 1.5
	loot_base.call_deferred("add_child",new_gem)
	queue_free()

func _on_hurt_box_hurt(damage, angle, knockback_amount):
	hp -= damage
	knockback = angle * knockback_amount
	if hp <= 0:
		death()
	else:
		if scene_file_path == "res://Enemy/enemy_super.tscn" and is_instance_valid(visual):
			visual.play("hurt")
		snd_hit.play()

func _on_custom_visual_animation_finished():
	if not dying and is_instance_valid(visual) and visual.animation == "hurt":
		visual.play("run")
