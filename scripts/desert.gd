extends Control
## Flat vector dunes. Shared by startup and journey.
const Identity = preload("res://scripts/identity.gd")
var dark_mode := false:
	set(value):
		dark_mode = value
		queue_redraw()
var subdued := false:
	set(value):
		subdued = value
		queue_redraw()
func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	resized.connect(queue_redraw)
func _draw() -> void:
	var sky := Color("182d38") if dark_mode else Color("f5f0e6")
	var horizon := Color("283c43") if dark_mode else Color("f8f5ee")
	draw_rect(Rect2(Vector2.ZERO, size), sky)
	# Two flat planes replace the old 24-band gradient without introducing colors.
	draw_colored_polygon(PackedVector2Array([Vector2(0,size.y*.38),Vector2(size.x,size.y*.31),size,Vector2(0,size.y)]), horizon)
	var opacity := 0.24 if subdued else 0.65
	if dark_mode:
		for point in [Vector2(.17,.13),Vector2(.35,.23),Vector2(.68,.12),Vector2(.89,.32)]:
			draw_circle(point * size, 1.1, Color(0.8, 0.86, 0.85, opacity * .35))
	var shades := [Color("b9a783"),Color("ccb99a"),Color("e2d4bb")] if not dark_mode else [Color("36454b"),Color("3c4e51"),Color("435953")]
	if not subdued:
		shades = [Color("ac956f"),Color("c2a981"),Color("dcc39c")] if not dark_mode else [Color("344c56"),Color("3e5b61"),Color("527266")]
	for layer in 3:
		var points := PackedVector2Array()
		for i in 65:
			var x := i * size.x / 64.0
			var y := size.y * (.65 + layer * .12) + sin(i / 64.0 * 4.5 + layer * 1.9) * (45 - layer * 7)
			points.append(Vector2(x,y))
		var ridge := points.duplicate()
		points.append(Vector2(size.x,size.y));points.append(Vector2(0,size.y))
		var strength: float = .25 + layer * .15 if subdued else .32 + layer * .18
		draw_colored_polygon(points, Color(shades[layer], opacity * strength))

		# Broken once at a deliberate interval; never a dashed or distressed line.
		var ink := Color(Identity.colors(dark_mode).control, .12 if subdued else .30)
		draw_polyline(ridge.slice(0,26), ink, Identity.STROKE, true)
		draw_polyline(ridge.slice(29), ink, Identity.STROKE, true)
