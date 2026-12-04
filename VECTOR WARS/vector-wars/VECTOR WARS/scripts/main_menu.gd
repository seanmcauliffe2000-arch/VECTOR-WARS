extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_start_pressed() -> void:
	$Button_Manager/Start.disabled = true
	$Button_Manager/Quit.disabled = true
	$Button_Manager/Options.disabled = true
	$Button_Manager/AudioStreamPlayer.play()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://game/pewpew.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
	pass 


func _on_options_pressed() -> void:
	$Button_Manager/Start.disabled = true
	$Button_Manager/Quit.disabled = true
	$Button_Manager/Options.disabled = true
	$Button_Manager/AudioStreamPlayer.play()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://VECTOR WARS/scenes/options.tscn")
	pass 
