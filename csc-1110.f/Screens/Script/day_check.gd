extends TextureRect

var week = ['Mon', 'Tues', 'Wed', 'Thr', 'Fri', 'Sat', 'Sun']
var by = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	day_text(0)
	texture = preload("res://IMG/Temp_blue.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func day_text(chby):
	$"Day_$".text = week[chby + by]
	by += chby
	if by == 6:
		by = -1
	texture = preload("res://IMG/Temp_purp.png")

func _on_reset_button_down() -> void:
	queue_free()
