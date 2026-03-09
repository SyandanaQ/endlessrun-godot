extends CanvasLayer

@onready var start_menu = $StartMenu
@onready var hud = $HUD
@onready var game_over_screen = $GameOverScreen
@onready var score_label = $HUD/ScoreLabel
@onready var final_score_label = $GameOverScreen/VBoxContainer/FinalScoreLabel
@onready var start_button = $StartMenu/VBoxContainer/Button
@onready var restart_button = $GameOverScreen/VBoxContainer/Button

var score = 0

func _ready():
	# Setup awal - tampilkan start menu
	show_start_menu()
	
	# Connect button signals
	start_button.pressed.connect(_on_start_pressed)
	restart_button.pressed.connect(_on_restart_pressed)

func show_start_menu():
	start_menu.visible = true
	hud.visible = false
	game_over_screen.visible = false

func show_hud():
	start_menu.visible = false
	hud.visible = true
	game_over_screen.visible = false
	score = 0
	update_score(0)

func show_game_over():
	start_menu.visible = false
	hud.visible = false
	game_over_screen.visible = true
	final_score_label.text = "Score: " + str(score)

func update_score(new_score):
	score = new_score
	score_label.text = "Score: " + str(score)

func _on_start_pressed():
	show_hud()
	get_parent().start_game()  # Panggil fungsi start_game di Main

func _on_restart_pressed():
	get_tree().reload_current_scene()
