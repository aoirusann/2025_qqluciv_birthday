extends CanvasLayer
class_name LevelCompleteDialog

# signals
signal yes_pressed

func _ready():
	# connect signals
	$Panel/VBoxContainer/YesButton.pressed.connect(_on_yes_button_pressed)

func _on_yes_button_pressed():
	# resume game
	get_tree().paused = false
	# send signal
	emit_signal("yes_pressed")
	# destroy sefl
	queue_free()

func show_dialog():
	# pause game
	get_tree().paused = true
