class_name Enemy
extends CharacterBody2D

const SOUL_SHARD_SCENE := preload("res://scenes/SoulShard.tscn")

@export var max_hp: float = 10.0
@export var speed: float = 155.0
@export var damage: int = 10
@export var xp_reward: float = 1.0

var hp: float = 10.0
var is_dead: bool = false
var player: CharacterBody2D = null
var knockback_velocity: Vector2 = Vector2.ZERO

var burn_timer: float = 0.0
var burn_tick_timer: float = 0.0
var burn_damage: float = 0.0

var curse_timer: float = 0.0
var curse_multiplier: float = 1.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	hp = max_hp
	player = get_tree().get_first_node_in_group("player")
	
func _process(delta: float) -> void:
	if is_dead:
		return
	if curse_timer > 0.0:
		curse_timer -= delta
		if curse_timer <= 0.0:
			curse_multiplier = 1.0
			update_status_tint()
	if burn_timer > 0.0:
		burn_timer -= delta
		burn_tick_timer += delta
		if burn_tick_timer >= 0.5:
			burn_tick_timer -= 0.5
			take_damage(burn_damage)
		if burn_timer <= 0.0:
			burn_damage = 0.0
			update_status_tint()
			
func apply_knowback(force: Vector2) -> void:
	if is_dead:
		return
	knockback_velocity = force
			
func apply_burn(tick_damage: float, duration: float) -> void:
	if is_dead:
		return
	burn_damage = max(burn_damage, tick_damage)
	burn_timer = max(burn_timer, duration)
	update_status_tint()
	
func apply_curse(extra_multiplier: float, duration: float) -> void:
	if is_dead:
		return
	curse_multiplier = max(curse_multiplier, extra_multiplier)
	curse_timer = max(curse_timer, duration)
	update_status_tint()
	
func update_status_tint() -> void:
	if burn_timer > 0.0 and curse_timer > 0.0:
		animated_sprite.modulate = Color(1.8, 0.55, 1.5)
	elif burn_timer > 0.0:
		animated_sprite.modulate = Color(1.8, 0.75, 0.35)
	elif curse_timer > 0.0:
		animated_sprite.modulate = Color(1.5, 0.5, 2.0)
	else:
		animated_sprite.modulate = Color.WHITE
	
func take_damage(amount: float) -> void:
	if is_dead:
		return
	hp -= amount * curse_multiplier
	if hp <= 0.0:
		die()
	if player != null and player.has_method("play_spell_hit"):
		player.play_spell_hit()
		
func die() -> void:
	is_dead = true
	velocity = Vector2.ZERO
	animated_sprite.modulate = Color.WHITE
	collision_shape.set_deferred("disabled", true)
	drop_xp()
	animated_sprite.play("death")
	
func drop_xp() -> void:
	var shard := SOUL_SHARD_SCENE.instantiate()
	shard.global_position = global_position
	shard.xp_value = xp_reward
	get_parent().call_deferred("add_child", shard)
	
func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite.animation == "death":
		queue_free()
