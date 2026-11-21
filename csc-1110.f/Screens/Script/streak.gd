extends CanvasLayer

var streak
var lenght

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	streak = 1
	$PanelContainer/Label.text =  "  " + str(streak) + ' day streak'


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("LeftC"):
		_day_up(1)


func _day_up(up) -> void:
	streak += up
	$PanelContainer/Label.text =  "  " + str(streak) + ' day streak'
	spawn()
	$PanelContainer/SpawnP/Day_rep.day_pass(1)


func _on_streak_reset() -> void:
	if streak == 1:
		pass
	else:
		$PanelContainer/SpawnP/Day_rep.queue_free()
		streak = 1
		$PanelContainer/Label.text =  "  " + str(streak) + ' day streak'
		spawn()

func spawn():
	var tile = preload("res://Screens/day_rep.tscn").instantiate()
	$PanelContainer/SpawnP.add_child(tile)
