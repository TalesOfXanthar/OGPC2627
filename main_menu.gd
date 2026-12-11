extends Control

@export var play_button : Button
func _ready() -> void:
	play_button.pressed.connect(play_button_pressed)
	
func play_button_pressed() -> void:
	hide()
