extends Node2D

var car_scene: PackedScene = preload("res://Objects/car.tscn")
var score = 0

func _on_finish_area_body_entered(_body: Node2D) -> void:
	Global.score = score if Global.score < score else Global.score
	call_deferred("change_scene")

func change_scene():
	get_tree().change_scene_to_file("res://Scenes/title.tscn")

func _on_car_timer_timeout() -> void:
	var car: Area2D = car_scene.instantiate()
	var pos_marker: Marker2D = $Car_Start_Positions.get_children().pick_random()
	car.position = pos_marker.position
	$Objects.add_child(car)
	car.connect("body_entered", go_to_title)

func go_to_title(_body: Node2D):
	call_deferred("change_scene")

func _on_game_countdown_timeout() -> void:
	score += 1
	$CanvasLayer/Countdown.text = str(score)
