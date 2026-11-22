extends Control

var streak = 0
var sub = 0

func _ready() -> void:
	_day_up(1)
	update()

func _process(delta: float) -> void:
	pass

func _day_up(up) -> void:
	streak += up
	update()
	update_day_text(up, streak)

func _on_streak_reset() -> void:
	if not(streak == 1):
		reset(streak)
		streak = 1
		update()
		spawn()

func update():
	$WholeContainer/Panel/Label.text =  "  " + str(streak-1) + ' day streak'

func spawn():
	$WholeContainer/ScrollContainer/DayContainer.spawn()

func update_day_text(up, streak):
	$WholeContainer/ScrollContainer/DayContainer.up_day_text(up, streak)

func reset(final):
	$WholeContainer/ScrollContainer/DayContainer.reset(final)
