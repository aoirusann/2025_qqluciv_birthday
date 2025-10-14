extends Camera2D

# 缩放参数
@export_group("Camera Zoom Settings")
@export var scroll_up_to_zoom_in: bool = true               ## 勾选：向上滚动放大；不勾选：向上滚动缩小
@export_range(0.01, 1.0, 0.01) var zoom_speed: float = 0.1  ## 每次滚轮的缩放速度
@export_range(0.1, 2.0, 0.1) var min_zoom: float = 0.5      ## 最小缩放值（最大放大程度）
@export_range(0.5, 10.0, 0.1) var max_zoom: float = 3.0     ## 最大缩放值（最大缩小程度）

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


# 处理输入事件
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var zoom_delta: float = 0.0
		
		# 根据滚轮方向获取缩放增量
		if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
			zoom_delta = zoom_speed if scroll_up_to_zoom_in else -zoom_speed
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
			zoom_delta = -zoom_speed if scroll_up_to_zoom_in else zoom_speed
		
		# 应用缩放
		if zoom_delta != 0.0:
			var new_zoom = zoom + Vector2(zoom_delta, zoom_delta)
			zoom = new_zoom.clamp(Vector2(min_zoom, min_zoom), Vector2(max_zoom, max_zoom))
