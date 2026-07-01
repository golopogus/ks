extends Node2D

var tile_dict
var tile_length = 64
var start
var end
var step = 0
var current_pos
var path_dict = {}


func run_a_star(tile,c_pos,enemy_base_pos):
	path_dict = {}
	tile_dict = tile
	end = c_pos
	start = enemy_base_pos
	current_pos = start
	path_dict[start] = {
		'path': [start],
		'rank': 0,
		'used': 0,
		'steps': 0
	}
	
	while current_pos != end:
			
		a_star(current_pos)
	
	return path_dict[current_pos]['path']
	
func a_star(pos):
	
	var neighbors = create_neighbors(pos)
	calculate_dist(neighbors,pos)
	var min_dist = 0
	for p in path_dict:
		if path_dict[p]['used'] == 0:
			if min_dist == 0:
				min_dist = path_dict[p]['rank']
				current_pos = p
			elif path_dict[p]['rank'] < min_dist:
				min_dist = path_dict[p]['rank']
				current_pos = p
	
func create_neighbors(pos):
	var x = -1
	var neighbors = []
	while x < 2:
		var y = -1
		while y < 2: 
			#if x == 0 and y == 0: corners
			if abs(x) == abs(y):
				pass
			else:
				var p = Vector2(pos.x + x * tile_length,pos.y + y * tile_length)
				if tile_dict[p]['clicked'] == true or p == end:
					if path_dict.has(p):
						pass
					else:
						neighbors.append(p)
					
			y += 1
		x += 1
	
	return neighbors

func calculate_dist(array,pos):
	
	
	var steps_so_far = path_dict[pos]['steps']
	for i in array:
		
		var step_from_parent = sqrt(pow(i.x-pos.x,2) + pow(i.y-pos.y,2))
		var dist = sqrt(pow(end.x-i.x,2) + pow(end.y-i.y,2)) + steps_so_far + step_from_parent#3 * step_from_parent 3 time multiplier for corners
		if path_dict.has(i):
			if path_dict[i]['rank'] > dist:
				path_dict[i]['rank'] = dist
				var prev_path = path_dict[pos]['path']
				var new_path = prev_path.duplicate()
				var new_steps = step_from_parent + steps_so_far
				new_path.append(i)
				path_dict[i]['path'] = new_path
				path_dict[i]['steps'] = new_steps

		else:
			var prev_path = path_dict[pos]['path']
			var new_path = prev_path.duplicate()
			var new_steps = step_from_parent + steps_so_far
			new_path.append(i)
			path_dict[i] = {
				'rank': dist,
				'path': new_path,
				'used': 0,
				'steps': new_steps
			}
			
	path_dict[pos]['used'] = 1
	


	
	
	
				
				
				
	

	
