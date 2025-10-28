extends Node2D
class_name Aghost

@export var player: Player = null
@export var MAX_HEALTH: int = 1
@export var INVINCIBLE_DURATION: float = 0.5
@export var REVIVE_DELAY: float = 3.0
var health: int = MAX_HEALTH
var enabled: bool = false
var is_invincible: bool = false
var is_dead: bool = false

@onready var animation_player: AnimationPlayer = $AnimationPlayer

## Reduce health if possible, return true if successful, return false if failed
func decrease_health() -> bool:
	# Check if enabled
	if not enabled:
		return false
	# Check if invincible
	if is_invincible:
		return true
	# Check if health is enough
	if health <= 0:
		return false
	# Decrease health
	health -= 1
	print("一狗生命值降低1: ", health)
	# Check if dead
	if health <= 0:
		_enter_invincible_state()
	return true

## Enter invincible state when health reaches zero
func _enter_invincible_state() -> void:
	is_invincible = true
	print("一狗进入无敌状态")
	# Play invincible animation
	animation_player.play("invincible")
	# Wait for invincible duration
	await get_tree().create_timer(INVINCIBLE_DURATION).timeout
	_enter_death_state()

## Enter death state after invincible state ends
func _enter_death_state() -> void:
	is_invincible = false
	is_dead = true
	# Play die animation
	animation_player.play("die")
	print("一狗进入死亡状态")
	# Wait for revive delay
	await get_tree().create_timer(REVIVE_DELAY).timeout
	revive()

## Revive the Aghost: restore health to maximum
func revive() -> void:
	is_dead = false
	# Play alive animation
	animation_player.play("alive")
	print("一狗复活")
	# Recover health to maximum
	health = MAX_HEALTH

## Enable the Aghost: make it visible and enabled
func enable() -> void:
	visible = true
	enabled = true

## Disable the Aghost: make it invisible and disabled
func disable() -> void:
	visible = false
	enabled = false

func _ready() -> void:
	animation_player.play("alive")

func _process(_delta: float) -> void:
	if player and player.has_ability(Player.Ability.Aghost):
		enable()
	else:
		disable()
