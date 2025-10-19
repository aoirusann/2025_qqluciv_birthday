extends Node2D
class_name BulletEmitter

@export var bullet_data_array: Array[BulletData] = []
@export var emit_interval: float = 1.0  ## Time between bullet emissions in seconds
@export var bullet_scene: PackedScene = preload("res://scenes/bullet.tscn")

var current_index: int = 0
var timer: Timer

func _ready() -> void:
	# Create and configure the timer
	timer = Timer.new()
	timer.wait_time = emit_interval
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	timer.start()

func _on_timer_timeout() -> void:
	if bullet_data_array.is_empty():
		return

	# Make sure current_index is not out of bounds
	if current_index >= bullet_data_array.size():
		current_index = 0
	
	# Get the current bullet data
	var bullet_data = bullet_data_array[current_index]
	
	# Create and configure the bullet
	var bullet = bullet_scene.instantiate() as Bullet
	bullet.set_bullet_data(bullet_data)
	
	# Set bullet's position and rotation to match the emitter
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	
	# Add bullet to the scene tree
	add_child(bullet)
	
	# Move to next bullet data (loop)
	current_index = (current_index + 1) % bullet_data_array.size()
