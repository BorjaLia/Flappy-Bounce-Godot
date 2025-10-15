extends Area2D

signal out

func _on_body_exited(body: Node2D) -> void:
	out.emit()
