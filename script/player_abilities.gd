extends Node
class_name PlayerAbilities

enum Ability {
	GoatBone,
	Duck,
}

const ABILITY_NAMES: Dictionary = {
	Ability.GoatBone: "羊头",
	Ability.Duck: "小黄鸭",
}

var abilities_status: Dictionary = {
	Ability.GoatBone: false,
	Ability.Duck: false,
}


signal ability_granted(ability: Ability)
signal ability_removed(ability: Ability)

func grant_ability(ability: Ability):
	if abilities_status.has(ability) and not abilities_status[ability]:
		abilities_status[ability] = true
		ability_granted.emit(ability)
		print("获得了能力: ", ABILITY_NAMES[ability])

func remove_ability(ability: Ability):
	if abilities_status.has(ability) and abilities_status[ability]:
		abilities_status[ability] = false
		ability_removed.emit(ability)
		print("失去了能力: ", ABILITY_NAMES[ability])

func has_ability(ability: Ability) -> bool:
	return abilities_status.get(ability, false)
