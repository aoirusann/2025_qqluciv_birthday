extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 连接信号
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


# 当物体进入Area2D时触发
func _on_body_entered(body: Node2D) -> void:
	print("物体进入: ", body.name, " (", body.get_class(), ")")


# 当物体离开Area2D时触发
func _on_body_exited(body: Node2D) -> void:
	print("物体离开: ", body.name, " (", body.get_class(), ")")
