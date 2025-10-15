extends Node2D
class_name Level

signal level_completed()

func on_level_completed():
	print("Level completed")
	level_completed.emit()
