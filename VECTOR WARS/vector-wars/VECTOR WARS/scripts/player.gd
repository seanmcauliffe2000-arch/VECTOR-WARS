extends CharacterBody2D


@export var size:float = 200
@export var line_color:Color
@export var bullet_scene:PackedScene
@export var fire_rate:float = 1
@export var ammo:float = 30
var can_fire:bool = true

func _draw() -> void:
	draw_rect(Rect2 (0, 0, 50, 100), Color.LIME)
	draw_rect(Rect2 (20, -50, 10, 70), Color.RED)
	draw_circle(Vector2 (25, 50), 30, Color.AQUA)

func _ready() -> void:
	#breakpoint
	pass
	
var speed = 500
var rot_speed:float = PI
func _physics_process(delta: float) -> void:
	var f = Input.get_axis("back", "forward")
	#print(transform.y)
	velocity = f * - transform.y * speed
	
	move_and_slide()
	var r = Input.get_axis("left", "right")
	rotate(r * rot_speed * delta)
	
	if Input.is_action_just_pressed("fire") and can_fire:
		var b = bullet_scene.instantiate()
		get_parent().add_child(b)
		ammo -= 1

		b.rotation = rotation
		b.global_position = $Marker2D.global_position
		can_fire = false
		$AudioStreamPlayer.play()
		await get_tree().create_timer(1 / fire_rate).timeout
		if ammo == 0:
			can_fire = false
		else: can_fire = true

func _process(delta: float) -> void:
	queue_redraw()
	pass
