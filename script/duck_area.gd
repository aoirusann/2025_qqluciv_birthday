extends Area2D

@export var impulse_strength: float = 500.0
@export var duck_vfx_scene: PackedScene

func do_impulse_on_stone():
	# 生成duck_vfx特效
	if duck_vfx_scene:
		var vfx_instance = duck_vfx_scene.instantiate()
		vfx_instance.position = Vector2.ZERO
		add_child(vfx_instance)
	
	# 获取区域内所有重叠的物体
	var overlapping_bodies = get_overlapping_bodies()
	
	# 遍历所有物体
	for body in overlapping_bodies:
		# 检查是否在 stone group 中
		if body.is_in_group("stone"):
			# 计算从当前Area2D的中心到stone的方向
			var direction = (body.global_position - global_position).normalized()
			
			# 如果body是RigidBody2D，施加冲量
			if body is RigidBody2D:
				body.apply_central_impulse(direction * impulse_strength)
