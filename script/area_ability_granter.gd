extends Area2D_ForPlayer

## 进入时赐予的能力
@export var ability_to_grant: Player.Ability = Player.Ability.GoatBone

## 表示应当将能力赐予某个玩家的信号，ability参数为被赐予的能力类型
signal ability_grant(ability: Player.Ability)

## 赐予能力
func grant_ability() -> void:
	ability_grant.emit(ability_to_grant)
