extends Node2D


var start = false
var speed = 200
var end
var path 
var action
var tile_2_mark
var nearest_chunk

func scouts_move_to_tile(path1,end_pt,a,chunk):
	
	end = end_pt
	path = path1
	action = a
	if action == 'mark':
		tile_2_mark = path[-1]
		path.pop_back()
		nearest_chunk = chunk
		
	start = true

	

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
				
					if action == 'break':
						get_parent().clicked(path[0])
					if action == 'mark':
						get_parent().mark(tile_2_mark, nearest_chunk)
						
				path.erase(end_pt)
				
		else:
			start = false
