extends StyleBox
## A filled geometric contour with a single intentional opening near the corner.
@export var bg_color := Color.TRANSPARENT
@export var border_color := Color.WHITE
@export var stroke_width := 2.0
@export var corner_cut := 10.0
@export var opening := 8.0

func _draw(canvas_item: RID, rect: Rect2) -> void:
	var area := rect.grow(-stroke_width * .5)
	var left := area.position.x
	var top := area.position.y
	var right := area.end.x
	var bottom := area.end.y
	var cut := minf(corner_cut, minf(area.size.x, area.size.y) * .2)
	var contour := PackedVector2Array([
		Vector2(left + cut, top), Vector2(right - cut, top),
		Vector2(right, top + cut), Vector2(right, bottom - cut),
		Vector2(right - cut, bottom), Vector2(left + cut, bottom),
		Vector2(left, bottom - cut), Vector2(left, top + cut)])
	if bg_color.a > 0:
		RenderingServer.canvas_item_add_polygon(canvas_item, contour, PackedColorArray([bg_color]))
	var line := PackedVector2Array([Vector2(right - cut - opening, top)])
	for i in [0,7,6,5,4,3,2,1]:
		line.append(contour[i])
	if opening == 0:
		line.append(line[0])
	RenderingServer.canvas_item_add_polyline(canvas_item, line, PackedColorArray([border_color]), stroke_width, true)

func _get_minimum_size() -> Vector2:
	return Vector2(2, 2) * stroke_width

func set_border_width_all(value: int) -> void:
	stroke_width = value

func set_corner_radius_all(value: int) -> void:
	corner_cut = minf(value, 12)
