extends Node

@export var obstacleScene : PackedScene
@export var colorChangeScene : PackedScene

var isRunning : bool
var isAlive : bool
var isPaused : bool
var scroll
var score
var colors = [Color(0,0.56,0.945,255),Color(0.89,0.749,0),Color(0.945,0.133,0.658),Color(0.196,0.98,0.788)]
var color = colors[0]
var colorIndex = 0
const scrollSpeed : int = 1
const obstacleSpeed : int = 4
var screenSize : Vector2i
var groundHeight : int
var obstacles : Array
var colorChangers : Array
const obstacleDelay : int = 100
const obstacleRange : int = 200

func _ready() -> void:
	screenSize = get_window().size
	groundHeight = 0
	newGame()

func newGame():
	isPaused = false
	$ObstacleTimer.paused = false
	$Ball.pause(isPaused)
	hideGameOver()
	isRunning = false
	isAlive = true
	score = 0
	scroll = 0
	for obstacle in obstacles:
		if is_instance_valid(obstacle):
			obstacle.queue_free()
	obstacles.clear()
	for colorChanger in colorChangers:
		if is_instance_valid(colorChanger):
			colorChanger.queue_free()
	colorChangers.clear()
	colorIndex = randi_range(0,3)
	color = colors[colorIndex]
	$Ball.reset(colorIndex)
	$ScoreLabel.text = "Score: 0"
	generateObstacle()

func _input(event: InputEvent) -> void:
	if isAlive:
		if event is InputEventKey and event.pressed and not event.echo:
			if event.keycode == KEY_ESCAPE:
				if not isPaused:
					isPaused = true
					$Ball.pause(isPaused)
					$ObstacleTimer.paused = true
					$GameOverUI/VBoxContainer/GameOverLabel.text = "paused"
					showGameOver()
				else:
					isPaused = false
					$ObstacleTimer.paused = false
					$Ball.pause(isPaused)
					hideGameOver()
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				if isRunning == false:
					startGame()
				else:
					if $Ball.flying:
						$Ball.bounce()

func startGame():
	isRunning = true
	$Ball.flying = true
	$Ball.bounce()
	$ObstacleTimer.start()

func _process(delta: float) -> void:
	if not isPaused:
		$Background.position.x = -scroll
		if isRunning:
			scroll += scrollSpeed
			if scroll >= screenSize.x:
				scroll = 0
			for obstacle in obstacles:
				obstacle.position.x -= obstacleSpeed
			for colorChanger in colorChangers:
				colorChanger.position.x -= obstacleSpeed

func _on_obstacle_timer_timeout() -> void:
	generateObstacle()
	if score % 5 == 0:
		generateColorChange()

func generateColorChange():
	var changer = colorChangeScene.instantiate()
	changer.new()
	changer.position.x = screenSize.x * 1.2 + obstacleDelay
	changer.position.y = groundHeight
	
	changer.changeColor.connect(ballColorChange)
	
	add_child(changer)
	colorChangers.append(changer)


func generateObstacle():
	var obstacle = obstacleScene.instantiate()
	print("Index ", colorIndex)
	obstacle.new()
	obstacle.position.x = screenSize.x + obstacleDelay
	obstacle.position.y = groundHeight
	
	obstacle.firstHit.connect(onBallHit)
	obstacle.secondHit.connect(onBallHit)
	obstacle.thirdHit.connect(onBallHit)
	obstacle.fourthHit.connect(onBallHit)
	
	add_child(obstacle)
	obstacles.append(obstacle)
	print("--------------")


func scored():
	score += 1
	$ScoreLabel.text = "Score: " + str(score)

func stopGame():
	$ObstacleTimer.stop()
	$Ball.flying = false
	isRunning = false
	isAlive = false
	$GameOverUI/VBoxContainer/GameOverLabel.text = "GameOver!"
	showGameOver()

func showGameOver():
	$GameOverUI.visible = true
	$GameOverUI/VBoxContainer/GameOverScoreLabel.text = "Score: " + str(score)

func hideGameOver():
	$GameOverUI.visible = false

func onBallHit(obstacleColorIndex: int, body: Node2D) -> void:
	if body.colorIndex != obstacleColorIndex:
		print("Wrong ", body.colorIndex, "Obstacle:", obstacleColorIndex)
		$Ball.falling = true
		stopGame()
		pass
	else:
		scored()
		print("Correct ", obstacleColorIndex)

func ballColorChange(newColorIndex: int, body: Node2D) -> void:
	$Ball.color(newColorIndex)
	print("NEW " , newColorIndex)

func _on_retry_button_button_up() -> void:
	hideGameOver()
	newGame()


func _on_quit_button_button_up() -> void:
		get_tree().change_scene_to_file("res://main_menu.tscn")
