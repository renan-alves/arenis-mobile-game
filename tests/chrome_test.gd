extends SceneTree
const Progress = preload("res://scripts/progress.gd")
const Preferences = preload("res://scripts/preferences.gd")
const Identity = preload("res://scripts/identity.gd")
var checks := 0
var failures := 0
class NativeThemeProbe extends RefCounted:
	var themes: Array = []
	func set_system_bar_theme(dark: bool) -> void: themes.append(dark)
func check(value: bool, message: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(message)
func _initialize() -> void: _run.call_deferred()
func settle() -> void:
	for frame in 5: await process_frame
func _run() -> void:
	for dimensions in [Vector2i(540,960),Vector2i(540,800)]:
		root.size = dimensions
		var app = load("res://scenes/main.tscn").instantiate()
		var path := OS.get_environment("TEMP").path_join("arenis-chrome-%d" % Time.get_ticks_usec())
		app.progress = Progress.new(path+".progress")
		app.preferences = Preferences.new(path+".prefs")
		app.preferences.theme_mode = "light"
		app.preferences.language_mode = "pt_BR"
		app.preferences.basic_tutorial_seen = true
		root.add_child(app)
		await settle()
		app.apply_banner_measurement(1080,180)
		await settle()
		var map = app.find_child("JourneyMap",true,false)
		var tile_rect: Rect2 = map.nodes[0][0].get_global_rect()
		var banner_rect: Rect2 = app.banner.get_global_rect()
		for reported in [180,180,0,180]:
			app.apply_banner_measurement(1080,reported)
			await settle()
			check(map.nodes[0][0].get_global_rect()==tile_rect and app.banner.get_global_rect()==banner_rect,"Loading, duplicate callbacks and unavailable banner never displace level tiles")
		check(is_equal_approx(app.banner_height_units,180.0*app.size.x/1080.0),"SDK pixels reserve space at the actual viewport scale")
		check(map.nodes[14][0].get_global_rect().end.y<banner_rect.position.y,"Last row stays above the reserved ad slot")
		for control in [app.theme_button,app.find_child("Configurações",true,false),map.previous_button,map.next_button]:
			check(control.size==Vector2(64,64) and control.expand_icon and control.get_theme_constant("icon_max_width")==48,"Global and navigation controls share a 48-unit icon in a 64-unit target")
		check(absf(app.theme_button.get_global_rect().get_center().y-app.mascot.get_global_rect().get_center().y)<1,"Larger global theme control stays centered with the mascot")
		var badge = map.nodes[1][0].find_child("LockBadge",true,false)
		check(badge.size==Vector2(24,24) and map.nodes[1][0].get_global_rect().encloses(badge.get_global_rect()),"Lock badges grow without leaving their cards")
		var native_probe := NativeThemeProbe.new()
		app.services.native = native_probe
		app._apply_theme()
		app._toggle_theme()
		app._toggle_theme()
		check(native_probe.themes==[false,true,false],"System bar contrast follows the actual game theme, including manual overrides")
		app.services.native = null
		app._start(0,true)
		app._close_modal(false)
		await settle()
		var board_rect: Rect2 = app.board.get_global_rect()
		app.apply_banner_measurement(1080,180)
		await settle()
		check(app.board.get_global_rect()==board_rect,"An ad appearing mid-level does not resize or reposition the tubes")
		for control in app.toolbar.get_children():
			if control is Button:
				check(control.size==Vector2(64,64) and control.expand_icon,"Every game toolbar icon uses the enlarged scale")
		app._show_level_menu()
		await settle()
		for icon in app.overlay.find_children("ActionIcon","TextureRect",true,false):
			var button: Button = icon.get_parent()
			var style := button.get_theme_stylebox("normal")
			check(icon.size==Vector2(40,40) and style.content_margin_left==style.content_margin_right and icon.get_global_rect().end.x<button.get_global_rect().position.x+style.content_margin_left,"Text actions keep their labels centered and separate from enlarged icons")
		check(app.progress.records.is_empty(),"Chrome changes do not create completed levels")
		app.queue_free()
		await settle()
	print("CHROME: %d checks, %d failures" % [checks,failures])
	quit(1 if failures else 0)
