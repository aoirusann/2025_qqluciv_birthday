extends CharacterBody2D
class_name Player

signal trigger_duck

@export_group("Player Movement")
@export_range(10.0, 1000.0, 10.0) var SPEED = 300.0

@onready var player_abilities: PlayerAbilities = $PlayerAbilities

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
		if has_ability(PlayerAbilities.Ability.Duck):
			trigger_duck.emit()
	
## 为该Player拥有的PlayerAbilities赋予能力
func grant_ability(ability: PlayerAbilities.Ability):
	if (player_abilities):
		player_abilities.grant_ability(ability)

## 检查该Player是否拥有某个能力
func has_ability(ability: PlayerAbilities.Ability) -> bool:
	return player_abilities.has_ability(ability)
