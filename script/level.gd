extends Node2D

@export var level_complete_dialog: LevelCompleteDialog;

func on_level_completed():
	level_complete_dialog.show_dialog()
