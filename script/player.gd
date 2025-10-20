extends CharacterBody2D
class_name Player

# Ability enum and constants (from PlayerAbilities)
enum Ability {
	GoatBone,
	Duck,
	Bear,
	Aghost,
}

const ABILITY_NAMES: Dictionary = {
	Ability.GoatBone: "羊头",
	Ability.Duck: "小黄鸭",
	Ability.Bear: "黑白熊",
	Ability.Aghost: "一狗",
}

signal trigger_duck
signal health_is_zero
signal ability_granted(ability: Ability)
signal ability_removed(ability: Ability)

@export_group("Player Movement")
@export_range(10.0, 1000.0, 10.0) var SPEED = 300.0

# Health management
@export_group("Player Health")
@export_range(1, 20, 1) var MAX_HEALTH: int = 1
var health: int = MAX_HEALTH

# Ability management
var abilities_status: Dictionary = {
	Ability.GoatBone: false,
	Ability.Duck: false,
	Ability.Bear: false,
	Ability.Aghost: false,
}

# Data need memo
@onready var initial_position: Vector2 = global_position

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	
	if direction_x:
		velocity.x = direction_x * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction_y:
		velocity.y = direction_y * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _input(event: InputEvent) -> void:
	# 检测空格键按下
	if event.is_action_pressed("ui_accept"):
		# 如果玩家拥有小黄鸭能力，则触发小黄鸭能力
		if has_ability(Ability.Duck):
			trigger_duck.emit()

## 赋予该Player一个能力
func grant_ability(ability: Ability):
	if abilities_status.has(ability) and not abilities_status[ability]:
		abilities_status[ability] = true
		ability_granted.emit(ability)
		print("获得了能力: ", ABILITY_NAMES[ability])

## 移除该Player的一个能力
func remove_ability(ability: Ability):
	if abilities_status.has(ability) and abilities_status[ability]:
		abilities_status[ability] = false
		ability_removed.emit(ability)
		print("失去了能力: ", ABILITY_NAMES[ability])

## 检查该Player是否拥有某个能力
func has_ability(ability: Ability) -> bool:
	return abilities_status.get(ability, false)

## 扣除玩家生命值，当生命值归零时发送信号
func decrease_health() -> void:
	# Try to decrease aghost's health instead
	var aghost: Aghost = $Aghost
	if aghost:
		if aghost.decrease_health():
			# Succeed, just return
			return
	# Otherwise, decrease player's health
	health -= 1
	print("玩家生命值降低1: ", health)
	# 检查health是否归零
	if health <= 0:
		# 已归零，触发死亡
		health = MAX_HEALTH # recover health
		global_position = initial_position # recover position
		health_is_zero.emit() # send signal
		print("玩家生命值归零") # debug info
