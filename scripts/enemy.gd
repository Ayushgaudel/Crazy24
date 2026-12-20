extends CharacterBody2D

@export_category("Stats")
@export var hitpoints: int= 150
@onready var collision_shape_2d: CollisionShape2D = $attack/CollisionShape2D


func take_damage(damage_taken: int) -> void:
	hitpoints -= damage_taken
	if hitpoints <= 0:
		death()
		
		
func death():
	queue_free()
