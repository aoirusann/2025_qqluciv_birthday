extends RigidBody2D

@onready var initial_position: Vector2 = global_position
@onready var initial_rotation: float = global_rotation

var should_teleport = false

func reset_to_initial():
	# 4. 检查自己是否真的是一个场景实例
	#    (如果你只是在主场景随手添加了一个节点，没有保存成tscn，这里会为空)
	if self.scene_file_path.is_empty():
		print("错误：此 RigidBody2D 不是一个已保存的场景实例，无法重置。")
		return

	# 5. 加载自己的场景文件
	var my_scene = load(self.scene_file_path)
	if not my_scene:
		print("错误：加载场景文件失败：", self.scene_file_path)
		return
		
	# 6. 获取自己的父节点
	var parent = get_parent()
	if not is_instance_valid(parent):
		print("错误：没有父节点，无法重置。")
		return

	# --- 开始替换 ---
	
	# 7. 实例化一个新的“自己”
	var new_instance = my_scene.instantiate()
	
	new_instance.global_position = initial_position
	new_instance.global_rotation = initial_rotation
	
	# 8. 将新的实例添加到父节点（它会出现在(0,0)位置）
	parent.add_child(new_instance)
	
	# 10. 销毁“旧”的自己
	self.queue_free()
