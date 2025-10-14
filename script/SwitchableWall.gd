extends TileMapLayer


func enable_layer():
	# 绘制
	visible = true;
	# 碰撞
	enabled = true;
	
func disable_layer():
	# 绘制
	visible = false;
	# 碰撞
	enabled = false;
