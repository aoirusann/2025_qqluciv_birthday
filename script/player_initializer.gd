extends Node

@export var abilities_to_grant: Array[Player.Ability] = []

var granted: bool =false

func _process(_delta) -> void:
	if not granted:
		var players = get_tree().get_nodes_in_group("player")
		if players.size() > 0:
			var player = players[0] as Player
			if not player:
				return
			for ability in abilities_to_grant:
				player.grant_ability(ability)
			granted = true
