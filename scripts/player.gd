extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export_category("Stats")
@export var speed: int = 400

var attacking = false
var arrow_attacking = false
var jump_attacking = false

func _physics_process(_delta: float) -> void:
	if jump_attacking:
		return
	if arrow_attacking:
		return
	if attacking:
		return
	movement()
	attack()
	attack_arrow()
	jump_attack()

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
			animated_sprite_2d.play("run_right")
			
		elif move_direction.y > 0:
			animated_sprite_2d.play("run_right")
			
		elif move_direction.y < 0:
			animated_sprite_2d.play("run_up")
		else:
			animated_sprite_2d.play("idle")




func attack():
	if Input.is_action_just_pressed("attack"):
		attacking = true
		animated_sprite_2d.play("attack_right")
		await animated_sprite_2d.animation_finished
		attacking = false
		
		
		
		
func attack_arrow():
	if Input.is_action_just_pressed("arrow"):
		arrow_attacking = true
		animated_sprite_2d.play("arrow_right")
		await animated_sprite_2d.animation_finished
		arrow_attacking = false
		
func jump_attack():
	if Input.is_action_just_pressed("jumpattack"):
		jump_attacking = true
		animated_sprite_2d.play("jump_attack")
		await animated_sprite_2d.animation_finished
		jump_attacking = false
