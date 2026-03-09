extends Area2D

@onready var main = get_parent()  # TAMBAH INI

var speed = 200

func _ready():
	body_entered.connect(_on_body_entered)
	z_index = 10

func _process(delta):
	# Cek apakah game masih berjalan
	if main and main.game_started:  # TAMBAH CEK INI
		position.x -= main.speed * delta
	
	if position.x < -100:
		queue_free()

func _on_body_entered(body):
	if body.name == "Player":
		body.die()
