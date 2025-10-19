@tool
extends Node2D
class_name BulletEmitter

@export var bullet_data_array: Array[BulletData] = []
@export var emit_interval: float = 1.0  ## Time between bullet emissions in seconds
@export var bullet_scene: PackedScene = preload("res://scenes/bullet.tscn")

@export_group("Editor Visualization")
@export var arrow_length: float = 50.0  ## Length of the editor arrow
@export var arrow_color: Color = Color.YELLOW
@export var arrow_width: float = 3.0
@export var arrow_head_size: float = 15.0

var current_index: int = 0
var timer: Timer

func _ready() -> void:
	# Only create timer in game mode, not in editor
	if not Engine.is_editor_hint():
		# Create and configure the timer
		timer = Timer.new()
		timer.wait_time = emit_interval
		timer.timeout.connect(_on_timer_timeout)
		add_child(timer)
		timer.start()

func _process(_delta: float) -> void:
	# Keep redrawing in editor to reflect property changes
	if Engine.is_editor_hint():
		queue_redraw()

func _draw() -> void:
	# Only draw arrow in editor
	# if not Engine.is_editor_hint():
		# return
	
	# Draw main arrow line (pointing right)
	draw_line(Vector2(-arrow_length/2, 0), Vector2(arrow_length/2, 0), arrow_color, arrow_width)
	
	# Draw arrow head (two lines forming a triangle)
	var arrow_tip := Vector2(arrow_length/2, 0)
	draw_line(arrow_tip, arrow_tip + Vector2(-arrow_head_size, -arrow_head_size * 0.6), arrow_color, arrow_width)
	draw_line(arrow_tip, arrow_tip + Vector2(-arrow_head_size, arrow_head_size * 0.6), arrow_color, arrow_width)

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
	
	# Set bullet's global position and rotation to match the emitter
	bullet.global_position = global_position
	bullet.global_rotation = global_rotation
	
	# Add bullet to the parent
	get_parent().add_child(bullet)
	
	# Move to next bullet data (loop)
	current_index = (current_index + 1) % bullet_data_array.size()
