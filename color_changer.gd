extends Node2D

signal changeColor

var colors = [Color(0,0.56,0.945,255),Color(0.89,0.749,0),Color(0.945,0.133,0.658),Color(0.196,0.98,0.788)]
var colorIndex = 0

func new():
	colorIndex = randi_range(0,3)
	$Area/Sprite.modulate = colors[colorIndex]
	$Area.collision_mask = 15

func _on_area_body_entered(body: Node2D) -> void:
	changeColor.emit(colorIndex,body)
