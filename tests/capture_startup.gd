extends SceneTree
var viewport: SubViewport
var app: Control
var output := "res://docs/relatorios/imagens/abertura-0.6.9"
func _initialize() -> void:
	root.hide()
	_run.call_deferred()
func _run() -> void:
	DirAccess.make_dir_recursive_absolute(output)
	viewport=SubViewport.new()
	viewport.size=Vector2i(540,960)
	viewport.render_target_update_mode=SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	var result := {"frames":[],"background_constant":true,"no_overlap":true}
	for mode in ["light","dark"]:
		app=load("res://scenes/main.tscn").instantiate()
		app.startup_enabled=true
		var path := OS.get_environment("TEMP").path_join("arenis-startup-capture-%d" % Time.get_ticks_usec())
		app.progress=load("res://scripts/progress.gd").new(path+".progress")
		app.preferences=load("res://scripts/preferences.gd").new(path+".prefs")
		app.preferences.theme_mode=mode
		app.preferences.language_mode="pt_BR"
		viewport.add_child(app)
		var baseline: Array=[]
		for frame in 12:
			await create_timer(.09).timeout
			await RenderingServer.frame_post_draw
			var image := viewport.get_texture().get_image()
			var samples: Array=[]
			for point in [Vector2i(8,200),Vector2i(8,600),Vector2i(8,820)]: samples.append(image.get_pixelv(point).to_html())
			if baseline.is_empty(): baseline=samples
			result.background_constant=result.background_constant and samples==baseline
			var hero_alpha: float=app.startup_layer.mascot.modulate.a if is_instance_valid(app.startup_layer) else 0.0
			var ui_alpha: float=app.root.get_parent().modulate.a if is_instance_valid(app.root) else 0.0
			result.no_overlap=result.no_overlap and not(hero_alpha>0.001 and ui_alpha>0.001)
			var name := "%s-%02d.png" % [mode,frame]
			assert(image.save_png(output.path_join(name))==OK)
			result.frames.append({"name":name,"mascot_alpha":hero_alpha,"ui_alpha":ui_alpha,"background_samples":samples})
		app.queue_free()
		await process_frame
	assert(result.background_constant and result.no_overlap)
	var file := FileAccess.open("res://tmp/startup-render-validation.json",FileAccess.WRITE)
	file.store_string(JSON.stringify(result,"  "));file.close()
	print("STARTUP RENDER: 24 frames, constant background, no mascot/grid overlap")
	quit()
