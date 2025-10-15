extends Node2D
 
signal firstHit
signal secondHit
signal thirdHit
signal fourthHit

var colors = [Color(0,0.56,0.945,255),Color(0.89,0.749,0),Color(0.945,0.133,0.658),Color(0.196,0.98,0.788)]
var colorsIndex = [0,1,2,3]

var firstColor = colors[colorsIndex[0]]
var secondColor = colors[colorsIndex[1]]
var thirdColor = colors[colorsIndex[2]]
var fourthColor = colors[colorsIndex[3]]

func new() -> void:
	colorsIndex.shuffle()
	
	firstColor = colors[colorsIndex[0]]
	secondColor = colors[colorsIndex[1]]
	thirdColor = colors[colorsIndex[2]]
	fourthColor = colors[colorsIndex[3]]
	
	$FirstObstacle/First.modulate = firstColor
	$SecondObstacle/Second.modulate = secondColor
	$ThirdObstacle/Third.modulate = thirdColor
	$FourthObstacle/Fourth.modulate = fourthColor
	
	$FirstObstacle.collision_layer = 1 << colorsIndex[0]
	$FirstObstacle.collision_mask = 15
	$SecondObstacle.collision_layer = 1 << colorsIndex[1]
	$SecondObstacle.collision_mask = 15
	$ThirdObstacle.collision_layer = 1 << colorsIndex[2]
	$ThirdObstacle.collision_mask = 15
	$FourthObstacle.collision_layer = 1 << colorsIndex[3]
	$FourthObstacle.collision_mask = 15


func _on_first_obstacle_body_entered(body: Node2D) -> void:
	firstHit.emit(colorsIndex[0], body)

func _on_second_obstacle_body_entered(body: Node2D) -> void:
	secondHit.emit(colorsIndex[1], body)

func _on_third_obstacle_body_entered(body: Node2D) -> void:
	thirdHit.emit(colorsIndex[2], body)

func _on_fourth_obstacle_body_entered(body: Node2D) -> void:
	fourthHit.emit(colorsIndex[3], body)
