extends Node2D

var path
var preload_enemy = preload("res://enemy.tscn")

func get_vars(tile_dict,castle_pos):
	#print(global_position)
	path = path_finding.run_a_star(tile_dict,castle_pos,global_position)
	$spawner.start()
	#print(path)
	#spawn()
	print(path)
	
	

func _on_spawner_timeout() -> void:
	$spawner.stop()
	var enemy = preload_enemy.instantiate()
	add_child(enemy)
	enemy.global_position = global_position
	enemy.path_2_follow(path)
	
func spawn():
	var enemy = preload_enemy.instantiate()
	add_child(enemy)
	enemy.global_position = global_position
	enemy.path_2_follow(path)
