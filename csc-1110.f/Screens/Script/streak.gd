extends CanvasLayer

var streak = 1

func _ready() -> void:
	update()

func _process(delta: float) -> void:
	pass

func _day_up(up) -> void:
	var sub = 0
	streak += up
	while not(sub == up):
		update()
		spawn()
		$PanelContainer/DayContainer/SpawnP/Day_rep.day_pass(1)
		sub += 1

func _on_streak_reset() -> void:
	if not(streak == 1):
		$PanelContainer/DayContainer/SpawnP/Day_rep.delet()
		streak = 1
		update()

func update():
	$PanelContainer/Label.text =  "  " + str(streak) + ' day streak'

func spawn():
	var mob = preload("res://Screens/day_rep.tscn").instantiate()
	$PanelContainer/DayContainer/SpawnP.add_child(mob)
