extends Control
## Small reusable vector vignettes, using only the existing semantic palette.
const Identity = preload("res://scripts/identity.gd")
var kind := "practice"
var dark_mode := false

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	custom_minimum_size.y = 72
	resized.connect(queue_redraw)

func set_dark_mode(value: bool) -> void:
	dark_mode = value
	queue_redraw()

func _draw() -> void:
	var palette := Identity.colors(dark_mode)
	var offset := Vector2(size.x * .5 - 66, 0)
	var ink: Color = palette.control
	var sand := Identity.sand_palette(dark_mode)
	if kind == "retry":
		_polygon([Vector2(16,38),Vector2(64,17),Vector2(112,38),Vector2(64,59)],palette.accent,offset)
		_line([Vector2(16,38),Vector2(16,49),Vector2(64,70),Vector2(112,49),Vector2(112,38)],ink,offset)
		_line([Vector2(20,36),Vector2(64,17),Vector2(112,38),Vector2(64,59),Vector2(64,65)],ink,offset)
		# A suspended seed expresses another attempt, without a competing button.
		_polygon([Vector2(56,8),Vector2(64,0),Vector2(72,8),Vector2(64,16)],sand.gold,offset)
		_line([Vector2(56,8),Vector2(64,0),Vector2(72,8),Vector2(64,16),Vector2(60,12)],ink,offset)
	else:
		# Three minimal open vessels form an original ascending composition.
		for i in 3:
			var x := 27.0 + i*36
			var y := 18.0 - i*5
			_polygon([Vector2(x-9,45-i*3),Vector2(x+9,45-i*3),Vector2(x+9,60),Vector2(x-9,60)],sand[["coral","aqua","gold"][i]],offset)
			_line([Vector2(x-11,y+4),Vector2(x-11,57),Vector2(x-7,62),Vector2(x+7,62),Vector2(x+11,57),Vector2(x+11,y),Vector2(x+3,y)],ink,offset)
		_line([Vector2(8,69),Vector2(75,69)],Color(ink,.55),offset)
		_line([Vector2(84,69),Vector2(124,69)],Color(ink,.55),offset)

func _line(points: Array, color: Color, offset: Vector2) -> void:
	var line := PackedVector2Array()
	for point in points: line.append(point+offset)
	draw_polyline(line,color,Identity.STROKE,true)

func _polygon(points: Array, color: Color, offset: Vector2) -> void:
	var shape := PackedVector2Array()
	for point in points: shape.append(point+offset)
	draw_colored_polygon(shape,color)
