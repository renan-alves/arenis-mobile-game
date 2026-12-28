extends SceneTree
var view: SubViewport
var app: Control
var level_index := 7
var step := 0
var proofs: Dictionary
func _initialize() -> void:
 root.hide()
 run.call_deferred()
func start_level(index: int, dark: bool) -> void:
 level_index=index
 step=0
 if index>0:
  var prior=app.levels[index-1]
  app.progress.records[prior.id]={"version":prior.version,"stars":3,"best_moves":prior.minimum_moves}
 app._start(index,true)
 app._close_modal(false)
 if app.dark_mode != dark: app._toggle_theme()
 app.banner.hide()
func pour() -> void:
 assert(not app.busy)
 var move=proofs.results[level_index].solution[step]
 assert(app.game.transfer_count(int(move[0]),int(move[1]))>0)
 app._on_bottle(int(move[0]))
 app._on_bottle(int(move[1]))
 step+=1
func run() -> void:
 var locale:=OS.get_environment("ARENIS_CAPTURE_LOCALE")
 var dir:=OS.get_environment("ARENIS_VIDEO_FRAMES")
 DirAccess.make_dir_recursive_absolute(dir)
 proofs=JSON.parse_string(FileAccess.get_file_as_string("res://docs/relatorios/jornada-v3-provas.json"))
 view=SubViewport.new()
 view.size=Vector2i(720,1280)
 view.size_2d_override=Vector2i(540,960)
 view.size_2d_override_stretch=true
 view.render_target_update_mode=SubViewport.UPDATE_ALWAYS
 root.add_child(view)
 app=load("res://scenes/main.tscn").instantiate()
 var p:=OS.get_temp_dir().path_join("arenis-trailer-"+locale+str(Time.get_ticks_usec()))
 app.progress=load("res://scripts/progress.gd").new(p+".progress")
 app.preferences=load("res://scripts/preferences.gd").new(p+".prefs")
 app.preferences.theme_mode="light"
 app.preferences.language_mode=locale
 app.preferences.basic_tutorial_seen=true
 view.add_child(app)
 app.Localization.apply(locale)
 start_level(7,false)
 for warmup in 25: await process_frame
 for frame in 750:
  if frame in [30,105,180,280,355,470,545]: pour()
  if frame==250: start_level(25,true)
  if frame==440: start_level(60,true)
  if frame==625:
   assert(not app.busy)
   for completed in 7:
    var lv=app.levels[completed]
    app.progress.records[lv.id]={"version":lv.version,"stars":3,"best_moves":lv.minimum_moves}
   app.progress.attempts.clear()
   app._show_levels()
   if app.dark_mode: app._toggle_theme()
   app.banner.hide()
  await process_frame
  await RenderingServer.frame_post_draw
  var image:=view.get_texture().get_image()
  image.convert(Image.FORMAT_RGB8)
  assert(image.save_png(dir.path_join("%04d.png" % frame))==OK)
 print("TRAILER OK: "+locale+" 750 frames")
 quit()
