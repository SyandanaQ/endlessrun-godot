extends CharacterBody2D

@onready var anim = $AnimatedSprite2D
@onready var main = get_parent()

# Konstanta fisika
const GRAVITY = 1000
const JUMP_FORCE = -370
const ROLL_DURATION = 0.5

# Status game
var is_rolling = false
var roll_timer = 0.0
var is_dead = false

func _ready():
	anim.play("idle")
	print("Player ready")

func _physics_process(delta):
	# Jangan proses physics kalau sudah mati
	if is_dead:
		return
	
	# Aplikasikan gravitasi
	if not is_on_floor():
		velocity.y += GRAVITY * delta
	
	# Update roll timer
	if is_rolling:
		roll_timer -= delta
		if roll_timer <= 0:
			is_rolling = false
	
	move_and_slide()
	update_animation()

func update_animation():
	if is_rolling:
		return
	
	# CEK game_started dari MAIN, bukan dari player
	if not main.game_started:
		anim.play("idle")
	elif not is_on_floor():
		anim.play("jump")
	else:
		anim.play("run")

func _input(event):
	# Jangan terima input kalau sudah mati atau game belum mulai
	if is_dead or not main.game_started:
		return
	
	# Jump
	if event.is_action_pressed("ui_up") and is_on_floor() and not is_rolling:
		jump()
	
	# Roll
	if event.is_action_pressed("ui_down") and is_on_floor() and not is_rolling:
		roll()

func jump():
	velocity.y = JUMP_FORCE
	$JumpSound.play()
	print("Jump!")

func roll():
	is_rolling = true
	roll_timer = ROLL_DURATION
	anim.play("roll")
	print("Roll!")

func die():
	if is_dead:
		return
	
	is_dead = true
	main.game_over()
	
	# Play animasi death
	anim.play("death")
	velocity = Vector2.ZERO
	$DeathSound.play()
	
	print("Player died!")
