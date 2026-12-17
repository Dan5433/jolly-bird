extends Label


var score := 0


func _on_pipes_manager_pipe_passed() -> void:
	score += 1
	text = str(score)
