extends Node2D
#extends State
#class_name Opponent_Idle
#
#@export var Opponent: CharacterBody2D
#@export var Opp_movespeed := 600
#
#var move_dir: Vector2
#var wander_time: float
#
#func randomize_wander():
	#move_dir = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	#wander_time = randf_range(1, 3)
#
#func Enter():
	#randomize_wander()
#
#func Update(delta: float):
	#if wander_time > 0:
		#wander_time -= delta
	#
	#else:
		#randomize_wander()
