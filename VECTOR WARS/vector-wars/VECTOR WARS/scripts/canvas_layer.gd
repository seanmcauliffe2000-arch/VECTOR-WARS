extends CanvasLayer
@export var Shells = 30
@export var fire_rate:float = 1
var can_fire:bool = true

# Called when the node enters the scene tree for the first time.


func _process(delta: float) -> void:
	$"Bullet Count".text = str(Shells) #displays current ammo count
	if Input.is_action_just_pressed("fire") and can_fire:
		can_fire = false #makes it so the visual will not lower unless the tank can fire
		Shells -= 1 # lowers ammo
		if Shells == -1:
			Shells = 0 #prevents ammo going negetive
		await get_tree().create_timer(1 / fire_rate).timeout
		can_fire = true #lets tank fire again
		$"Bullet Count".text = str(Shells) #displays new current ammo count
