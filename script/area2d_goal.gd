class_name Area2D_Goal
extends Area2D_ForPlayer

func _ready() -> void:
	super._ready()
	player_entered.connect(_on_player_entered)

func _on_player_entered(_player: Player) -> void:
	print("Area2D_Goal: player entered")
	var level_manager = get_tree().get_nodes_in_group("level_manager")[0] as LevelManager
	level_manager.call_level_complete_dialog()
