extends Node2D
## 这个节点仅在编辑器中存在，运行时会自动移除自身及所有子节点


func _ready() -> void:
	# 如果不是在编辑器中运行（即游戏运行时），则移除此节点
	if not Engine.is_editor_hint():
		queue_free()
