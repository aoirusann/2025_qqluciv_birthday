extends Node

# Export variables
@export var level_complete_dialog: LevelCompleteDialog = null
@export var levels: Array[PackedScene] = []

# Private backing fields
var _current_level_index: int = -1
var _current_level_instance: Node = null

# Current level index property with getter/setter
@export var current_level_index: int:
	get:
		return _current_level_index
	set(value):
		# Unload current level if exists
		if _current_level_instance != null:
			_current_level_instance.queue_free()
			_current_level_instance = null
		
		# Validate new index
		if value < -1 or value >= levels.size():
			push_warning("LevelManager: Invalid level index " + str(value))
			return
		
		# Update index
		_current_level_index = value
		
		# Load new level if index is valid
		if _current_level_index >= 0 and _current_level_index < levels.size():
			# Instantiate level
			_current_level_instance = levels[_current_level_index].instantiate()
			# Connect level completed signal to level complete dialog
			if level_complete_dialog:
				_current_level_instance.level_completed.connect(level_complete_dialog.show_dialog)
			# Add level to scene
			add_child(_current_level_instance)

func _ready():
	# Trigger loading current level
	current_level_index = _current_level_index

# Load next level method
func load_next_level():
	if _current_level_index == -1:
		# No level loaded, load first level
		current_level_index = 0
	elif _current_level_index + 1 < levels.size():
		# Load next level
		current_level_index = _current_level_index + 1
	# If no more levels, do nothing (all levels completed)
