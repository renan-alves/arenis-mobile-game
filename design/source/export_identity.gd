extends SceneTree
## Exports PNGs from the approved SVG masters. No raster retouching.
func _initialize() -> void:
	for name in ["foreground", "background", "monochrome"]:
		if not _render("res://assets/branding/android/" + name + ".svg", "res://assets/branding/android/" + name + ".png", 4):
			quit(1)
			return
	for size in [48, 72, 96, 144, 192, 512]:
		if not _render("res://assets/branding/app-icon.svg", "res://assets/branding/android/icon-%d.png" % size, float(size) / 512):
			quit(1)
			return
	quit()

func _render(source: String, destination: String, scale_factor: float) -> bool:
	var image := Image.new()
	if image.load_svg_from_string(FileAccess.get_file_as_string(source), scale_factor) != OK:
		return false
	return image.save_png(destination) == OK
