class_name LeftClickBulletEmitter
extends BulletEmitter

@export var player: Player = null
@export var cooldown: float = 0.5  # 发射冷却时间（秒）

var _last_emit_time: float = -INF  # 上次发射的时间

func _input(event: InputEvent) -> void:
	# Do not work in editor
	if Engine.is_editor_hint():
		return

	# Check if the player is valid and has the ability of Bear
	if not player:
		return
	if not player.has_ability(Player.Ability.Bear):
		return
	
	# Check if the event is a left mouse button click
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
			# Check cooldown
			var current_time := Time.get_ticks_msec() / 1000.0
			if current_time - _last_emit_time < cooldown:
				return  # Still in cooldown period
			
			# Get the mouse click position in global coordinates
			var click_position := get_global_mouse_position()
			
			# Calculate the direction vector from emitter to click position
			var direction := click_position - global_position
			
			# Calculate the angle from the right vector (1,0) to the direction vector
			var angle := direction.angle()
			
			# Rotate the emitter to face the click position
			global_rotation = angle
			
			# Emit the bullet
			emit_bullet()
			
			# Update last emit time
			_last_emit_time = current_time
