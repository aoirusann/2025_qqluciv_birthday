extends CanvasLayer
class_name LevelCompleteDialog

# signals
signal yes_pressed

func _ready():
	# hide dialog initially
	hide()
	# connect signals
	$Panel/VBoxContainer/YesButton.pressed.connect(_on_yes_button_pressed)

func _on_yes_button_pressed():
	# resume game
	get_tree().paused = false
	# send signal
	emit_signal("yes_pressed")
	# hide dialog to avoid duplicated clicks
	hide()

func show_dialog():
	show()
	# pause game
	get_tree().paused = true
