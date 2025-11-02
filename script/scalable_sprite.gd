class_name ScalableSprite
extends Node2D

@export var x_margin: float = 5.0
@export var y_margin: float = 5.0

func get_sprite_size(sprite: Sprite2D) -> Vector2:
	if not sprite:
		return Vector2.ZERO
	if not sprite.texture:
		return Vector2.ZERO
	if sprite.region_enabled:
		return sprite.region_rect.size
	return sprite.texture.get_size()

func update_mid_size(new_global_size: Vector2) -> void:
	# Check child's validation
	var head: Sprite2D = $Head
	var mid: Sprite2D = $Mid
	var tail: Sprite2D = $Tail
	if not head:
		return
	if not mid:
		return
	if not tail:
		return

	# Modify new_global_size by margin
	new_global_size.x += x_margin * 2
	new_global_size.y += y_margin * 2

	# Update mid's scale to match new_global_size
	# Calculate the scale ratio based on original texture size
	var mid_texture_size := get_sprite_size(mid)
	var mid_scale := new_global_size / mid_texture_size
	mid.global_scale = mid_scale

	# Update scale and translation of head, tail to match mid's scale
	## 
	##     /---------|-----------------|---------|
	##    /---head---|-------mid-------|--tail---|
	##     \---------|-----------------|---------|
	##        1:1            ?:1           1:1
	##

	## scale
	# Head and tail should have the same height as mid, but maintain their aspect ratio
	var head_texture_size := get_sprite_size(head)
	var tail_texture_size := get_sprite_size(tail)

	var mid_height := new_global_size.y
	head.global_scale.y = mid_height / head_texture_size.y
	head.global_scale.x = head.global_scale.y
	
	tail.global_scale.y = mid_height / tail_texture_size.y
	tail.global_scale.x = tail.global_scale.y

	## translation
	var center := mid.global_position
	var mid_global_size := mid_texture_size * mid.global_scale
	var head_global_size := head_texture_size * head.global_scale
	var tail_global_size := tail_texture_size * tail.global_scale
	
	var half_global_px := mid_global_size.x / 2
	var half_global_hx := head_global_size.x / 2
	var half_global_tx := tail_global_size.x / 2

	# Get local x-axis direction in world space
	var local_x_axis := global_transform.x.normalized()
	
	# Move head and tail along local x-axis
	head.global_position = center + local_x_axis * (half_global_px + half_global_hx)
	tail.global_position = center - local_x_axis * (half_global_px + half_global_tx)
	
