extends Node

@export var abilities_to_grant: Array[Player.Ability] = []

func on_player_ready() -> void:
	var player: Player = get_node("../Player")
	if not player:
		return
	for ability in abilities_to_grant:
		player.grant_ability(ability)
		print("赋予能力: %s" % Player.ABILITY_NAMES[ability])
