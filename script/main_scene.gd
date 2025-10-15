extends Node2D

func load_first_level():
	var level_manager = $LevelManager
	if level_manager:
		level_manager.load_next_level()
