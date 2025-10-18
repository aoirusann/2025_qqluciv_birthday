class_name Area2D_ForPlayer
extends Area2D

signal player_entered(player: Node2D)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 连接信号
	body_entered.connect(_on_body_entered)

# 当物体进入Area2D时触发
func _on_body_entered(body: Node2D) -> void:
	# 检查是否是玩家（通过组检查）
	if body.is_in_group("player"):
		player_entered.emit(body)
