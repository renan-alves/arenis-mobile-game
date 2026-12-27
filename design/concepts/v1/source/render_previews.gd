extends SceneTree
## Rasterizes the editable SVG originals without browser/font dependencies.
func _initialize() -> void:
	var base := "res://design/concepts/v1/"
	for name in ["concept-board", "mascot-options"]:
		var image := Image.new()
		var error := image.load_svg_from_string(FileAccess.get_file_as_string(base + name + ".svg"))
		if error != OK:
			push_error("Cannot render " + name)
			quit(1)
			return
		if image.save_png(base + "previews/" + name + ".png") != OK:
			push_error("Cannot save " + name)
			quit(1)
			return
		print("Rendered ", name, ": ", image.get_width(), " × ", image.get_height())
	var frames := base + "previews/frames/"
	DirAccess.make_dir_recursive_absolute(frames)
	var source := FileAccess.get_file_as_string(base + "mascots/a.svg")
	source = source.replace("</title>", '</title><rect width="128" height="128" fill="#F8F7F2"/>')
	for i in 64:
		var t := float(i) / 64.0
		var gaze := Vector2.ZERO
		if t >= 0.1 and t < 0.25:
			var ease := smoothstep(0.1, 0.25, t)
			gaze = Vector2(-4.5, 4) * ease
		elif t >= 0.25 and t < 0.4:
			gaze = Vector2(-4.5, 4)
		elif t >= 0.4 and t < 0.7:
			var progress := (t - 0.4) / 0.3
			gaze = Vector2(lerpf(-4.5, 4.5, progress), 4 - sin(progress * PI) * 4)
		elif t >= 0.7 and t < 0.8:
			gaze = Vector2(4.5, 4)
		elif t >= 0.8 and t < 0.9:
			gaze = Vector2(4.5, 4) * (1.0 - smoothstep(0.8, 0.9, t))
		var openness := 1.0
		if t > 0.85 and t < 0.94:
			openness = maxf(0.08, absf(t - 0.895) / 0.045)
		var transform := ' transform="translate(%f %f) translate(0 66.5) scale(1 %f) translate(0 -66.5)"' % [gaze.x, gaze.y, openness]
		var frame := Image.new()
		if frame.load_svg_from_string(source.replace('<g id="eyes"', '<g id="eyes"' + transform), 2.0) != OK:
			quit(1)
			return
		if frame.save_png(frames + "%02d.png" % i) != OK:
			quit(1)
			return
	quit()
