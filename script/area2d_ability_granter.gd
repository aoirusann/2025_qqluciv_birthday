class_name Area2D_AbilityGranter
extends Area2D_ForPlayer

## 进入时赐予的能力
@export var ability_to_grant: Player.Ability = Player.Ability.GoatBone

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()  # 调用父类的_ready，确保body_entered信号被连接
	# 连接信号
	player_entered.connect(_on_player_entered)

func _process(_delta: float) -> void:
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0] as Player
		if player and player.has_ability(ability_to_grant):
			visible = false
			return
	visible = true

# 当玩家进入Area2D时触发
func _on_player_entered(player: Player) -> void:
	player.grant_ability(ability_to_grant)
