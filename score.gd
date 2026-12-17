extends Label


var score := 0


func _on_pipes_manager_pipe_passed() -> void:
	score += 1
	text = str(score)



func _on_player_retry() -> void:
	score = 0
	text = str(score)
