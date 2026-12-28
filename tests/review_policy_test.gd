extends SceneTree
const Policy = preload("res://scripts/review_policy.gd")
var checks := 0
func check(value: bool, message: String) -> void:
	checks += 1
	assert(value, message)
func _initialize() -> void:
	var path := OS.get_temp_dir().path_join("arenis-review-%d.cfg" % Time.get_ticks_usec())
	var now := [1000000]
	var clock := func(): return now[0]
	var first := Policy.new(path, clock)
	check(not first.eligible(150), "No request in the first session")
	now[0] += 172801
	var second := Policy.new(path, clock)
	check(not second.eligible(9) and second.eligible(10), "Enough distinct completed levels and time")
	check(second.mark_requested() and not second.eligible(150), "A request starts the cooldown")
	var loaded := Policy.new(path, clock)
	check(not loaded.eligible(150), "Cooldown survives app restart")
	now[0] += Policy.COOLDOWN
	check(loaded.eligible(10), "Review can return after 90 days")
	var fresh := Policy.new(path+".fresh",clock)
	check(not fresh.eligible(150), "A fresh profile has its own grace period")
	DirAccess.remove_absolute(path)
	DirAccess.remove_absolute(path+".fresh")
	print("REVIEW POLICY: %d checks, 0 failures" % checks)
	quit()
