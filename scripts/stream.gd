extends Control
const Identity = preload("res://scripts/identity.gd")

var source := Vector2.ZERO
var target := Vector2.ZERO
var color := Color.WHITE
var progress := 0.0
var dark_mode := false
var color_id := ""

func set_dark_mode(dark: bool) -> void:
	dark_mode = dark
	if not color_id.is_empty():
		color = Identity.sand_color(color_id, dark)
	queue_redraw()

const EMISSION_END := 0.72
const FLIGHT_TIME := 0.20
const GRAINS := 320

static func emitted_fraction(at: float) -> float:
	return smoothstep(0.0, EMISSION_END, at)

static func arrived_fraction(at: float) -> float:
	return emitted_fraction(at - FLIGHT_TIME)

func point_at(t: float) -> Vector2:
	return Vector2(lerpf(source.x, target.x, t), lerpf(source.y, target.y, t * t))

func _draw() -> void:
	if not visible or progress <= 0:
		return
	for i in GRAINS:
		var quantile := (i + 0.5) / GRAINS
		var inverse_smoothstep := 0.5 - sin(asin(1.0 - 2.0 * quantile) / 3.0)
		var emitted_at := inverse_smoothstep * EMISSION_END
		var t := (progress - emitted_at) / FLIGHT_TIME
		if t < 0 or t > 1:
			continue
		# Grains start at the lip and remain opaque until reaching the sand.
		var spread := sin(t * PI)
		var point := point_at(t) + Vector2(sin(i * 2.4) * 1.7, cos(i * 1.7) * .7) * spread
		draw_circle(point, 1.65, color)
