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
		update_day_text()
		spawn()
		sub += 1
	sub = 0

func _on_streak_reset() -> void:
	if not(streak == 1):
		streak = 1
		update()
		spawn()

func update():
	$WholeContainer/Panel/Label.text =  "  " + str(streak) + ' day streak'

func spawn():
	$WholeContainer/ScrollContainer/DayContainer.spawn()

func update_day_text():
	$WholeContainer/ScrollContainer/DayContainer.up_day_text(streak)
