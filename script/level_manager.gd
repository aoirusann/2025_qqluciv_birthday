class_name LevelManager
extends Node

# Export variables
@export var level_complete_dialog: PackedScene =  null
@export var levels: Array[PackedScene] = []
@export var title_level: PackedScene = null
@export var gameclear_level: PackedScene = null

var current_level_instance: Node = null
var current_level_index: int = -1

func _ready():
	if title_level != null:
		current_level_index = -1
		current_level_instance = title_level.instantiate()
		current_level_instance.level_completed.connect(load_next_level)
		add_child(current_level_instance)
	else:
		current_level_index = 0
		load_level(current_level_index)

func load_level(value: int):
	# Validate new index
	if value < -1 or value >= levels.size():
		push_warning("LevelManager: Invalid level index " + str(value))
		return

	# Unload current level if exists
	if current_level_instance != null:
		current_level_instance.queue_free()
		current_level_instance = null
	
	# Update index
	current_level_index = value
	
	# Load new level if index is valid
	if current_level_index >= 0 and current_level_index < levels.size():
		# Instantiate level
		current_level_instance = levels[current_level_index].instantiate()
		# Add level to scene
		add_child(current_level_instance)

func call_level_complete_dialog():
	if current_level_index < levels.size() - 1:
		var dialog: LevelCompleteDialog = level_complete_dialog.instantiate()
		add_child(dialog)
		dialog.show_dialog()
		dialog.yes_pressed.connect(load_next_level)
	else:
		load_next_level()

func load_next_level():
	var bullets = get_tree().get_nodes_in_group("bullet")
	for bullet in bullets:
		bullet.queue_free()

	current_level_index += 1
	if current_level_index < levels.size():
		load_level(current_level_index)
	else:
		if current_level_instance != null:
			current_level_instance.queue_free()
			current_level_instance = null
		if gameclear_level != null:
			current_level_instance = gameclear_level.instantiate()
			add_child(current_level_instance)
		
