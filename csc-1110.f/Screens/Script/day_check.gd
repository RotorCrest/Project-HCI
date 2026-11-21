extends CheckBox


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	day_text(1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func day_text(chby):
	var week = ['Monday', 'Tuesday', 'Wednesday']
	print(week.pick_random())
