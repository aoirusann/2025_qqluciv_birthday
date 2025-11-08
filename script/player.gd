extends CharacterBody2D
class_name Player

# Ability enum and constants (from PlayerAbilities)
enum Ability {
	GoatBone,
	Duck,
	Bear,
	Aghost,
	Qiang,
}

const ABILITY_NAMES: Dictionary = {
	Ability.GoatBone: "羊头",
	Ability.Duck: "小黄鸭",
	Ability.Bear: "黑白熊",
	Ability.Aghost: "一狗",
	Ability.Qiang: "锵锵",
}

signal trigger_duck
signal health_is_zero
signal ability_granted(ability: Ability)
signal ability_removed(ability: Ability)
signal qiang_state_changed(qiang_x_active: bool, qiang_y_active: bool)

@export_group("Player Movement")
@export_range(10.0, 1000.0, 10.0) var SPEED = 300.0

# Health management
@export_group("Player Health")
@export_range(1, 20, 1) var MAX_HEALTH: int = 1
var health: int = MAX_HEALTH

# Qiang ability
@export_group("Qiang Ability")
@export_range(0.1, 1.0, 0.05) var qiang_scale_factor: float = 0.3
var qiang_x_active: bool = false
var qiang_y_active: bool = false

# Ability management
var abilities_status: Dictionary = {
	Ability.GoatBone: false,
	Ability.Duck: false,
	Ability.Bear: false,
	Ability.Aghost: false,
	Ability.Qiang: false,
}

# Data need memo
@onready var initial_position: Vector2 = global_position
@onready var initial_scale: Vector2 = scale
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var death_dialog: PackedScene = preload("res://scenes/level/death_dialog.tscn")

func _physics_process(_delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	
	# Qiang ability: 根据缩放状态调整移动速度
	var speed_x: float = SPEED * (qiang_scale_factor if qiang_x_active else 1.0)
	var speed_y: float = SPEED * (qiang_scale_factor if qiang_y_active else 1.0)
	
	if direction_x:
		velocity.x = direction_x * speed_x
	else:
		velocity.x = move_toward(velocity.x, 0, speed_x)
	
	if direction_y:
		velocity.y = direction_y * speed_y
	else:
		velocity.y = move_toward(velocity.y, 0, speed_y)

	move_and_slide()
	
	# 根据移动状态切换动画
	var ani_suffix: String
	if velocity.length() > 0:
		ani_suffix = "run"
		animated_sprite.flip_h = direction_x < 0
	else:
		ani_suffix = "idle"

	# 根据能力状态切换动画
	var ani_prefix: String
	var has_goat := has_ability(Ability.GoatBone)
	var has_duck := has_ability(Ability.Duck)
	var has_bear := has_ability(Ability.Bear)
	if not has_goat and not has_duck and not has_bear:
		ani_prefix = ""
	elif has_goat and not has_duck and not has_bear:
		ani_prefix = "goat_"
	elif has_goat and has_duck and not has_bear:
		ani_prefix = "goat_duck_"
	elif has_goat and has_duck and has_bear:
		ani_prefix = "goat_duck_bear_"
	else:
		push_error("Unknown Status: has_goat: %s, has_duck: %s, has_bear: %s" % [has_goat, has_duck, has_bear])

	# 播放动画
	var ani_name: String = "%s%s" % [ani_prefix, ani_suffix]
	animated_sprite.play(ani_name)
	# 根据移动方向翻转精灵

func _input(event: InputEvent) -> void:
	# 检测空格键按下
	if event.is_action_pressed("ui_accept"):
		# 如果玩家拥有小黄鸭能力，则触发小黄鸭能力
		if has_ability(Ability.Duck):
			trigger_duck.emit()
	
	# Qiang ability: 按住Shift沿x轴缩小，按住Alt沿y轴缩小
	if has_ability(Ability.Qiang) and event is InputEventKey:
		# Shift键控制x轴缩放
		if event.keycode == KEY_SHIFT:
			if event.pressed and not qiang_x_active:
				qiang_x_active = true
				scale.x = initial_scale.x * qiang_scale_factor
				print("Qiang能力: x轴缩小, 当前scale: ", scale)
				qiang_state_changed.emit(qiang_x_active, qiang_y_active)
			elif not event.pressed and qiang_x_active:
				qiang_x_active = false
				scale.x = initial_scale.x
				print("Qiang能力: x轴恢复, 当前scale: ", scale)
				qiang_state_changed.emit(qiang_x_active, qiang_y_active)

		# Alt键控制y轴缩放
		elif event.keycode == KEY_ALT:
			if event.pressed and not qiang_y_active:
				qiang_y_active = true
				scale.y = initial_scale.y * qiang_scale_factor
				print("Qiang能力: y轴缩小, 当前scale: ", scale)
				qiang_state_changed.emit(qiang_x_active, qiang_y_active)
			elif not event.pressed and qiang_y_active:
				qiang_y_active = false
				scale.y = initial_scale.y
				print("Qiang能力: y轴恢复, 当前scale: ", scale)
				qiang_state_changed.emit(qiang_x_active, qiang_y_active)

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
		if death_dialog:
			var dialog: LevelCompleteDialog = death_dialog.instantiate()
			get_tree().current_scene.add_child(dialog)
			dialog.show_dialog()
		health = MAX_HEALTH # recover health
		global_position = initial_position # recover position
		health_is_zero.emit() # send signal
		print("玩家生命值归零") # debug info
		get_tree().call_group("stone", "reset_to_initial")
		print("所有石头归位")

func reset_to_initial_position():
	global_position = initial_position
	print("Reset player to initial position")
