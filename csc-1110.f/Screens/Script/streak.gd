extends Control

var streak = 1
var sub = 0

func _ready() -> void:
	update()

func _process(delta: float) -> void:
	pass

func _day_up(up) -> void:
	
	streak += up
	while not(sub == up):
		update()
		spawn()
		sub += 1

func _on_streak_reset() -> void:
	if not(streak == 1):
		$WholeContainer/ScrollContainer/DayContainer/DayCheck.queue_free()
		streak = 1
		update()
		$WholeContainer/ScrollContainer/DayContainer/DayCheck.day_text(1)
		spawn()

func update():
	$WholeContainer/Panel/Label.text =  "  " + str(streak) + ' day streak'

func spawn():
	var spawn = preload("res://Screens/day_check.tscn").instantiate()
	$WholeContainer/ScrollContainer/DayContainer.add_child(spawn)
