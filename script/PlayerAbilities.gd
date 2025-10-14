extends Node

enum Ability {
	DOUBLE_JUMP,
	DASH,
	WALL_CLIMB,
	FIREBALL
}

var abilities: Dictionary = {
	Ability.DOUBLE_JUMP: false,
	Ability.DASH: false,
	Ability.WALL_CLIMB: false,
	Ability.FIREBALL: false,
}

signal ability_granted(ability: Ability) # 信号的参数类型也用枚举

func grant_ability(ability: Ability):
	if abilities.has(ability) and not abilities[ability]:
		abilities[ability] = true
		ability_granted.emit(ability)
		print("获得了能力: ", Ability.keys()[ability]) # 打印出能力的名称字符串

func has_ability(ability: Ability) -> bool:
	return abilities.get(ability, false)
