extends CanvasLayer

var spawn

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn = preload("res://Screens/day_rep.tscn").instantiate()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("LeftC"):
		add_child(spawn)
