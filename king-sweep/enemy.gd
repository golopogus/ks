extends Node2D

var path1
var start1 = false
var speed1 = 50
var count = 0
var path2

func path_2_follow(a_star_path):
	path1 = a_star_path
	start1 = true
	path2 = path1.duplicate()

func _process(delta: float) -> void:
	
	if start1 == true:
		
		if len(path2) > 0:
			
			var end_pt = path2[0]
			var start_pt = global_position
			var dir = (end_pt - start_pt).normalized()
		
			
			global_position += speed1 * dir * delta
			
			var dist = sqrt(pow(end_pt.x - start_pt.x,2) + pow(end_pt.y - start_pt.y,2))
			
		
		
				
				
				
			if dist < 5:
				
				path2.erase(end_pt)
				
			
			#print(path)
			#print(len(path))
		
		
		
	
