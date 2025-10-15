extends PointLight2D

@export var player_abilities: PlayerAbilities = null

func _process(_delta: float) -> void:
	if player_abilities and player_abilities.has_ability(PlayerAbilities.Ability.GoatBone):
		visible = false
	else:
		visible = true
