extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_sword: Area2D = $attack_sword
@onready var collision_shape_2d: CollisionShape2D = $attack_sword/CollisionShape2D

@onready var collision_shape_2d_2: CollisionShape2D = $arrow_hit/CollisionShape2D2
@onready var collision_shape_2d_3: CollisionShape2D = $attack_jump/CollisionShape2D3


@onready var coins: Label = %coins


@export var attack_damage: int = 10
@export_category("Stats")
@export var speed: int = 400
@export var health: int = 500
@onready var health_bar: ProgressBar = $HealthBar
var hit_enemy = false
var hurting = false
var coin_cointer = 0

var is_dead = false

func _ready() -> void:
	spawn_point = global_position
	health_bar.max_value = health
	health_bar.value = health
	collision_shape_2d_3.disabled = true
	collision_shape_2d_2.disabled = true   ## check var 2-7
	collision_shape_2d.disabled = true
	
var attacking = false
var arrow_attacking = false
var jump_attacking = false

var spawn_point = Vector2.ZERO



func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("respawn"):
		global_position = spawn_point
		is_dead = false
		health = 100
		health_bar.value = health
	if is_dead:
		return	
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
		
		if hurting:
			return
			
	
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
	hit_enemy = false
	collision_shape_2d.disabled = true
	if Input.is_action_just_pressed("attack"):
		attacking = true
		animated_sprite_2d.play("attack_right")
		collision_shape_2d.disabled = false
		await animated_sprite_2d.animation_finished
		attacking = false
		collision_shape_2d.disabled = true
		
		
		
		
func attack_arrow():
	hit_enemy = false
	collision_shape_2d_2.disabled = true
	if Input.is_action_just_pressed("arrow"):
		arrow_attacking = true
		animated_sprite_2d.play("arrow_right")
		collision_shape_2d_2.disabled = false
		await animated_sprite_2d.animation_finished
		arrow_attacking = false
		collision_shape_2d_2.disabled = true
		
		
func jump_attack():
	hit_enemy = false
	collision_shape_2d_3.disabled = true
	if Input.is_action_just_pressed("jumpattack"):
		jump_attacking = true
		animated_sprite_2d.play("jump_attack")
		collision_shape_2d_3.disabled = false
		await animated_sprite_2d.animation_finished
		jump_attacking = false
		collision_shape_2d_3.disabled = true


func _on_attack_sword_body_entered(body: Node2D) -> void:
	if not hit_enemy and body!= self and body.has_method("take_damage"):
		hit_enemy = true 
		body.take_damage(attack_damage)
		
		
func _on_attack_body_entered(body: Node2D) -> void:
	if not hit_enemy and body!= self and body.has_method("take_damage"):
		hit_enemy = true 

		body.take_damage(attack_damage)

func _on_arrow_hit_body_entered(body: Node2D) -> void:
	if not hit_enemy and body!= self and body.has_method("take_damage"):
		hit_enemy = true 
		
		body.take_damage(attack_damage)

func _on_attack_jump_body_entered(body: Node2D) -> void:
	if not hit_enemy and body!= self and body.has_method("take_damage"):
		hit_enemy = true 
		body.take_damage(attack_damage)
		
		
func take_damage(damage_taken: int) -> void:
	if is_dead:
		return
		
	health -= damage_taken
	health_bar.value = health

	if health <= 0:
		is_dead = true 
		animated_sprite_2d.play("die")
		await animated_sprite_2d.animation_finished
		Engine.set_meta("is_died", true)
		
		
		get_tree().change_scene_to_file("res://scenes/menu.tscn")

		return
		
	hurting = true
	animated_sprite_2d.play("player_damage")
	await animated_sprite_2d.animation_finished
	hurting = false

  
func _on_coin_collect_area_entered(area: Area2D) -> void:
	if area.is_in_group("coin"):
		set_count(coin_cointer + 1)


func set_count(new_coin_count: int) -> void:
	coin_cointer = new_coin_count
	coins.text = "COIN:  " + str(coin_cointer)
