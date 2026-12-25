extends Control

@onready var text_guide: Label = $VBoxContainer/guide/text_guide
@onready var label_3: Label = $Label3
@onready var label_2: Label = $Label2



func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/map.tscn" )
	



func _ready() -> void:
	if Engine.get_meta("is_died", false):
		$Label3.visible = true
		$Label2.visible = false
		Engine.set_meta("is_died", false)
		
		



func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_guide_pressed() -> void:

	text_guide.visible = not text_guide.visible
