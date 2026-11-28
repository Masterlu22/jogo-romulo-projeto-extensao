extends Control

func _ready() -> void:
	AudioManager.parar_musica()

func _process(delta: float) -> void:
	pass

func _on_start_button_pressed() -> void:
	GameManager.reset()
	get_tree().change_scene_to_file("res://scenes/cenario.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
