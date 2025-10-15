extends Node2D

@export var level_complete_dialog: LevelCompleteDialog = null;

func on_level_completed():
	print("Level completed")
	if (level_complete_dialog):
		level_complete_dialog.show_dialog()
