extends Node

@export var abilities_to_grant: Array[Player.Ability] = []

func _ready() -> void:
	var player: Player = get_node("../Player")
	if not player:
		return
	for ability in abilities_to_grant:
		player.grant_ability(ability)
