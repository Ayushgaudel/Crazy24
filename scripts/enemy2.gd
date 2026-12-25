extends CharacterBody2D


@export_category("Stats")
@export var health: int=  200
@onready var collision_shape_2d: CollisionShape2D = $attack/CollisionShape2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player = $"../../player"
@onready var health_bar: ProgressBar = $HealthBar
@onready var attack2: Area2D = $attack

@export var damage: int = 7

@export var speed: int = 200
@export var detect_range: int = 400  
@export var attack_range: int = 70  
var attacking = false



func _ready() -> void:
	health_bar.max_value = health
	health_bar.value = health
	add_collision_exception_with(player)

func _physics_process(_delta: float) -> void:
	if attacking:
		return
	attack_distance()


func attack():
	

	attacking = true
	animated_sprite_2d.play("attack_right")
	collision_shape_2d.disabled = false
	await animated_sprite_2d.animation_finished
	collision_shape_2d.disabled= true
	attacking = false
	
func take_damage(damage_taken: int) -> void:
	health -= damage_taken
	global_position += player.global_position.direction_to(global_position) * 100
	health_bar.value = health
	if health <= 0:

		death()
		
		
func death():
	var coin = preload("res://scenes/coin.tscn").instantiate()
	coin.position = position
	get_parent().call_deferred("add_child", coin)
	queue_free()




func attack_distance():
	var distance = global_position.distance_to(player.global_position)
	if distance < attack_range:
		attack()
	elif distance < detect_range:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()
		animated_sprite_2d.play("run_right")
		animated_sprite_2d.flip_h = direction.x < 0
	else:
		animated_sprite_2d.play("idle")

func _on_attack_body_entered(body: Node2D) -> void:

	if body == player:
		body.take_damage(damage)
