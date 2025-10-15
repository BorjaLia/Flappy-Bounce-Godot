extends Control

var scroll
const scrollSpeed : int = 1
var screenSize : Vector2i

func _ready() -> void:
	scroll = 0
	screenSize = get_window().size
	$VBoxContainer/PlayButton.grab_focus()

func _process(_delta: float) -> void:
	$Background.position.x = -scroll
	scroll += scrollSpeed
	if scroll >= screenSize.x:
		scroll = 0


func _on_play_button_button_up() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

func _on_quit_button_2_button_up() -> void:
	get_tree().quit()
