extends Node2D

var tile_dict
var path
var start = false
var speed = 40

func get_dict(dict):
	tile_dict = dict
func _unhandled_input(_event: InputEvent) -> void:
	pass
	#if Input.is_action_just_pressed("left_click"):
		#
		#var end = get_parent().get_nearest(get_global_mouse_position(),'tile')
		#path = path_finding.run_a_star(tile_dict,end,global_position)
		#start = true
		
func _process(delta: float) -> void:
	
	if start == true:
		if len(path) > 0:
			
			var end_pt = path[0]
			var start_pt = global_position
			var dir = (end_pt - start_pt).normalized()
		
			
			global_position += speed * dir * delta
			
			var dist = sqrt(pow(end_pt.x - start_pt.x,2) + pow(end_pt.y - start_pt.y,2))
			
		
		
				
				
				
			if dist < 5:
				if len(path) == 1:
					global_position = path[0]
				path.erase(end_pt)
		else:
			start = false
