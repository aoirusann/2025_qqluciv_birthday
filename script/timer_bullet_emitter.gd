@tool
extends BulletEmitter

@export var emit_interval: float = 1.0  ## Time between bullet emissions in seconds

func _ready() -> void:
	# Do not work in editor
	if Engine.is_editor_hint():
		return
	# Configure the timer
	var timer: Timer = $Timer
	if timer:
		timer.wait_time = emit_interval
		timer.start()
