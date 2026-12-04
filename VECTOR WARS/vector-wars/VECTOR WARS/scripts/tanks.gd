extends CharacterBody2D

@export var size:float = 200
@export var line_color:Color
@export var bullet_scene:PackedScene
@export var fire_rate:float = 5
var can_fire:bool = true

func _ready() -> void:
	pass
	
var speed = 500
var rot_speed:float = PI
func _physics_process(delta: float) -> void:
	var f = Input.get_axis("back", "forward")
	# print(f)
	print(transform.y)
	velocity = f * - transform.y * speed
	
	move_and_slide()
	var r = Input.get_axis("left", "right")
	rotate(r * rot_speed * delta)
	$"../down_direction".text = "Down: " + str(transform.y)
