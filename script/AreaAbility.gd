extends Area2D

# 导出变量：进入时赐予的能力 (0=GoatBone)
@export var ability_to_grant: PlayerAbilities.Ability = PlayerAbilities.Ability.GoatBone
# 导出变量：退出时移除的能力 (0=GoatBone)
@export var ability_to_remove: PlayerAbilities.Ability = PlayerAbilities.Ability.GoatBone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 连接信号
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# 当物体进入Area2D时触发
func _on_body_entered(body: Node2D) -> void:
	print("物体进入: ", body.name, " (", body.get_class(), ")")
	
	# 检查是否是玩家（通过组检查）
	if body.is_in_group("player"):
		var player_abilities = Global.get_player_abilities()
		if player_abilities:
			player_abilities.grant_ability(ability_to_grant)


# 当物体离开Area2D时触发
func _on_body_exited(body: Node2D) -> void:
	print("物体离开: ", body.name, " (", body.get_class(), ")")
	
	# 检查是否是玩家（通过组检查）
	if body.is_in_group("player"):
		var player_abilities = Global.get_player_abilities()
		if player_abilities:
			player_abilities.remove_ability(ability_to_remove)
