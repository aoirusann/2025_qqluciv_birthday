class_name Area2D_Goal
extends Area2D_ForPlayer

func _ready() -> void:
	super._ready()
	player_entered.connect(_on_player_entered)

func _on_player_entered(_player: Player) -> void:
	print("Area2D_Goal: player entered")
	var level_managers = get_tree().get_nodes_in_group("level_manager")
	if level_managers.size() < 1:
		return
	var level_manager = level_managers[0] as LevelManager
	if level_manager:
		level_manager.call_level_complete_dialog()
