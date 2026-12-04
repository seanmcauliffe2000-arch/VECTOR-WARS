extends Node2D

func _draw() -> void:
	draw_rect(Rect2 (0, 0, 50, 100), Color.RED)
	draw_rect(Rect2 (20, -50, 10, 70), Color.DARK_RED)
	draw_circle(Vector2 (25, 50), 30, Color.CRIMSON)
