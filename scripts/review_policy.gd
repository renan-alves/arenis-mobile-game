extends RefCounted
const Store = preload("res://scripts/config_store.gd")
const COOLDOWN := 90 * 24 * 60 * 60
var path: String
var clock: Callable
var config: ConfigFile
var available := false

func _init(file_path := "user://reviews.cfg", time_source := Callable()) -> void:
	path = file_path
	clock = time_source
	var stored := Store.read(path)
	config = stored.config
	var now := _now()
	var first: Variant = config.get_value("review", "first", now)
	var sessions: Variant = config.get_value("review", "sessions", 0)
	if not first is int or first < 0 or first > now: first = now
	if not sessions is int or sessions < 0: sessions = 0
	config.set_value("review", "first", first)
	config.set_value("review", "sessions", sessions + 1)
	available = Store.write(path, config) == OK

func _now() -> int:
	return int(clock.call()) if clock.is_valid() else int(Time.get_unix_time_from_system())

func eligible(completed: int) -> bool:
	var last: Variant = config.get_value("review", "last", 0)
	if not last is int or last < 0: return false
	return available and completed >= 10 and config.get_value("review", "sessions", 0) >= 2 and _now() - config.get_value("review", "first", _now()) >= 172800 and (last == 0 or _now() - last >= COOLDOWN)

func mark_requested() -> bool:
	config.set_value("review", "last", _now())
	available = Store.write(path, config) == OK
	return available
