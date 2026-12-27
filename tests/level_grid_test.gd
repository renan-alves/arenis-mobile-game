extends SceneTree
const Progress = preload("res://scripts/progress.gd")
const Preferences = preload("res://scripts/preferences.gd")
var checks := 0
var failures := 0
func check(value: bool, message: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(message)
func _initialize() -> void: _run.call_deferred()
func settle() -> void:
	for i in 5: await process_frame
func _run() -> void:
	root.size = Vector2i(540,960)
	var path := OS.get_environment("TEMP").path_join("arenis-grid-%d" % Time.get_ticks_usec())
	var app = load("res://scenes/main.tscn").instantiate()
	app.progress = Progress.new(path+".progress")
	app.preferences = Preferences.new(path+".prefs")
	app.preferences.basic_tutorial_seen = true
	app.preferences.theme_mode = "light"
	app.preferences.language_mode = "pt_BR"
	root.add_child(app)
	await settle()
	var map = app.find_child("JourneyMap",true,false)
	check(map.nodes.size()==15 and map.page_count()==10 and map.page_index==0,"New profile sees the first fifteen levels of one 150-level campaign")
	check(map.previous_button.disabled and not map.next_button.disabled,"First page has only a forward navigation action")
	check(not map.nodes[0][0].disabled and map.nodes[1][0].disabled,"Grid preserves sequential access")
	map._open_level(1)
	check(app.screen=="levels" and app.game==null,"Locked level guard prevents starting a board")
	map.nodes[0][0].pressed.emit()
	app._close_modal(false)
	check(app.screen=="game" and app.level_index==0,"One tap on an unlocked tile starts the level directly")
	app._show_levels()
	await settle()
	map=app.find_child("JourneyMap",true,false)
	map.next_button.pressed.emit()
	await settle()
	check(map.page_index==1 and map.range_label.text=="Níveis 16–30","Future page previews the correct range")
	check(map.nodes.values().all(func(pair): return pair[0].disabled),"Future levels stay locked after browsing")
	check(app.screen=="levels" and map.current_index==0,"Browsing a future page never starts or retargets a level")
	app._show_levels()
	await settle()
	map=app.find_child("JourneyMap",true,false)
	map.show_page(999)
	check(map.page_index==9 and map.nodes.has(149) and map.next_button.disabled,"Final page ends at Level 150 and cannot advance past the campaign")
	map.show_page(-9)
	check(map.page_index==0 and map.previous_button.disabled,"Backward navigation cannot move before the first page")
	app.progress.attempts.clear()
	for i in 15:
		app.progress.records[app.levels[i].id]={"version":1,"stars":3,"best_moves":int(app.levels[i].minimum_moves)}
	var before: Dictionary = app.progress.records.duplicate(true)
	app._show_levels()
	await settle()
	map=app.find_child("JourneyMap",true,false)
	check(map.page_index==1 and map.current_index==15,"Opening the campaign points at the next uncompleted level")
	map.previous_button.pressed.emit()
	check(map.nodes[4][1].text=="★★★","Browsing completed levels preserves their stars")
	map.nodes[4][0].pressed.emit()
	app._close_modal(false)
	await settle()
	check(app.screen=="game" and app.level_index==4,"One tap on a completed tile immediately opens that level for replay")
	var proofs: Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://docs/relatorios/jornada-v3-provas.json"))
	var step: Array=proofs.results[4].solution[0]
	app.game.pour(int(step[0]),int(step[1]))
	app._save_attempt()
	var pending: Dictionary=app.game.snapshot()
	app._show_levels()
	await settle()
	map=app.find_child("JourneyMap",true,false)
	check(map.page_index==0 and map.current_index==4,"Saved attempt is prioritized when returning to the campaign")
	map.nodes[3][0].pressed.emit()
	check(is_instance_valid(app.overlay) and app.screen=="levels" and app.game.snapshot()==pending,"Direct tap keeps the confirmation before replacing an ongoing attempt")
	app._close_modal(false)
	map.nodes[4][0].pressed.emit()
	app._close_modal(false)
	check(app.screen=="game" and app.level_index==4 and app.game.snapshot()==pending,"Tapping the current tile resumes the saved board without replacing it")
	app._show_levels()
	await settle()
	check(app.progress.records==before,"Browsing, replaying and resuming do not change saved stars")
	for viewport in [Vector2i(540,960),Vector2i(540,800)]:
		root.size=viewport
		await settle()
		app._apply_safe_top(540,28)
		app.apply_banner_measurement(540,90)
		for locale in ["pt_BR","en","es_419"]:
			app.Localization.apply(locale)
			for dark in [false,true]:
				if app.dark_mode != dark: app._toggle_theme()
				app._show_levels()
				await settle()
				map=app.find_child("JourneyMap",true,false)
				map.show_page(9)
				await settle()
				check(map.dark_mode==dark and map.range_label.text==tr("Níveis %d–%d") % [136,150],"Range and palette follow language/theme on every viewport")
				check(map.get_global_rect().end.y < app.banner.get_global_rect().position.y,"Grid stays above adaptive banner with safe insets")
				check(app.find_child("CampaignMapScroll",true,false)==null,"Home has no scrolling surface")
				var rects: Array[Rect2]=[]
				for pair in map.nodes.values():
					var tile: Rect2=pair[0].get_global_rect()
					check(map.grid.get_global_rect().grow(.1).encloses(tile),"Every tile stays inside its grid")
					check(tile.size.y>=50 and tile.size.x>=80,"Fifteen tiles retain usable touch surfaces on short screens")
					check(not rects.any(func(other): return tile.intersects(other)),"Tiles never overlap")
					rects.append(tile)
				map.show_page(0)
				await settle()
				var tile: Rect2 = map.nodes[4][0].get_global_rect()
				var stars: Rect2 = map.nodes[4][1].get_global_rect()
				check(tile.end.y - stars.get_center().y >= 16, "Stars have a visible lower inset on short and tall cards")
				var heading: Label = app.find_child("MenuHeading",true,false)
				check(heading.text == tr("Sua jornada") and heading.get_line_count() == 1, "The journey title fits on one line in the header")
				check(map.nodes[4][1].get_theme_color("font_color")==app.colors.muted,"Stars follow the current theme after paging")
	app.queue_free()
	await settle()
	await create_timer(.2).timeout
	print("LEVEL GRID: %d checks, %d failures" % [checks,failures])
	quit(1 if failures else 0)
