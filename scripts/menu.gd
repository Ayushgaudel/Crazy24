extends Control

@onready var text_guide: Label = $VBoxContainer/guide/text_guide


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/map.tscn" )
	







func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_guide_pressed() -> void:

	text_guide.visible = not text_guide.visible
