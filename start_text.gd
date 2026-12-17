extends Label


func _on_player_start() -> void:
	hide()


func _on_player_death() -> void:
	show()
