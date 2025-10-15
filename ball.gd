extends CharacterBody2D

var isPaused = false
const gravity : int = 1000
const maxSpeed : int = 600
const speed : int = -500
var flying : bool = false
var falling : bool = false
const startPos = Vector2(100,450)
const maxY : int = 576
var colors = [Color(0,0.56,0.945,255),Color(0.89,0.749,0),Color(0.945,0.133,0.658),Color(0.196,0.98,0.788)]
var colorIndex = [0,1,2,3]

func _ready() -> void:
	reset(0)

func reset(newColorIndex:int):
	isPaused = false
	falling = false
	flying = false
	position = startPos
	colorIndex = newColorIndex
	$Sprite2D.modulate = colors[colorIndex]
	collision_layer = 1 << colorIndex
	collision_mask = 15

func color(newColorIndex:int):
	colorIndex = newColorIndex
	$Sprite2D.modulate = colors[colorIndex]
	collision_layer = 1 << colorIndex
	collision_mask = 15

func pause(paused:bool):
	isPaused = paused

func _physics_process(delta: float) -> void:
	if not isPaused:
		if flying or falling:
			velocity.y += gravity * delta
		
		if velocity.y > maxSpeed:
			velocity.y = maxSpeed
		if flying:
			move_and_collide(velocity * delta)
			offLimitsCheck()

func offLimitsCheck():
	if position.y < 20:
		position.y = 20
		velocity.y = 0
	if position.y > maxY -20:
		position.y = maxY -20
		velocity.y = 0

func bounce():
	velocity.y = speed
