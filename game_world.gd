extends Node2D

@export var camera_node : Node2D

@export var collision_top : CollisionShape2D
@export var collision_left : CollisionShape2D
@export var collision_bottom : CollisionShape2D
@export var collision_right : CollisionShape2D


@export var track_mouse := true
@export var cam_speed := 2
@export var movement_speed := 3

func _physics_process(delta: float) -> void:
		if Input.is_action_pressed("move_camera"):
			var cam_movement_modifier := Vector2.ZERO
			var mouse_pos = get_viewport().get_mouse_position()
			if mouse_pos.x < 32:
				mouse_pos.x = 32
				#position.x -= movement_speed
			if mouse_pos.y < 24:
				position.y -= movement_speed
				cam_movement_modifier.y -= movement_speed
				if mouse_pos.y < 32:
					mouse_pos.y = 32
			if mouse_pos.x > 992:
				mouse_pos.x = 992
				#position.x += movement_speed
			if mouse_pos.y > 536:
				position.y += movement_speed
				cam_movement_modifier.y += movement_speed
				if mouse_pos.y > 544:
					mouse_pos.y = 544
		# countermovement
			var cam_unmod_movement = camera_node.position.move_toward(mouse_pos, cam_speed)
			var cam_total_movement : Vector2 = (camera_node.position 
						  - cam_unmod_movement + cam_movement_modifier)
			
			camera_node.position -= cam_total_movement
			
			collision_left.shape.size.x -= cam_total_movement.x
			collision_left.position.x -= (cam_total_movement.x / 2)
			$WorldArea/CollisionLeft/Sprite2D.scale.x -= cam_total_movement.x
			
			collision_left.shape.size.y -= cam_total_movement.y
			collision_left.position.y -= (cam_total_movement.y / 2)
			$WorldArea/CollisionLeft/Sprite2D.scale.y -= cam_total_movement.y
			
			collision_right.shape.size.x += cam_total_movement.x
			collision_right.position.x -= (cam_total_movement.x / 2)
			$WorldArea/CollisionRight/Sprite2D.scale.x += cam_total_movement.x
			
			collision_right.shape.size.y += cam_total_movement.y
			collision_right.position.y -= (cam_total_movement.y / 2)
			$WorldArea/CollisionRight/Sprite2D.scale.y += cam_total_movement.y
			
			collision_bottom.shape.size.x -= cam_total_movement.x
			collision_bottom.position.x -= (cam_total_movement.x / 2)
			$WorldArea/CollisionBottom/Sprite2D.scale.x -= cam_total_movement.x
			
			collision_bottom.shape.size.y += cam_total_movement.y
			collision_bottom.position.y -= (cam_total_movement.y / 2)
			$WorldArea/CollisionBottom/Sprite2D.scale.y += cam_total_movement.y
			
			collision_top.shape.size.x += cam_total_movement.x
			collision_top.position.x -= (cam_total_movement.x / 2)
			$WorldArea/CollisionTop/Sprite2D.scale.x += cam_total_movement.x
			
			collision_top.shape.size.y -= cam_total_movement.y
			collision_top.position.y -= (cam_total_movement.y / 2)
			$WorldArea/CollisionTop/Sprite2D.scale.y -= cam_total_movement.y
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		pass
			
	
	
