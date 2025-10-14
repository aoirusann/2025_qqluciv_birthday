extends CanvasModulate


func _process(_delta: float) -> void:
	var player_abilities = Global.get_player_abilities();
	if player_abilities.has_ability(PlayerAbilities.Ability.GoatBone):
		visible = false
	else:
		visible = true
