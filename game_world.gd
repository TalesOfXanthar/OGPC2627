extends Node2D

@export var picture_node : Node2D
@export var cam_sub_viewport : Camera2D
@export var main_camera : Camera2D

#@export var collision_top : CollisionShape2D
#@export var collision_left : CollisionShape2D
#@export var collision_bottom : CollisionShape2D
#@export var collision_right : CollisionShape2D




@export var track_mouse := true
@export var cam_speed := 6
@export var movement_speed := 2

func _physics_process(delta: float) -> void:
		if Input.is_action_pressed("move_camera"):
			var cam_movement_modifier := Vector2.ZERO
			var mouse_pos = get_viewport().get_mouse_position()
			var global_mouse_pos = picture_node.get_global_mouse_position()
			if mouse_pos.x < 40:
				if picture_node.position.x < 984:
					main_camera.position.x -= movement_speed
					cam_movement_modifier.x -= movement_speed
				if mouse_pos.x < 32:
					mouse_pos.x = 32
			if mouse_pos.y < 40:
				if picture_node.position.y < 536:
					main_camera.position.y -= movement_speed
					cam_movement_modifier.y -= movement_speed
				if mouse_pos.y < 32:
					mouse_pos.y = 32
			if mouse_pos.x > 984:
				if picture_node.position.x > 40:
					main_camera.position.x += movement_speed
					cam_movement_modifier.x += movement_speed
				if mouse_pos.x > 992:
					mouse_pos.x = 992
			if mouse_pos.y > 536:
				if picture_node.position.y > 40:
					main_camera.position.y += movement_speed
					cam_movement_modifier.y += movement_speed
				if mouse_pos.y > 544:
					mouse_pos.y = 544
		# countermovement
			var cam_unmod_movement = picture_node.position.move_toward(global_mouse_pos, cam_speed)
			var cam_total_movement : Vector2 = (picture_node.position 
						  - cam_unmod_movement + cam_movement_modifier)
			
			
			picture_node.position -= cam_total_movement
			cam_sub_viewport.position -= cam_total_movement
			
			#collision_left.shape.size.x -= cam_total_movement.x
			#collision_left.position.x -= (cam_total_movement.x / 2)
			#$WorldArea/CollisionLeft/Sprite2D.scale.x -= cam_total_movement.x
			
			#collision_left.shape.size.y -= cam_total_movement.y
			#collision_left.position.y -= (cam_total_movement.y / 2)
			#$WorldArea/CollisionLeft/Sprite2D.scale.y -= cam_total_movement.y
			
			#collision_right.shape.size.x += cam_total_movement.x
			#collision_right.position.x -= (cam_total_movement.x / 2)
			#$WorldArea/CollisionRight/Sprite2D.scale.x += cam_total_movement.x
			
			#collision_right.shape.size.y += cam_total_movement.y
			#collision_right.position.y -= (cam_total_movement.y / 2)
			#$WorldArea/CollisionRight/Sprite2D.scale.y += cam_total_movement.y
			
			#collision_bottom.shape.size.x -= cam_total_movement.x
			#collision_bottom.position.x -= (cam_total_movement.x / 2)
			#$WorldArea/CollisionBottom/Sprite2D.scale.x -= cam_total_movement.x
			
			#collision_bottom.shape.size.y += cam_total_movement.y
			#collision_bottom.position.y -= (cam_total_movement.y / 2)
			#$WorldArea/CollisionBottom/Sprite2D.scale.y += cam_total_movement.y
			
			#collision_top.shape.size.x += cam_total_movement.x
			#collision_top.position.x -= (cam_total_movement.x / 2)
			#$WorldArea/CollisionTop/Sprite2D.scale.x += cam_total_movement.x
			
			#collision_top.shape.size.y -= cam_total_movement.y
			#collision_top.position.y -= (cam_total_movement.y / 2)
			#$WorldArea/CollisionTop/Sprite2D.scale.y -= cam_total_movement.y
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		pass

	
