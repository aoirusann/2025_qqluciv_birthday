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
	
	# Adjust bullet position after it's added to the scene tree
	# Offset the bullet along the emitter's local x-axis by half of the bullet's width
	_adjust_bullet_position.call_deferred(bullet)
	
	# Move to next bullet data (loop)
	current_index = (current_index + 1) % bullet_data_array.size()

## Adjust bullet position to offset it along emitter's local x-axis
## by half of the bullet's width
func _adjust_bullet_position(bullet: Bullet) -> void:
	if not is_instance_valid(bullet):
		return
	
	# Force update the bullet to ensure label is laid out
	bullet.update_by_resource()
	
	# Get the bullet's label to determine its size
	var label: Label = bullet.get_node("Label")
	if not label:
		return
	
	# Get the bullet's width (x-axis length)
	var bullet_width: float = label.size.x
	
	# If the label hasn't been laid out yet, try again next frame
	if bullet_width == 0:
		_adjust_bullet_position.call_deferred(bullet)
		return
	
	# Calculate offset: half of bullet's width along emitter's local x-axis (1,0)
	var local_offset: Vector2 = Vector2.RIGHT * (bullet_width / 2.0)
	var global_offset: Vector2 = local_offset.rotated(global_rotation)
	
	# Apply the offset to bullet's position
	bullet.global_position += global_offset
