extends Node2D

@export var player: Player = null
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func on_qiang_state_changed(qiang_x_active: bool, qiang_y_active: bool) -> void:
	if qiang_x_active and qiang_y_active:
		animation_player.play("xy_scale")
	elif qiang_x_active:
		animation_player.play("x_scale")
	elif qiang_y_active:
		animation_player.play("y_scale")
	else:
		animation_player.play("idle")
	
func _ready() -> void:
	animation_player.play("idle")

func _process(_delta: float) -> void:
	if player and player.has_ability(Player.Ability.Qiang):
		visible = true
	else:
		visible = false
