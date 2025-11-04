extends CharacterBody2D
class_name Bullet

@export var bullet_data: BulletData = null

## Maximum lifetime of the bullet in seconds
@export var max_lifetime: float = 5.0

## Current lifetime of the bullet
var _current_lifetime: float = 0.0

## Adjust the label rotation to keep text upright
func adjust_label_rotation() -> void:
	var label: Label = $Label
	if not label:
		return
	
	# Get the bullet's global rotation and normalize to [-PI, PI]
	var angle = fmod(global_rotation, 2 * PI)
	if angle > PI:
		angle -= 2 * PI
	elif angle < -PI:
		angle += 2 * PI
	
	# Check if text would be upside down (between 90° and 270°, i.e., PI/2 and 3*PI/2)
	# We need to flip the text if the angle is in the range (PI/2, 3*PI/2)
	# Or equivalently: angle > PI/2 or angle < -PI/2
	if angle > PI / 2 or angle < -PI / 2:
		label.rotation = PI
	else:
		label.rotation = 0

## Update the bullet with the bullet data
func set_bullet_data(in_bullet_data: BulletData) -> void:
	bullet_data = in_bullet_data.duplicate()
	update_by_resource()

## Update the collision shape to match the label size
func update_by_resource() -> void:
	# Check whether the bullet data is valid
	if not bullet_data:
		return
	
	# Check child's validation
	var label: Label = $Label
	var collision_shape: CollisionShape2D = $CollisionShape2D
	var scalable_sprite: ScalableSprite = $ScalableSprite
	if not label:
		return
	if not collision_shape:
		return
	if not scalable_sprite:
		return

	# Update the label
	label.text = bullet_data.text
	label.label_settings = bullet_data.label_settings
	
	# If Label hasn't been laid out yet, return
	var label_size: Vector2 = label.size
	if label_size == Vector2.ZERO:
		return
	
	# Set pivot offset to center of label for proper rotation
	label.pivot_offset = label_size / 2
	
	# Get or create RectangleShape2D
	if not collision_shape.shape or not collision_shape.shape is RectangleShape2D:
		collision_shape.shape = RectangleShape2D.new()
	
	# Update collision shape's extents (extents is the distance from the center to the boundary)
	var rect_shape = collision_shape.shape as RectangleShape2D
	rect_shape.extents = label_size / 2
	
	# Clear all collision layers and masks
	collision_layer = 0
	collision_mask = 0
	
	# Set collision properties based on bullet type
	match bullet_data.bullet_type:
		BulletData.BulletType.GOSSIP:
			# GOSSIP: layer (gossip), mask (wall, stone, player, gendan)
			set_collision_layer_value(4, true)
			set_collision_mask_value(1, true)
			set_collision_mask_value(2, true)
			set_collision_mask_value(3, true)
			set_collision_mask_value(5, true)
		BulletData.BulletType.GENDAN:
			# GENDAN: layer (gendan), mask (wall, stone)
			set_collision_layer_value(5, true)
			set_collision_mask_value(1, true)
			set_collision_mask_value(2, true)

	# Update the scalable sprite to match the label size
	scalable_sprite.update_mid_size(label.get_global_rect().size)

func _process(_delta: float) -> void:
	# Do not work in editor
	if Engine.is_editor_hint():
		return
	adjust_label_rotation()
	update_by_resource()

func _physics_process(delta: float) -> void:
	# Do not work in editor
	if Engine.is_editor_hint():
		return

	# Update lifetime and check if bullet should be destroyed
	_current_lifetime += delta
	if _current_lifetime >= max_lifetime:
		queue_free()
		return

	# Check whether the bullet data is valid
	if not bullet_data:
		return
	
	# Move the bullet along its local right direction
	var collision = move_and_collide(transform.x * bullet_data.speed * delta)
	
	# If there's a collision, check if it's the Player and destroy the bullet
	if collision:
		var collider = collision.get_collider()
		if collider is Player:
			collider.decrease_health()
		queue_free()
