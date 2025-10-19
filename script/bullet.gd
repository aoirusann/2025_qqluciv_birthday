@tool
extends CharacterBody2D

@onready var label: Label = $Label
@onready var collision_shape: CollisionShape2D = $CollisionShape2D

@export var speed: float = 200.0

@export var text: String:
	get:
		if label:
			return label.text
		else:
			return ""
	set(value):
		if label:
			label.text = value

## Change the text of the bullet
func change_text(in_text: String) -> void:
	label.text = in_text

## Change the speed of the bullet
func change_speed(in_speed: float) -> void:
	speed = in_speed

func _ready() -> void:
	# Since label may resized before bullet is ready, we need to call _on_label_resized here to update the collision shape
	_on_label_resized()

## When the label is resized, update the collision shape to match the label size
func _on_label_resized() -> void:
	if not label:
		return
	var label_size: Vector2 = label.size
	
	# 如果Label还没有layout，返回
	if label_size == Vector2.ZERO:
		return
	
	# 获取或创建RectangleShape2D
	if not collision_shape:
		return
	if not collision_shape.shape or not collision_shape.shape is RectangleShape2D:
		collision_shape.shape = RectangleShape2D.new()
	
	# 更新collision shape的extents（extents是从中心到边界的距离）
	var rect_shape = collision_shape.shape as RectangleShape2D
	rect_shape.extents = label_size / 2

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	
	# Move the bullet along its local right direction
	var collision = move_and_collide(transform.x * speed * delta)
	
	# If there's a collision, check if it's the Player and destroy the bullet
	if collision:
		var collider = collision.get_collider()
		if collider is Player:
			collider.decrease_health()
		queue_free()
