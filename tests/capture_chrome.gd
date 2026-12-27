extends SceneTree
var viewport: SubViewport
var app: Control
var output := "res://docs/relatorios/imagens/controles-0.6.10"
func _initialize() -> void:
	root.hide()
	_run.call_deferred()
func capture(name: String) -> void:
	await create_timer(.4).timeout
	await RenderingServer.frame_post_draw
	var error := viewport.get_texture().get_image().save_png(output.path_join(name+".png"))
	if error != OK: push_error("Capture failed: "+name)
func _run() -> void:
	DirAccess.make_dir_recursive_absolute(output)
	viewport=SubViewport.new()
	viewport.size=Vector2i(540,960)
	viewport.render_target_update_mode=SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	app=load("res://scenes/main.tscn").instantiate()
	var path := OS.get_environment("TEMP").path_join("arenis-capture-grid-%d" % Time.get_ticks_usec())
	app.progress=load("res://scripts/progress.gd").new(path+".progress")
	app.preferences=load("res://scripts/preferences.gd").new(path+".prefs")
	app.preferences.theme_mode="light"
	app.preferences.language_mode="pt_BR"
	app.preferences.basic_tutorial_seen=true
	viewport.add_child(app)
	await capture("new-profile-light")
	for i in 5: app.progress.records[app.levels[i].id]={"version":1,"stars":3 if i%2==0 else 2,"best_moves":int(app.levels[i].minimum_moves)}
	app._show_levels()
	await capture("grid-light")
	app._toggle_theme()
	await capture("grid-dark")
	app.find_child("JourneyMap",true,false).show_page(1)
	await capture("future-dark")
	app._toggle_theme()
	viewport.size=Vector2i(540,800)
	app.size=Vector2(540,800)
	app._apply_safe_top(540,28)
	app.apply_banner_measurement(540,90)
	app._show_levels()
	await capture("short-safe-insets")
	app.Localization.apply("es_419")
	app._show_levels()
	app.find_child("JourneyMap",true,false).show_page(9)
	await capture("last-page-spanish")
	viewport.size=Vector2i(540,960)
	app.size=Vector2(540,960)
	app.Localization.apply("pt_BR")
	app._start(0,true)
	app._close_modal(false)
	await capture("game-light")
	app._show_level_menu()
	await capture("menu-light")
	app._toggle_theme()
	await capture("menu-dark")
	app._close_modal(false)
	app._show_settings()
	await capture("settings-dark")
	app.queue_free()
	await process_frame
	await create_timer(.2).timeout
	print("Grid previews: "+output)
	quit()
