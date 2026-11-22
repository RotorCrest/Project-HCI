extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	day_text(0)
	texture = preload("res://IMG/Temp_blue.png")
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func day_text(chby):
	show()
	$"Day_$".text = str(chby + 1)
	texture = preload("res://IMG/Temp_purp.png")
