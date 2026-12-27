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
func _run() -> void:
	var base := OS.get_environment("TEMP").path_join("arenis-startup-%d" % Time.get_ticks_usec())
	for dimensions in [Vector2i(540,960),Vector2i(540,800)]:
		root.size=dimensions
		for mode in ["light","dark"]:
			var path := base+"-%s-%d" % [mode,dimensions.y]
			var app=load("res://scenes/main.tscn").instantiate()
			app.startup_enabled=true
			app.progress=Progress.new(path+".progress")
			app.preferences=Preferences.new(path+".prefs")
			app.preferences.theme_mode=mode
			app.preferences.language_mode="pt_BR"
			var state := {"finished":false,"hidden_alpha":-1.0,"hidden_events":0}
			app.startup_finished.connect(func(): state.finished=true)
			root.add_child(app)
			app.startup_layer.mascot_hidden.connect(func():
				state.hidden_alpha=app.startup_layer.mascot.modulate.a
				state.hidden_events+=1)
			await process_frame
			var overlap := false
			var saw_mascot_fade := false
			var saw_ui_fade := false
			var center_error := 0.0
			var deadline := Time.get_ticks_msec()+4000
			while not state.finished and Time.get_ticks_msec()<deadline:
				if is_instance_valid(app.startup_layer):
					var alpha: float=app.startup_layer.mascot.modulate.a
					if alpha>0.001:
						overlap=overlap or app.chrome.modulate.a>0.001 or (is_instance_valid(app.root) and app.root.get_parent().modulate.a>0.001)
						center_error=maxf(center_error,app.startup_layer.mascot.get_global_rect().get_center().distance_to(app.get_global_rect().get_center()))
					if alpha>0.001 and alpha<.999: saw_mascot_fade=true
				elif is_instance_valid(app.root) and app.root.get_parent().modulate.a>0.001 and app.root.get_parent().modulate.a<.999:
					saw_ui_fade=true
				await create_timer(.015).timeout
			check(state.finished,"Startup finishes once content is ready")
			check(not overlap,"Neither grid nor controls appear while the central mascot is visible")
			check(saw_mascot_fade and saw_ui_fade,"Mascot disappearance and grid appearance both interpolate smoothly")
			check(state.hidden_events==1 and state.hidden_alpha==0.0,"Grid reveal is triggered once, at exactly zero mascot opacity")
			check(center_error<1.0,"Mascot remains centered in both viewport sizes")
			check(not app.startup_blocking and not is_instance_valid(app.startup_layer),"Startup cover is released instead of remaining as an invisible input blocker")
			check(is_equal_approx(app.root.get_parent().modulate.a,1.0) and is_equal_approx(app.chrome.modulate.a,1.0),"Grid and global controls are fully visible after opening")
			check(app.levels.size()==150 and app.progress.records.is_empty() and app.progress.attempts.is_empty(),"Startup loads the campaign without spending moves or changing progress")
			app._show_levels()
			await process_frame
			check(not is_instance_valid(app.startup_layer),"Returning to the level grid never replays the cold-start splash")
			app.queue_free()
			await process_frame
			await create_timer(.05).timeout
	print("STARTUP: %d checks, %d failures" % [checks,failures])
	quit(1 if failures else 0)
