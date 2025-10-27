class_name Area2D_Goal
extends Area2D_ForPlayer

func _ready() -> void:
	super._ready()
	player_entered.connect(_on_player_entered)

func _on_player_entered(_player: Player) -> void:
	print("Level completed")
