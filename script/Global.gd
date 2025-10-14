extends Node

# 缓存PlayerAbilities引用
var _player_abilities = null

# 注册PlayerAbilities对象（由PlayerAbilities自己在_ready时调用）
func register_player_abilities(abilities):
	if _player_abilities != null:
		push_error("警告: PlayerAbilities重复注册！已存在: %s, 尝试注册: %s" % [_player_abilities, abilities])
		return
	_player_abilities = abilities

# 注销PlayerAbilities对象（由PlayerAbilities在退出树时调用）
func unregister_player_abilities():
	_player_abilities = null

# 获取场景中的PlayerAbilities对象（O(1)时间复杂度）
func get_player_abilities() -> PlayerAbilities:
	return _player_abilities
