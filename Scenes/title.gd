extends Control

func _ready() -> void:
	$Label2.text = "High Score: " + str(Global.score)

func _process(_delta: float) -> void:
	play_game()

func play_game():
	if Input.is_action_just_pressed("confirm"):
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
