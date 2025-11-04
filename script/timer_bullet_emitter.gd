class_name TimerBulletEmitter
extends BulletEmitter

@export var emit_interval: float = 1.0  ## Time between bullet emissions in seconds
@export var emit_offset: float = 0.0  ## Delay before first emission in seconds

func _ready() -> void:
	register_timer()

func register_timer() -> void:
	# Configure the timer
	var timer: Timer = $Timer
	if timer:
		timer.wait_time = emit_interval
		# If there's an offset, delay the start
		if emit_offset > 0.0:
			# Use a callback after the offset time to start the actual timer
			await get_tree().create_timer(emit_offset).timeout
		# Emit the first bullet immediately
		emit_bullet()
		# Start the timer
		timer.start()

func unregister_timer() -> void:
	var timer: Timer = $Timer
	if timer:
		timer.stop()
