extends VBoxContainer
## Fifteen-level pages are a visual grouping of the single sequential campaign.
signal level_selected(index: int)
signal interacted
const Identity = preload("res://scripts/identity.gd")
const PAGE_SIZE := 15
const COLUMNS := 3
const ROWS := 5
const GAP := 10.0
const STARS_CENTER := 0.74
var levels: Array = []
var progress: RefCounted
var dark_mode := false
var current_index := 0
var page_index := 0
var nodes: Dictionary = {}
var grid: Control
var previous_button: Button
var next_button: Button
var range_label: Label

func _ready() -> void:
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_theme_constant_override("separation", 12)
	var pager := HBoxContainer.new()
	pager.add_theme_constant_override("separation", 12)
	add_child(pager)
	previous_button = _page_button(pager, "Trecho anterior", -1)
	range_label = Label.new()
	range_label.name = "LevelRange"
	range_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	range_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	range_label.add_theme_font_size_override("font_size", 18)
	pager.add_child(range_label)
	next_button = _page_button(pager, "Próximo trecho", 1)
	grid = Control.new()
	grid.name = "LevelGrid"
	grid.custom_minimum_size.y = 300
	grid.size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_child(grid)
	grid.resized.connect(_layout_nodes)
	current_index = clampi(current_index, 0, maxi(0, levels.size()-1))
	show_page(current_index / PAGE_SIZE)

func _page_button(parent: Node, caption: String, direction: int) -> Button:
	var button := Button.new()
	button.name = "PreviousPage" if direction < 0 else "NextPage"
	button.icon = load("res://assets/icons/back.svg" if direction < 0 else "res://assets/icons/forward.svg")
	button.theme_type_variation = "IconButton"
	button.expand_icon = true
	button.custom_minimum_size = Vector2.ONE * Identity.ICON_BUTTON_SIZE
	button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.tooltip_text = tr(caption)
	button.accessibility_name = tr(caption)
	button.pressed.connect(func():
		interacted.emit()
		show_page(page_index + direction))
	parent.add_child(button)
	return button

func page_count() -> int:
	return maxi(1, ceili(levels.size() / float(PAGE_SIZE)))

func _is_unlocked(index: int) -> bool:
	return index >= 0 and index < levels.size() and (index == 0 or not progress.record(levels[index-1]).is_empty() or not progress.record(levels[index]).is_empty())

func show_page(index: int) -> void:
	page_index = clampi(index, 0, page_count()-1)
	var first := page_index * PAGE_SIZE
	var end := mini(first + PAGE_SIZE, levels.size())
	for child in grid.get_children():
		grid.remove_child(child)
		child.queue_free()
	nodes.clear()
	range_label.text = tr("Níveis %d–%d") % [first+1, end]
	previous_button.disabled = page_index == 0
	next_button.disabled = page_index == page_count()-1
	for i in range(first, end):
		var record: Dictionary = progress.record(levels[i])
		var button := Button.new()
		button.name = "Level%d" % (i+1)
		button.text = str(i+1)
		button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.disabled = not _is_unlocked(i)
		button.tooltip_text = tr("Nível %d") % (i+1)
		var stars := clampi(int(record.get("stars", 0)), 0, 3)
		button.accessibility_name = button.tooltip_text + (" · " + tr("Bloqueado") if button.disabled else " · " + tr("%d de 3 estrelas") % stars if stars > 0 else "")
		button.add_theme_font_size_override("font_size", 22)
		button.pressed.connect(_open_level.bind(i))
		grid.add_child(button)
		var label := Label.new()
		label.name = "Stars"
		label.text = "★".repeat(stars) + "☆".repeat(3-stars) if stars > 0 else ""
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", 18)
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(label)
		# Anchor the line inside the card, even when the fallback font is taller.
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.grow_vertical = Control.GROW_DIRECTION_BOTH
		label.anchor_right = 1.0
		label.anchor_bottom = STARS_CENTER
		label.anchor_top = STARS_CENTER
		label.offset_top = -14
		label.offset_bottom = 14
		if button.disabled:
			var lock := TextureRect.new()
			lock.name = "LockBadge"
			lock.texture = load("res://assets/icons/lock.svg")
			lock.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			lock.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			lock.mouse_filter = Control.MOUSE_FILTER_IGNORE
			button.add_child(lock)
			lock.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
			lock.offset_left = -6 - Identity.BADGE_SIZE
			lock.offset_right = -6
			lock.offset_top = -6 - Identity.BADGE_SIZE
			lock.offset_bottom = -6
		nodes[i] = [button, label]
	_layout_nodes()
	_refresh_current()

func _open_level(index: int) -> void:
	if not nodes.has(index) or not _is_unlocked(index):
		return
	interacted.emit()
	level_selected.emit(index)

func _refresh_current() -> void:
	_style_node(previous_button)
	_style_node(next_button)
	for i in nodes:
		_style_node(nodes[i][0], i)
		nodes[i][1].add_theme_color_override("font_color", Identity.colors(dark_mode).muted)
	var palette := Identity.colors(dark_mode)
	range_label.add_theme_color_override("font_color", palette.muted)

func _layout_nodes() -> void:
	var cell := Vector2((grid.size.x-GAP*(COLUMNS-1))/COLUMNS, (grid.size.y-GAP*(ROWS-1))/ROWS)
	for i in nodes:
		var local_index: int = i-page_index*PAGE_SIZE
		var button: Button = nodes[i][0]
		button.position = Vector2(local_index%COLUMNS, local_index/COLUMNS) * (cell+Vector2.ONE*GAP)
		button.size = cell

func _style_node(button: Button, index := -1) -> void:
	var pager := index < 0
	var palette := Identity.colors(dark_mode)
	if button.has_node("LockBadge"):
		button.get_node("LockBadge").modulate = palette.muted
	for state in ["normal", "disabled", "hover", "pressed", "hover_pressed", "focus"]:
		var box := StyleBoxFlat.new()
		var highlighted: bool = index == current_index or state in ["hover", "pressed", "hover_pressed"]
		var fill: Color = palette.accent if highlighted else palette.background if state == "disabled" else palette.surface
		box.set_corner_radius_all(14 if pager else 18)
		box.set_border_width_all(1)
		if pager:
			box.bg_color = fill
			box.border_color = palette.border if state == "disabled" else palette.control
			box.set_content_margin_all(8)
		else:
			box.bg_color = Color(fill, .90 if highlighted else .80)
			box.border_color = palette.muted if index == current_index else palette.border
			box.content_margin_left = 6
			box.content_margin_right = 6
			box.content_margin_top = 2
			box.content_margin_bottom = 16
		if state == "focus":
			box.bg_color = Color.TRANSPARENT
			box.border_color = palette.text
			box.set_border_width_all(3)
		button.add_theme_stylebox_override(state, box)

func set_dark_mode(dark: bool) -> void:
	dark_mode = dark
	_refresh_current()
