extends Control

signal tapped(index: int)
signal origin_requested(index: int)
const Identity = preload("res://scripts/identity.gd")
const POUR_ANGLE := 1.68
const TOP_PADDING := 26.0
const BOTTOM_PADDING := 6.0
const SYMBOLS := {"coral": "●", "aqua": "≈", "gold": "◆", "lilac": "+", "sky": "▲", "sage": "■", "rose": "○", "peach": "≡", "indigo": "×", "mint": "✦"}
var symbols_enabled := false
var dark_mode := false
var index := 0
var units: Array = []
var reveal_progress: Dictionary = {}
var knowledge_initialized := false
var known: Dictionary = {}:
	set(value):
		if knowledge_initialized:
			for token in units:
				if value.has(token.id) and not known.has(token.id):
					reveal_progress[token.id] = 0.0
		known = value.duplicate()
		knowledge_initialized = true
var active_pour_bottom := -1
var capacity := 3
var locked := false
var unlock_color := ""
var selected := false
var valid_target := false
var interactive := true
var tube_height := 252.0
var fill_units := -1.0
var hold_timer := Timer.new()
var long_pressed := false
var selection_strength := 0.0:
	set(value):
		selection_strength = value
		queue_redraw()
var selection_tween: Tween
var pour_offset := Vector2.ZERO
var pour_angle := 0.0
var pour_scale := 1.0
var landing_peak := 0.0

func set_selected(value: bool) -> void:
	if selected == value:
		return
	selected = value
	if is_instance_valid(selection_tween):
		selection_tween.kill()
	selection_tween = create_tween()
	selection_tween.tween_property(self, "selection_strength", 1.0 if value else 0.0, 0.16).set_trans(Tween.TRANS_SINE)

func visual_transform() -> Transform2D:
	var pivot := Vector2(size.x / 2, TOP_PADDING)
	return Transform2D(pour_angle, Vector2.ONE * pour_scale, 0.0, pivot + pour_offset + Vector2(0, -4 * selection_strength)) * Transform2D(0, -pivot)

func mouth_position() -> Vector2:
	return global_position + visual_transform() * Vector2(size.x / 2, TOP_PADDING)

func receive_sand(amount: float) -> void:
	fill_units = amount
	# Build a small mound beneath the stream, then let it settle. Limiting
	# its height relative to a layer keeps the impact point rising smoothly.
	var unit_height := (tube_height - 7) / capacity
	landing_peak = minf(5.0, unit_height * .13) * sin(PI * fposmod(amount, 1.0))
	queue_redraw()

func surface_position() -> Vector2:
	var amount := float(units.size()) if fill_units < 0 else fill_units
	var unit_height := (tube_height - 7) / capacity
	return global_position + visual_transform() * Vector2(size.x / 2, TOP_PADDING + tube_height - 3 - amount * unit_height - landing_peak)

func spout_position() -> Vector2:
	var lip := Vector2(size.x / 2 + signf(sin(pour_angle)) * 23, TOP_PADDING + 2)
	return global_position + visual_transform() * lip

func _process(delta: float) -> void:
	if reveal_progress.is_empty():
		return
	for id in reveal_progress.keys():
		reveal_progress[id] = minf(1.0, reveal_progress[id] + delta / .28)
		if reveal_progress[id] >= 1:
			reveal_progress.erase(id)
	queue_redraw()

func _ready() -> void:
	custom_minimum_size = Vector2(88, tube_height + TOP_PADDING + BOTTOM_PADDING)
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	tooltip_text = tr("Tubo %d") % (index + 1)
	resized.connect(queue_redraw)
	hold_timer.one_shot = true
	hold_timer.wait_time = 0.4
	add_child(hold_timer)
	hold_timer.timeout.connect(func():
		if interactive:
			long_pressed = true
			origin_requested.emit(index))

func _gui_input(event: InputEvent) -> void:
	if interactive and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			long_pressed = false
			hold_timer.start()
		else:
			hold_timer.stop()
			if not long_pressed:
				tapped.emit(index)
		accept_event()
	elif event is InputEventMouseMotion and hold_timer.time_left > 0 and event.relative.length() > 12:
		hold_timer.stop()

