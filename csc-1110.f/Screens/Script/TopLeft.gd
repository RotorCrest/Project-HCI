extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SubT_retext("")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func TL_retext(TLtext):
	$TL.text = str(TLtext)

func SubT_retext(TLtext):
	$SubT.text = str(TLtext)

func Im(Pfp):
	var image = Image.load_from_file(Pfp)
	var logo = ImageTexture.create_from_image(image)
	$TLp.texture = logo
