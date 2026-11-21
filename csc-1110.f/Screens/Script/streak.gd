extends Control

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
		sub += 1

func _on_streak_reset() -> void:
	if not(streak == 1):
		streak = 1
		update()

func update():
	$WholeContainer/Panel/Label.text =  "  " + str(streak) + ' day streak'

func spawn():
	#$PanelContainer/DayContainer/SpawnP.add_child(mob)
	pass