func _draw() -> void:
	draw_set_transform_matrix(visual_transform())
	var colors := Identity.colors(dark_mode)
	var palette := Identity.sand_palette(dark_mode)
	var width := 52.0
	var left := (size.x - width) / 2
	var top := TOP_PADDING
	var bottom := top + tube_height
	var radius := width / 2
	var border: Color = colors.control
	if selection_strength > 0 and active_pour_bottom < 0:
		var marker := PackedVector2Array([Vector2(size.x / 2 - 4, top - 13), Vector2(size.x / 2, top - 9), Vector2(size.x / 2 + 4, top - 13)])
		draw_polyline(marker, Color(colors.text, selection_strength), 1.4, true)
	# Avoid showing other tubes through the empty part of the moving glass.
	var glass_alpha := lerpf(.16 if dark_mode else .25, .96, smoothstep(0.0, 1.1, absf(pour_angle)))
	draw_colored_polygon(_band(top, bottom, left, width, bottom, radius), Color(colors.surface, glass_alpha))
	var inner_left := left + 3
	var inner_width := width - 6
	var inner_bottom := bottom - 3
	var inner_radius := inner_width / 2
	var unit_height := (inner_bottom - top - 4) / capacity
	var tilted := active_pour_bottom >= 0 and absf(pour_angle) > .001
	var layers: Array[PackedVector2Array] = []
	if tilted:
		layers = _tilted_layers(inner_left, inner_width, inner_bottom, unit_height)
	for j in units.size():
		var fraction := clampf(fill_units - j, 0, 1) if fill_units >= 0 else 1.0
		if fraction * unit_height < 0.08:
			continue
		var token: Dictionary = units[j]
		var revealed: float = reveal_progress.get(token.id, 1.0) if known.has(token.id) else 0.0
		var color: Color = colors.hidden.lerp(palette[token.color], revealed)
		var y0 := inner_bottom - (j + fraction) * unit_height
		var y1 := inner_bottom - j * unit_height
		var peak := landing_peak if j == ceili(fill_units) - 1 else 0.0
		var sand_polygon := layers[j] if tilted else _band(y0 + peak, y1, inner_left, inner_width, inner_bottom, inner_radius)
		if peak > .01:
			# A symmetric crest balances the lower edges on either side.
			var right := sand_polygon[-1].x
			var left_edge := sand_polygon[0].x
			for sample in range(1, 16):
				var t := sample / 16.0
				sand_polygon.append(Vector2(lerpf(right, left_edge, t), y0 + peak * cos(TAU * t)))
		if sand_polygon.size() < 3:
			continue
		draw_colored_polygon(sand_polygon, color)
		var rest_center := Vector2(size.x / 2, (y0 + y1) / 2)
		var label_center := _layer_center(sand_polygon) if tilted else rest_center
		for grain in 10:
			var gy := lerpf(y0, y1, 0.08 + fmod(float(grain * 13 + j * 7), 97) / 97 * 0.84)
			var span := _span(gy, inner_left, inner_width, inner_bottom, inner_radius)
			if span.y - span.x > 4:
				var gx := span.x + 2 + fmod(float(grain * 31 + j * 17), span.y - span.x - 4)
				var grain_pos := Vector2(gx, gy) + (label_center - rest_center)
				if Geometry2D.is_point_in_polygon(grain_pos, sand_polygon):
					draw_circle(grain_pos, 0.65, Color(1, 1, 1, 0.12 if dark_mode else 0.22))
		if revealed < 1.0:
			var ink := Color(colors.text, (1.0 - revealed) * .26)
			var bounds := Rect2(sand_polygon[0],Vector2.ZERO)
			for point in sand_polygon: bounds = bounds.expand(point)
			for row in range(int(bounds.position.y)+3, int(bounds.end.y), 7):
				for column in range(int(bounds.position.x)+3, int(bounds.end.x), 8):
					var first := Vector2(column,row)
					var last := first+Vector2(2,2)
					if Geometry2D.is_point_in_polygon(first,sand_polygon) and Geometry2D.is_point_in_polygon(last,sand_polygon):
						draw_line(first,last,ink,1.0,true)
			if y1 - y0 > 17:
				var mystery_font := get_theme_font("font", "Label")
				var mystery_width := mystery_font.get_string_size("?", HORIZONTAL_ALIGNMENT_LEFT, -1, 17).x
				draw_string(mystery_font, label_center + Vector2(-mystery_width/2,6), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color(colors.text, 1.0 - revealed))
		var symbol := _symbol_for(token)
		if not symbol.is_empty():
			var font := get_theme_font("font", "Label")
			var text_width := font.get_string_size(symbol, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
			draw_string(font, label_center + Vector2(-text_width/2,5), symbol, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Identity.sand_symbol_color(dark_mode))
	var outline := PackedVector2Array([Vector2(left, top), Vector2(left, bottom - radius)])
	for i in 25:
		var angle := PI - float(i) / 24 * PI
		outline.append(Vector2(left + radius + cos(angle) * radius, bottom - radius + sin(angle) * radius))
	outline.append(Vector2(left + width, top))
	draw_polyline(outline, border, Identity.STROKE, true)
	var rim := PackedVector2Array()
	for i in 29:
		var angle := .30 + (TAU - .70)*i/28.0
		rim.append(Vector2(left+width/2+cos(angle)*(width/2+2),top+sin(angle)*2.4))
	draw_polyline(rim, border, Identity.STROKE, true)
	draw_line(Vector2(left + 5, top + 10), Vector2(left + 5, top + 27), Color(border, .35), 1.3, true)
	if locked:
		var center := Vector2(size.x / 2, 12)
		draw_arc(center, 6, PI, TAU, 16, colors.text, 1.8, true)
		draw_style_box(_lock_style(colors, palette.get(unlock_color, colors.accent)), Rect2(center + Vector2(-9, 0), Vector2(18, 11)))

# A retained layer is a strip between two height profiles across the tube.
# Its upper edge leans toward the low wall, with more slip near the surface.
func _bank_surface(floor_line: PackedVector2Array, layer: int, sweep: float, area: float) -> PackedVector2Array:
	var profile := PackedVector2Array()
	var depth := (layer + 1.0) / active_pour_bottom
	var bend := lerpf(-.38, .46, depth)
	var reach := sweep * lerpf(.24, 1.0, depth * depth)
	var axis := signf(pour_angle)
	var center := (floor_line[0].x + floor_line[-1].x) * .5
	var radius := floor_line[-1].x - center
	for p in floor_line:
		var u := axis * (p.x - center) / radius
		# A soft crest and toe instead of parallel straight cuts through the sand.
		var ramp := u * (.52 + .48 * u * u) - bend * (u * u - 1.0 / 3.0)
		profile.append(Vector2(p.x, -reach * ramp))
	# Translate the curve to preserve the upright area, even where a sloping
	# surface would intersect the rounded base or the layer below it.
	var lip := TOP_PADDING + 4
	var low := lip - reach * 1.5
	var high := TOP_PADDING + tube_height + reach * 1.5
	for iteration in 15:
		var y := (low + high) * .5
		var filled := 0.0
		var previous := 0.0
		for k in profile.size():
			var height := maxf(0.0, floor_line[k].y - maxf(lip, y + profile[k].y))
			if k > 0:
				filled += (previous + height) * .5 * (profile[k].x - profile[k - 1].x)
			previous = height
		if filled > area:
			low = y
		else:
			high = y
	for k in profile.size():
		profile[k].y = clampf((low + high) * .5 + profile[k].y, lip, floor_line[k].y)
	return profile

func _bank_strip(lower: PackedVector2Array, upper: PackedVector2Array) -> PackedVector2Array:
	var first := 0
	var last := lower.size() - 1
	while first < last and lower[first + 1].y == upper[first + 1].y:
		first += 1
	while last > first and lower[last - 1].y == upper[last - 1].y:
		last -= 1
	var strip := lower.slice(first, last + 1)
	for k in range(last, first - 1, -1):
		if upper[k].y < lower[k].y:
			strip.append(upper[k])
	return strip

func _tilted_layers(left: float, width: float, bottom: float, unit_height: float) -> Array[PackedVector2Array]:
	var layers: Array[PackedVector2Array] = []
	var radius := width * .5
	var lip := TOP_PADDING + 2
	var floor_line := _band(bottom - radius, bottom, left, width, bottom, radius)
	var outgoing := units.size() - active_pour_bottom
	var drained := clampf((units.size() - fill_units) / outgoing, 0.0, 1.0)
	var headroom := (capacity - active_pour_bottom) * unit_height
	var tilt := absf(pour_angle) / POUR_ANGLE
	var sweep := minf(radius * 4.0, headroom * 1.14) * tilt * lerpf(.36, 1.0, drained)
	for j in active_pour_bottom:
		var y := bottom - j * unit_height
		var area := _polygon_area(_band(y - unit_height, y, left, width, bottom, radius))
		var surface := _bank_surface(floor_line, j, sweep, area)
		layers.append(_bank_strip(floor_line, surface))
		floor_line = surface

	# Only the outgoing colour reaches the lip. Its free surface remains
	# horizontal in world space, above the last retained profile.
	var remaining := PackedVector2Array([Vector2(left, lip)])
	remaining.append_array(floor_line)
	remaining.append(Vector2(left + width, lip))
	var gravity := Vector2.DOWN.rotated(-pour_angle)
	for j in range(active_pour_bottom, units.size()):
		var fraction := clampf(fill_units - j, 0.0, 1.0)
		if fraction * unit_height < .08:
			break
		var y := bottom - j * unit_height
		var area := _polygon_area(_band(y - unit_height, y, left, width, bottom, radius)) * fraction
		var plane := _sand_plane(remaining, area / _polygon_area(remaining), gravity)
		layers.append(_clip_plane(remaining, plane, true, gravity))
		remaining = _clip_plane(remaining, plane, false, gravity)
	return layers

func _layer_center(points: PackedVector2Array) -> Vector2:
	# The rounded bottom has many more vertices than the straight edges.
	# Weight the center by triangle area so labels stay on the moving sand.
	var center := Vector2.ZERO
	var weight := 0.0
	for i in range(1, points.size() - 1):
		var a := points[i] - points[0]
		var b := points[i + 1] - points[0]
		var area := a.cross(b)
		center += (a + b) * area
		weight += area
	return points[0] + center / (3 * weight) if not is_zero_approx(weight) else points[0]

func _polygon_area(points: PackedVector2Array) -> float:
	var area := 0.0
	for i in points.size():
		area += points[i].cross(points[(i + 1) % points.size()])
	return absf(area) * .5

func _clip_plane(points: PackedVector2Array, plane: float, below: bool, normal: Vector2) -> PackedVector2Array:
	var result := PackedVector2Array()
	if points.is_empty():
		return result
	var previous := points[-1]
	var previous_distance := previous.dot(normal) - plane
	for current in points:
		var distance := current.dot(normal) - plane
		var inside := distance >= 0 if below else distance <= 0
		var previous_inside := previous_distance >= 0 if below else previous_distance <= 0
		if inside != previous_inside:
			result.append(previous.lerp(current, previous_distance / (previous_distance - distance)))
		if inside:
			result.append(current)
		previous = current
		previous_distance = distance
	return result

func _sand_plane(cavity: PackedVector2Array, fraction: float, normal: Vector2) -> float:
	var low := INF
	var high := -INF
	for point in cavity:
		var height := point.dot(normal)
		low = minf(low, height)
		high = maxf(high, height)
	if fraction <= 0:
		return high + 1.0
	if fraction >= 1:
		return low - 1.0
	var desired_area := _polygon_area(cavity) * fraction
	for iteration in 14:
		var middle := (low + high) * .5
		if _polygon_area(_clip_plane(cavity, middle, true, normal)) > desired_area:
			low = middle
		else:
			high = middle
	return (low + high) * .5

func _span(y: float, left: float, width: float, bottom: float, radius: float) -> Vector2:
	var half := width / 2
	if y > bottom - radius:
		var dy := minf(radius, y - (bottom - radius))
		half = sqrt(maxf(0, radius * radius - dy * dy))
	return Vector2(left + width / 2 - half, left + width / 2 + half)

func _symbol_for(unit: Dictionary) -> String:
	return str(SYMBOLS.get(unit.color, "")) if symbols_enabled and known.has(unit.id) else ""

func _band(top: float, bottom: float, left: float, width: float, bowl_bottom: float, radius: float) -> PackedVector2Array:
	# Keep straight walls straight. Sample the bowl at the same resolution
	# regardless of the column height, including when a layer spans the tube.
	var points := PackedVector2Array()
	var curve_y := bowl_bottom - radius
	if top < curve_y:
		points.append(Vector2(left, top))
	if bottom <= curve_y:
		points.append(Vector2(left, bottom))
		points.append(Vector2(left + width, bottom))
	else:
		var first := asin(clampf((top - curve_y) / radius, 0.0, 1.0))
		var last := asin(clampf((bottom - curve_y) / radius, 0.0, 1.0))
		var center := Vector2(left + width * .5, curve_y)
		for i in 13:
			points.append(center + Vector2.LEFT.rotated(-lerpf(first, last, i / 12.0)) * radius)
		for i in range(11 if bottom >= bowl_bottom else 12, -1, -1):
			points.append(center + Vector2.RIGHT.rotated(lerpf(first, last, i / 12.0)) * radius)
	if top < curve_y:
		points.append(Vector2(left + width, top))
	return points

func _lock_style(colors: Dictionary, fill: Color) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = fill
	box.border_color = colors.text
	box.set_border_width_all(1)
	box.set_corner_radius_all(2)
	return box
