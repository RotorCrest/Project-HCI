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

func up_day_text(up, streak):
	var floats = -1
	up += -2
	var limit = get_child_count() + up
	while floats <= up:
		for tile in range(streak -1):
			get_child(tile).day_text(tile)
		spawn()
		floats += 1

func reset(final):
	for end in range(final):
		get_child(end).queue_free()
