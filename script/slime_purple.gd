extends Area2D

@onready var anim = $AnimatedSprite2D
@onready var main = get_parent()

var speed = 200

func _ready():
	# Play animasi slime
	anim.play("slimepurple")  # Ganti "default" dengan nama animasi Anda
	
	# Connect signal collision
	body_entered.connect(_on_body_entered)
	z_index = 10
	print("Slime ready! Position: ", position)

func _process(delta):
	# Gerak ke kiri
	if main and main.game_started:
		position.x -= main.speed * delta
	
	# Hapus kalau keluar layar
	if position.x < -100:
		queue_free()

func _on_body_entered(body):
	# Kalau nabrak player
	if body.name == "Player":
		body.die()
