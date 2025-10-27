extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 连接动画完成信号
	animation_player.animation_finished.connect(_on_animation_finished)
	# 播放 bomb 动画
	animation_player.play("bomb")


# 动画播放完成时的回调
func _on_animation_finished(anim_name: String) -> void:
	if anim_name == "bomb":
		# 销毁自身
		queue_free()
