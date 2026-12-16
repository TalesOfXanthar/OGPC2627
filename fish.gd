extends Node2D

@export var fish_name := "salmon"

func _ready() -> void:
	set_meta("fish_name", fish_name)

func _physics_process(delta: float) -> void:
	position.x += randi_range(-2, 2)
