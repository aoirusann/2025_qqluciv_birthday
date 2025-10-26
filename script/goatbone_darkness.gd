extends CanvasModulate

func _process(_delta: float) -> void:
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var player = players[0] as Player
		if player and player.has_ability(Player.Ability.GoatBone):
			visible = false
			return
	visible = true
