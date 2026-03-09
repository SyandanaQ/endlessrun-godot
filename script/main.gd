extends Node2D

@onready var ground1 = $Ground1
@onready var ground2 = $Ground2
@onready var ui = $UI
@onready var slime_purple = preload("res://scene/slime_purple.tscn")
@onready var slime_green = preload("res://scene/slime_green.tscn")
@onready var plant_obstacle = preload("res://scene/plant_obstacle.tscn")
@onready var plant_obstacle2 = preload("res://scene/plant_obstacle2.tscn")
@onready var plant_obstacle3 = preload("res://scene/plant_obstacle3.tscn")

var speed = 90
var max_speed = 300
var speed_increase = 5
var speed_timer = 0.0
var speed_interval = 5.0

var game_started = false
var ground_width
var spawn_timer = 0.0
var spawn_interval = 2.0
var score = 0
var score_timer = 0.0

var obstacle_types = []

func _ready():
	var rect = ground1.get_used_rect()
	var tile_size = ground1.tile_set.tile_size
	ground_width = rect.size.x * tile_size.x
	
	ground1.position = Vector2.ZERO
	ground2.position = Vector2(ground_width, 0)
	game_started = false
	
	obstacle_types = [slime_purple, slime_green, plant_obstacle, plant_obstacle2, plant_obstacle3]
	
	print("Ground width:", ground_width)

func start_game():
	game_started = true
	score = 0
	score_timer = 0.0
	speed = 90  # Reset kecepatan
	speed_timer = 0.0
	$Music.play()
	print("Game Started!")

func _process(delta):
	if game_started:
		# Ground movement
		ground1.position.x -= speed * delta
		ground2.position.x -= speed * delta
		
		if ground1.position.x <= -ground_width:
			ground1.position.x = ground2.position.x + ground_width
			
		if ground2.position.x <= -ground_width:
			ground2.position.x = ground1.position.x + ground_width
		
		# Obstacle spawning
		spawn_timer += delta
		if spawn_timer >= spawn_interval:
			spawn_obstacle()
			spawn_timer = 0.0
			spawn_interval = randf_range(2.0, 4.0)
		
		# Update score
		score_timer += delta
		if score_timer >= 0.1:
			score += 1
			ui.update_score(score)
			score_timer = 0.0
		
		# Difficulty increase
		speed_timer += delta
		if speed_timer >= speed_interval:
			speed_timer = 0.0
			if speed < max_speed:
				speed += speed_increase
				spawn_interval = max(1.0, spawn_interval - 0.1)
				print("Speed increased! Speed: ", speed)

func get_spawn_x():
	var camera = $Camera2D
	# Hitung spawn berdasarkan zoom camera
	var half_viewport = (get_viewport_rect().size.x / 2) / camera.zoom.x
	return camera.global_position.x + half_viewport + 100

func spawn_obstacle():
	var random_obstacle = obstacle_types[randi() % obstacle_types.size()]
	var obstacle = random_obstacle.instantiate()
	
	var rect = ground1.get_used_rect()
	var tile_size = ground1.tile_set.tile_size
	var ground_top_y = ground1.position.y + (rect.position.y * tile_size.y)
	
	var spawn_x = get_spawn_x()
	print("Zoom: ", $Camera2D.zoom, " | Spawn X: ", spawn_x)
	
	if obstacle.name == "PlantObstacle":
		obstacle.position = Vector2(spawn_x, ground_top_y - 7)
	elif obstacle.name == "PlantObstacle2":
		obstacle.position = Vector2(spawn_x, ground_top_y - 5)
	elif obstacle.name == "PlantObstacle3":
		obstacle.position = Vector2(spawn_x, ground_top_y - 23)
	else:
		obstacle.position = Vector2(spawn_x, ground_top_y - 11)
	
	obstacle.speed = speed
	add_child(obstacle)
	print("Obstacle spawned: ", obstacle.name, " at X: ", obstacle.position.x)

func game_over():
	game_started = false
	ui.show_game_over()
	$Music.stop()
	print("GAME OVER! Final Score: ", score)
	
	# Hapus semua obstacle
	for child in get_children():
		if "Slime" in child.name or "Plant" in child.name:
			child.queue_free()
