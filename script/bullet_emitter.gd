class_name BulletEmitter
extends Node2D

@export var bullet_data_array: Array[BulletData] = []
@export var bullet_scene: PackedScene = preload("res://scenes/bullet.tscn")

var current_index: int = 0

## Emit a bullet from this emitter
## Call this method externally to trigger bullet emission
func emit_bullet() -> void:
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
	
	# Set bullet's global position and rotation to match the emitter
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	
	# Add bullet to the root
	# Note: to avoid transform problem, must set as the root's child
	get_tree().root.add_child.call_deferred(bullet)
	
	# Move to next bullet data (loop)
	current_index = (current_index + 1) % bullet_data_array.size()
