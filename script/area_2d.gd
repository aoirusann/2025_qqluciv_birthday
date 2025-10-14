extends Node

# 导出变量：进入时赐予的能力 (0=GoatBone)
@export var ability_to_grant: PlayerAbilities.Ability = PlayerAbilities.Ability.GoatBone

func grant_ability() -> void:
	var player_abilities = Global.get_player_abilities()
	if player_abilities:
		player_abilities.grant_ability(ability_to_grant)
