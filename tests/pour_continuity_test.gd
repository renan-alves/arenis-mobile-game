extends SceneTree
const Rules = preload("res://scripts/rules.gd")
const Stream = preload("res://scripts/stream.gd")
const Bottle = preload("res://scripts/bottle.gd")
var checks := 0
var failures := 0
func check(ok: bool, text: String) -> void:
	checks += 1
	if not ok:
		failures += 1
		push_error(text)
func _initialize() -> void: run.call_deferred()
func run() -> void:
	var level := {"capacity":4,"bottles":[{"colors":["coral","aqua","gold","coral"],"hidden":[0,3]},{"colors":[]},{"colors":[]}],"minimum_moves":1}
	var game := Rules.new(level)
	check(game.known.has("0:3") and not game.known.has("0:0"),"An exposed mystery never reveals a separate covered mystery of the same color")
	game.pour(0,1)
	check(not game.known.has("0:0"),"Moving the exposed mystery keeps the bottom mystery hidden")
	game.pour(0,2)
	check(not game.known.has("0:0"),"An intervening visible color keeps the lower mystery covered")
	game.pour(0,2)
	check(not game.known.has("0:0"),"Rejected pour does not discover mystery layers")
	game.pour(0,2) # remains incompatible
	var adjacent := {"capacity":4,"bottles":[{"colors":["coral","coral","coral","aqua"],"hidden":[0,1,2]},{"colors":[]},{"colors":[]}],"minimum_moves":1}
	game = Rules.new(adjacent)
	game.pour(0,1)
	check(game.known.has("0:2") and not game.known.has("0:1") and not game.known.has("0:0"),"Exposure reveals one portion rather than leaking matching concealed portions beneath it")
	game.undo()
	check(game.known.has("0:2") and not game.known.has("0:1"),"Undo preserves precisely the discoveries made so far")
	game.pour(0,1)
	game.pour(0,2)
	check(game.known.has("0:0") and game.known.has("0:1"),"Every portion that actually passes the open lip becomes known")
	var restored := Rules.new(adjacent)
	check(restored.restore_actions(game.actions) and restored.known==game.known,"Replay restores identical per-portion knowledge")
	for frame in 101:
		var at := frame / 100.0
		var emitted := Stream.emitted_fraction(at)
		var arrived := Stream.arrived_fraction(at)
		check(arrived<=emitted and emitted>=0 and emitted<=1 and arrived>=0,"Sand in transit accounts for every portion missing from the source and not yet in the destination")
	check(Stream.arrived_fraction(.19)==0 and Stream.emitted_fraction(.19)>0,"Destination waits for the first grains to arrive")
	check(Stream.arrived_fraction(1)==1 and Stream.emitted_fraction(1)==1,"All sand has landed before the return animation finishes")
	var stream := Stream.new()
	stream.source=Vector2(20,40);stream.target=Vector2(80,200)
	check(stream.point_at(0)==stream.source and stream.point_at(1)==stream.target,"Stream starts exactly at the lip and ends exactly at the sand surface")
	stream.free()
	var bottle := Bottle.new()
	root.add_child(bottle)
	var cavity := PackedVector2Array([Vector2(0,0),Vector2(40,0),Vector2(40,160),Vector2(0,160)])
	for angle in [-1.68,-1.0,1.0,1.68]:
		bottle.pour_angle=angle
		for fraction in [.15,.5,.85]:
			var plane := bottle._sand_plane(cavity,fraction)
			var clipped := bottle._clip_gravity(cavity,plane,true)
			check(absf(bottle._polygon_area(clipped)/6400.0-fraction)<.002,"Tilting preserves sand area and free-surface volume")
			var surface := PackedVector2Array()
			for point in clipped:
				if absf(point.rotated(angle).y-plane)<.02: surface.append(point.rotated(angle))
			check(surface.size()==2 and absf(surface[0].y-surface[1].y)<.02,"A strongly tilted tube has a horizontal free sand surface")
	bottle.free()
	print("POUR CONTINUITY: %d checks, %d failures" % [checks,failures])
	quit(1 if failures else 0)
