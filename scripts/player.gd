extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export_category("Stats")
@export var speed: int = 400


func _physics_process(delta: float) -> void:
	movement()
		



	



func movement() -> void:
		var move_direction: Vector2 = Vector2.ZERO
		
		if Input.is_action_pressed("right"):
			
			move_direction.x += 1
		
		
		if Input.is_action_pressed("left"):
		
			move_direction.x -= 1
		
		
		
		if Input.is_action_pressed("up"):
			move_direction.y -= 1
			
		
		if Input.is_action_pressed("down"):
			move_direction.y += 1
			
		velocity = move_direction.normalized() * speed
		
		move_and_slide()	
		
		
		if move_direction.x > 0:
			animated_sprite_2d.flip_h = false
			animated_sprite_2d.play("run_right")
			
		elif move_direction.x < 0:
			animated_sprite_2d.flip_h = true
		
		elif move_direction.y > 0:
			animated_sprite_2d.play("run_down")
			
		elif move_direction.y < 0:
			animated_sprite_2d.play("run_up")

		
