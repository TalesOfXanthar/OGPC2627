extends Node2D

@export var picture_node : Node2D
@export var cam_sub_viewport : Node2D
@export var main_camera : Camera2D
@export var viewport_collider : Area2D

@export var fish_in_camera := []

@export var track_mouse := true
@export var cam_speed := 150
@export var movement_speed := 5

var let_picture_catch_up := false

func _ready() -> void:
	viewport_collider.body_entered.connect(_fish_entered)
	viewport_collider.body_exited.connect(_fish_exited)
	
func _fish_entered(fish) -> void:
	# Gets the node body (fish) that entered the area2d in the viewport
	# Use node metadata to get fish name
	fish_in_camera.append(fish.get_meta("fish_name"))
	
func _fish_exited(fish) -> void:
	fish_in_camera.erase(fish.get_meta("fish_name"))
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("take_picture"):
		print(fish_in_camera)
	Input.get_vector("move_left", "move_right", "move_up", "move_down")

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("move_camera"):
		var cam_movement_modifier := Vector2.ZERO
		var mouse_pos = get_viewport().get_mouse_position()
		var global_mouse_pos = picture_node.get_global_mouse_position()
		var relative_picture_position = picture_node.position - main_camera.position
		var can_move := true
		
			# note to self: Take gloabl_camera's global position, add like half the window size, then subtract half
			# of picture nodes size in that dimension to see if can move or not
		
		
		if mouse_pos.x < 40:
			correct_for_limit(-1, 0, 512)
		if mouse_pos.y < 40:
			correct_for_limit(-1, 1, 288)
		if mouse_pos.x > 984:
			correct_for_limit(1, 0, 512)
		if mouse_pos.y > 536:
			correct_for_limit(1, 1, 288)
			
		if relative_picture_position.x < -480:
			picture_node.position.x = main_camera.position.x - 480
			can_move = false
		if relative_picture_position.x > 480:
			picture_node.position.x = main_camera.position.x + 480
			can_move = false
		if relative_picture_position.y > 256:
			picture_node.position.x = main_camera.position.x + 256
			can_move = false
		if relative_picture_position.y < -256:
			picture_node.position.x = main_camera.position.x - 256
			can_move = false
		
	# countermovement
		var cam_unmod_movement = picture_node.position.move_toward(global_mouse_pos, cam_speed)
		var cam_total_movement : Vector2 = (picture_node.position - cam_unmod_movement)
		
		if can_move or let_picture_catch_up:
			picture_node.position -= cam_total_movement
			cam_sub_viewport.position -= cam_total_movement


## x = 0, y = 1, sign = +/- 1 for upper/lower bounding box
## If needs to check less than, checks if the greater than condition is not
## true, and then checks to see if it should be checking for less than (-1)
func correct_for_limit(sign : int, x_or_y : int, amount):
	if main_camera.position[x_or_y] - (amount * sign) > picture_node.position[x_or_y] && sign == -1:
		main_camera.position[x_or_y] += (movement_speed * sign)
	elif main_camera.position[x_or_y] - (amount * sign) < picture_node.position[x_or_y] && sign == 1:
		main_camera.position[x_or_y] += (movement_speed * sign)
	else:
		let_picture_catch_up = true
