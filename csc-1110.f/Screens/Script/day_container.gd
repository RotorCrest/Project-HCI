extends GridContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn():
	var spawn = preload("res://Screens/day_check.tscn").instantiate()
	add_child(spawn)

func up_day_text(streak):
	var floats = -1
	while floats <= streak:
		floats += 1
		get_child(floats).day_text(1)
