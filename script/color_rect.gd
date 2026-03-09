extends ColorRect

func _ready():
	# Otomatis ikut ukuran layar
	var screen_size = get_viewport_rect().size
	position = Vector2.ZERO
	size = screen_size
	color = Color("#87CEEB")  # Biru langit
