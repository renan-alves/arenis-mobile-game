extends SceneTree
const Progress = preload("res://scripts/progress.gd")
const Cloud = preload("res://scripts/cloud_records.gd")
const Preferences = preload("res://scripts/preferences.gd")
const State = preload("res://scripts/service_state.gd")
const Rules = preload("res://scripts/rules.gd")
var checks := 0
var failures := 0
func check(value: bool, message: String) -> void:
	checks += 1
	if not value:
		failures += 1
		push_error(message)
func _initialize() -> void: _run.call_deferred()
func _run() -> void:
	var base := OS.get_environment("TEMP").path_join("arenis-reset-%d" % Time.get_ticks_usec())
	DirAccess.make_dir_recursive_absolute(base)
	var levels: Array=JSON.parse_string(FileAccess.get_file_as_string("res://data/campaign.json")).levels
	var proofs: Array=JSON.parse_string(FileAccess.get_file_as_string("res://docs/relatorios/jornada-v3-provas.json")).results
	var legacy := ConfigFile.new()
	legacy.set_value("meta","schema_version",2)
	legacy.set_value("levels",levels[0].id,{"version":1,"rules_version":3,"stars":3,"best_moves":int(levels[0].minimum_moves)})
	legacy.set_value("archived_levels","level-051@99",{"version":99,"stars":2,"best_moves":5})
	legacy.set_value("attempts","journey",{"sequence":7,"level_id":levels[1].id,"actions":[{"kind":"pour","source":0,"target":1}]})
	for filename in Progress.LEGACY_FILENAMES:
		for suffix in ["", ".bak", ".tmp"]:
			check(legacy.save(base.path_join(filename+suffix))==OK,"Legacy primary, backup and interrupted-write fixtures saved")
	var preferences_path := base.path_join("preferences.cfg")
	var prefs := Preferences.new(preferences_path)
	prefs.set_theme("dark")
	prefs.set_language("es_419")
	prefs.set_audio("effects_volume",.12)
	prefs.mark_basic_tutorial()
	var services_path := base.path_join("services.cfg")
	var services := State.new(services_path)
	services.set_cloud_enabled(true)
	services.completed(11)
	var preferences_before := FileAccess.get_file_as_string(preferences_path)
	var services_before := FileAccess.get_file_as_string(services_path)
	var save := base.path_join(Progress.SAVE_FILENAME)
	var first := Progress.new(save)
	check(first.records.is_empty() and first.archived_records.is_empty() and first.attempts.is_empty(),"First upgrade starts with no stars, archives or active attempts")
	check(FileAccess.file_exists(save),"Reset marker is persisted even before the first level is played")
	var marker := ConfigFile.new()
	check(marker.load(save)==OK and marker.get_value("meta","progress_generation")==Progress.GENERATION,"New save records the reset generation")
	for filename in Progress.LEGACY_FILENAMES:
		for suffix in ["", ".bak", ".tmp"]:
			check(not FileAccess.file_exists(base.path_join(filename+suffix)),"Old local results and their recovery files were deleted")
	check(FileAccess.get_file_as_string(preferences_path)==preferences_before,"Reset preserves all preferences, including theme, language and audio")
	check(FileAccess.get_file_as_string(services_path)==services_before and State.new(services_path).cloud_enabled,"Reset preserves service state and the sync choice")
	var old_cloud := JSON.stringify({"schema_version":2,"results":[{"id":levels[0].id,"version":1,"rules_version":3,"stars":3,"best_moves":int(levels[0].minimum_moves)}]})
	check(not Cloud.decode(old_cloud).ok and first.merge_cloud(old_cloud,levels)==ERR_INVALID_DATA,"Pre-reset cloud results cannot be imported into the new generation")
	check(first.records.is_empty() and JSON.parse_string(first.export_cloud()).schema_version==Cloud.SCHEMA_VERSION,"Rejected old backup leaves the new generation empty")
	var app=load("res://scenes/main.tscn").instantiate()
	app.progress=first
	app.preferences=Preferences.new(preferences_path)
	root.add_child(app)
	for i in 4: await process_frame
	var grid=app.find_child("JourneyMap",true,false)
	check(grid.current_index==0 and not grid.nodes[0][0].disabled and grid.nodes[1][0].disabled,"Fresh campaign opens at level one with only that level unlocked")
	app.queue_free()
	await process_frame
	await create_timer(.2).timeout
	check(first.complete(levels[0],3,int(levels[0].minimum_moves))==OK,"First new completion is saved")
	var game := Rules.new(levels[1])
	var step: Array=proofs[1].solution[0]
	game.pour(int(step[0]),int(step[1]))
	check(first.save_attempt(levels[1],game)==OK,"New active attempt is saved after the reset")
	for launch in 4:
		var reopened := Progress.new(save)
		var restored := reopened.restore_attempt(levels[1])
		check(reopened.record(levels[0]).stars==3 and restored!=null and restored.snapshot()==game.snapshot(),"Subsequent launches retain new stars and the full active board")
	legacy.save(base.path_join("journey_progress.cfg"))
	check(Progress.new(save).record(levels[0]).stars==3 and FileAccess.file_exists(base.path_join("journey_progress.cfg")),"Once marked, opening never repeats the old-file reset or deletion")
	var peer_dir := base.path_join("peer")
	DirAccess.make_dir_recursive_absolute(peer_dir)
	var peer := Progress.new(peer_dir.path_join(Progress.SAVE_FILENAME))
	check(peer.merge_cloud(first.export_cloud(),levels)==OK,"Second device can restore new-generation cloud results")
	check(Progress.new(peer.path).record(levels[0]).stars==3,"Second-device restart retains restored results instead of resetting them")
	check(Cloud.decode(Cloud.merge(first.export_cloud(),"").payload).results.size()==1,"Empty new remote snapshot never erases local new-generation results")
	check(first.save_attempt(levels[1],game)==OK,"Current-generation backup is checkpointed")
	var corrupt := FileAccess.open(save,FileAccess.WRITE)
	corrupt.store_string("broken");corrupt.close()
	var recovered := Progress.new(save)
	check(recovered.recovered and recovered.record(levels[0]).stars==3 and recovered.restore_attempt(levels[1])!=null,"A corrupt primary recovers new progress from backup without repeating the reset")
	check(FileAccess.get_file_as_string(preferences_path)==preferences_before and FileAccess.get_file_as_string(services_path)==services_before,"Repeated launch, cloud restore and recovery leave unrelated data untouched")
	for directory in [peer_dir,base]:
		if not directory.begins_with(OS.get_environment("TEMP").path_join("arenis-reset-")): continue
		for name in DirAccess.get_files_at(directory):
			DirAccess.remove_absolute(directory.path_join(name))
		DirAccess.remove_absolute(directory)
	print("PROGRESS RESET: %d checks, %d failures" % [checks,failures])
	quit(1 if failures else 0)
