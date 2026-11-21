extends RigidBody2D

var day

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	day = 0
	day_pass(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("LeftC"):
		day_pass(1)
	if Input.is_action_just_pressed("RightC"):
		queue_free()

func day_pass(by):
	day += by
	$Day_spr.animation = str(day)
	if day == 6:
		day = -1
	$Day_spr.play()
	move_local_x(35)
