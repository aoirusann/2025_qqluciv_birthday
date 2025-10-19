@tool
extends Resource
class_name BulletData

var _speed: float = 200.0
@export var speed: float:
	get:
		return _speed
	set(value):
		if _speed != value:
			_speed = value
			emit_changed()

var _text: String = "ABCD"
@export var text: String:
	get:
		return _text
	set(value):
		if _text != value:
			_text = value
			emit_changed()