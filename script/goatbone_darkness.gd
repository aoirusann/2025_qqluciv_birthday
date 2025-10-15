extends CanvasModulate

@export var player: Player = null

func _process(_delta: float) -> void:
	if player and player.has_ability(PlayerAbilities.Ability.GoatBone):
		visible = false
	else:
		visible = true
