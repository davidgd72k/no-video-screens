# Esta pantalla simula a la pantalla sin cámara que vi en un chino.
extends Node2D

@export var bg_color: Color = Color.WHITE

func _ready() -> void:
	RenderingServer.set_default_clear_color(bg_color)
