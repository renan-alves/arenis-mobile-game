extends CanvasLayer
## One shared desert renderer; the grid is revealed only after the mascot is gone.
signal mascot_hidden
const Desert = preload("res://scripts/desert.gd")
const Mascot = preload("res://scripts/mascot.gd")
const MIN_VISIBLE_SECONDS := .35
const MASCOT_FADE_SECONDS := .35
var dark_mode := false
var cover: Control
var background: Control
var mascot: Control
var started_at := 0
var dismissing := false

func _ready() -> void:
	layer = 200
	started_at = Time.get_ticks_msec()
	cover = Control.new()
	cover.name = "StartupCover"
	add_child(cover)
	cover.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	cover.mouse_filter = Control.MOUSE_FILTER_STOP
	background = Desert.new()
	background.name = "StartupDesert"
	background.dark_mode = dark_mode
	cover.add_child(background)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mascot = Mascot.new()
	mascot.name = "StartupMascot"
	mascot.dark_mode = dark_mode
	cover.add_child(mascot)
	mascot.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	mascot.offset_left = -112
	mascot.offset_right = 112
	mascot.offset_top = -112
	mascot.offset_bottom = 112

func dismiss_when_ready() -> void:
	if dismissing: return
	dismissing = true
	# Wait for layout before starting the fade, even when data loads instantly.
	await get_tree().process_frame
	await get_tree().process_frame
	if Engine.has_singleton("ArenisAndroid"):
		# Release the native starting window only after the themed scene exists
		# in the render buffer, never on the engine's fixed boot clear color.
		await RenderingServer.frame_post_draw
		Engine.get_singleton("ArenisAndroid").startup_frame_ready()
	var remaining := MIN_VISIBLE_SECONDS - (Time.get_ticks_msec()-started_at)/1000.0
	if remaining > 0: await get_tree().create_timer(remaining).timeout
	var fade := create_tween()
	fade.tween_property(mascot,"modulate:a",0.0,MASCOT_FADE_SECONDS).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	await fade.finished
	# This signal fires with alpha exactly zero; the parent may now reveal UI.
	mascot_hidden.emit()
	queue_free()
