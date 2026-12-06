extends Area2D
class_name Enemy

#states
enum State {Opp_Idle, Opp_Follow, Opp_Shoot}

var Current_State = State.Opp_Idle

var speed = 500
var direction

signal Transitioned

@onready var target = $"../player"

#body 
func _draw() -> void:
	draw_rect(Rect2 (0, 0, 50, 100), Color.RED)
	draw_rect(Rect2 (20, -50, 10, 70), Color.DARK_RED)
	draw_circle(Vector2 (25, 50), 30, Color.CRIMSON)
	
#opponent behaviour & States
func _process(delta: float) -> void:
	if Current_State == State.Opp_Idle: #Idle state
		#print(transform.y)
		get_tree().create_timer(1)
		#print("MOVEMENT STARTED")
		
		#randi_range(1, 3) = direction
		#if randi_range():
			#print
		
	if Current_State == State.Opp_Follow:
		#print("Following")
		pass
