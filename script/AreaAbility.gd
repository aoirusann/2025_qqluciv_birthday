extends Area2D_ForPlayer

# 导出变量：进入时赐予的能力 (0=GoatBone)
@export var ability_to_grant: PlayerAbilities.Ability = PlayerAbilities.Ability.GoatBone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 连接信号
	player_entered.connect(_on_player_entered)

# 当物体进入Area2D时触发
func _on_player_entered(_player: Node2D) -> void:
	var player_abilities = Global.get_player_abilities()
	if player_abilities:
		player_abilities.grant_ability(ability_to_grant)
