extends Node2D
## Juice: coins flying to the purse, card shards, ink bursts, floating numbers.
## Pools are plain arrays reused in place; runs on scaled time (hitstop / slow motion).

signal coin_arrived

const E := preload("res://scripts/engrave.gd")

var coins: Array = []
var shards: Array = []
var bursts: Array = []
var texts: Array = []
var specks: Array = []
var slashes: Array = []     # ink strokes of a line landing (draw-in, then fade)
var flies: Array = []       # ink butterflies of a crit («бабочки»)
var stamps: Array = []      # big stamped words (МЭТЧ!)
var edge := 0.0             # red flash at the screen edges: she landed a barb
var edge_col := Color(0.62, 0.11, 0.08)
var paper := 0.0            # paper-white flash (crit, the final line)


func spray_coins(from: Vector2, to: Vector2, n: int, rng: RandomNumberGenerator) -> void:
	for i in n:
		coins.append({"a": from + Vector2(rng.randf_range(-40, 40), rng.randf_range(-60, 60)), "b": to,
			"c": from + Vector2(rng.randf_range(-200, 120), rng.randf_range(-260, -40)), "t": -i * 0.04, "life": 0.5})


func shatter(center: Vector2, size: Vector2, rot: float, rng: RandomNumberGenerator) -> void:
	var cols := 3
	var rws := 4
	var cell := size / Vector2(cols, rws)
	for i in cols:
		for j in rws:
			var lc := -size / 2.0 + cell * Vector2(i + 0.5, j + 0.5)
			var poly := PackedVector2Array()
			for corner in [Vector2(-0.5, -0.5), Vector2(0.5, -0.5), Vector2(0.5, 0.5), Vector2(-0.5, 0.5)]:
				poly.append(cell * corner + Vector2(rng.randf_range(-9, 9), rng.randf_range(-9, 9)))
			var p := center + lc.rotated(rot)
			var out := (p - center).normalized()
			shards.append({"poly": poly, "p": p, "v": out * rng.randf_range(250, 650) + Vector2(0, -rng.randf_range(100, 400)),
				"r": rot, "w": rng.randf_range(-7, 7), "t": 0.0, "life": rng.randf_range(0.5, 0.8)})
	for i in 40:
		var a := rng.randf_range(0, TAU)
		specks.append({"p": center, "v": Vector2.from_angle(a) * rng.randf_range(100, 700), "t": 0.0, "life": rng.randf_range(0.3, 0.7), "s": rng.randf_range(1.5, 4.0)})


func ink_burst(p: Vector2, radius := 60.0, col := E.INK) -> void:
	bursts.append({"p": p, "t": 0.0, "life": 0.35, "r": radius, "col": col})


func float_text(s: String, p: Vector2, col := E.INK, size := 30) -> void:
	texts.append({"s": s, "p": p, "t": 0.0, "life": 0.9, "col": col, "size": size, "pop": 0.0, "vx": 0.0})


## A damage number that pops (overshoots in size) and arcs sideways; big = crit / heavy.
func pop_number(s: String, p: Vector2, col: Color, size: int, big := false, vx := 0.0) -> void:
	texts.append({"s": s, "p": p, "t": 0.0, "life": 1.1 if big else 0.8, "col": col, "size": size, "pop": 1.0 if big else 0.55, "vx": vx})


## An ink slash across the target: from a to b, drawn in fast, then fading.
func slash(a: Vector2, b: Vector2, width: float, col := E.INK, life := 0.32) -> void:
	slashes.append({"a": a, "b": b, "w": width, "col": col, "t": 0.0, "life": life})


func butterflies(p: Vector2, n: int, rng: RandomNumberGenerator, col: Color) -> void:
	for i in n:
		flies.append({"p": p + Vector2(rng.randf_range(-40, 40), rng.randf_range(-30, 30)),
			"v": Vector2(rng.randf_range(-260, 260), rng.randf_range(-380, -160)), "t": 0.0, "life": rng.randf_range(0.7, 1.1),
			"ph": rng.randf_range(0, TAU), "s": rng.randf_range(9, 15), "col": col})


## A few ink drops thrown from the point a line landed.
func splatter(p: Vector2, n: int, rng: RandomNumberGenerator) -> void:
	for i in n:
		specks.append({"p": p, "v": Vector2.from_angle(rng.randf_range(0, TAU)) * rng.randf_range(160, 520), "t": 0.0,
			"life": rng.randf_range(0.25, 0.5), "s": rng.randf_range(2.5, 6.0)})


func stamp(s: String, p: Vector2, col: Color, size := 96) -> void:
	stamps.append({"s": s, "p": p, "t": 0.0, "life": 1.1, "col": col, "size": size})


func hit_edge(strength: float) -> void:
	edge = maxf(edge, clampf(strength, 0.0, 1.0))


func flash(strength := 1.0) -> void:
	paper = maxf(paper, strength)


func busy() -> bool:
	return not (coins.is_empty() and shards.is_empty() and bursts.is_empty() and texts.is_empty() and specks.is_empty()
		and slashes.is_empty() and flies.is_empty() and stamps.is_empty() and edge <= 0.0 and paper <= 0.0)


func _process(delta: float) -> void:
	if not busy():
		return
	for c in coins:
		c["t"] += delta
	var arrived := coins.filter(func(c): return c["t"] >= c["life"])
	for c in arrived:
		coins.erase(c)
		coin_arrived.emit()
	for s in shards:
		s["t"] += delta
		s["v"] += Vector2(0, 1400) * delta
		s["p"] += s["v"] * delta
		s["r"] += s["w"] * delta
	for s in specks:
		s["t"] += delta
		s["v"] *= 0.9
		s["p"] += s["v"] * delta
	for b in bursts:
		b["t"] += delta
	for t in texts:
		t["t"] += delta
	for s in slashes:
		s["t"] += delta
	for f in flies:
		f["t"] += delta
		f["v"] *= 0.96
		f["v"].y += 60.0 * delta
		f["p"] += f["v"] * delta
	for s in stamps:
		s["t"] += delta
	edge = maxf(0.0, edge - delta * 3.0)
	paper = maxf(0.0, paper - delta * 6.0)
	slashes = slashes.filter(func(s): return s["t"] < s["life"])
	flies = flies.filter(func(f): return f["t"] < f["life"])
	stamps = stamps.filter(func(s): return s["t"] < s["life"])
	shards = shards.filter(func(s): return s["t"] < s["life"])
	specks = specks.filter(func(s): return s["t"] < s["life"])
	bursts = bursts.filter(func(b): return b["t"] < b["life"])
	texts = texts.filter(func(t): return t["t"] < t["life"])
	queue_redraw()


func _draw() -> void:
	for b in bursts:
		var k: float = b["t"] / b["life"]
		var col: Color = b["col"]
		draw_arc(b["p"], b["r"] * (0.3 + k), 0, TAU, 40, Color(col, 1.0 - k), 10.0 * (1.0 - k) + 1.0, true)
		for i in 10:
			var d := Vector2.from_angle(TAU * i / 10.0 + 0.3)
			draw_line(b["p"] + d * b["r"] * (0.4 + k), b["p"] + d * b["r"] * (0.7 + 1.2 * k), Color(col, 1.0 - k), 3.0 * (1.0 - k) + 0.5)
	for s in shards:
		var a := 1.0 - pow(s["t"] / s["life"], 2.0)
		draw_set_transform(s["p"], s["r"], Vector2.ONE)
		draw_colored_polygon(s["poly"], Color(E.PAPER_LIGHT, a))
		var closed: PackedVector2Array = s["poly"].duplicate()
		closed.append(closed[0])
		draw_polyline(closed, Color(E.INK, a), 2.0, true)
		draw_line(closed[0], closed[2], Color(E.INK, a * 0.6), 1.0)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for s in specks:
		draw_circle(s["p"], s["s"], Color(E.INK, 1.0 - s["t"] / s["life"]))
	for c in coins:
		if c["t"] < 0.0:
			continue
		var k: float = c["t"] / c["life"]
		k = k * k
		var p: Vector2 = c["a"].lerp(c["c"], k).lerp(c["c"].lerp(c["b"], k), k)
		draw_circle(p, 10.0, E.PAPER_LIGHT)
		draw_arc(p, 10.0, 0, TAU, 20, E.INK, 2.0, true)
		draw_arc(p, 5.5, 0, TAU, 14, E.INK, 1.0, true)
	for s in slashes:
		_draw_slash(s)
	for f in flies:
		var a := 1.0 - pow(f["t"] / f["life"], 2.0)
		var flap: float = absf(sin(f["t"] * 26.0 + f["ph"]))
		var c: Vector2 = f["p"]
		var w: float = f["s"]
		for side in [-1.0, 1.0]:
			var wing := PackedVector2Array([c, c + Vector2(side * w * (0.3 + flap), -w * 0.9), c + Vector2(side * w * (0.4 + 0.8 * flap), w * 0.2)])
			draw_colored_polygon(wing, Color(f["col"], a))
		draw_line(c + Vector2(0, -w * 0.4), c + Vector2(0, w * 0.4), Color(E.INK, a), 2.0)
	for t in texts:
		var k: float = t["t"] / t["life"]
		var pop: float = t["pop"]
		var p: Vector2 = t["p"] + Vector2(float(t["vx"]) * k, -70.0 * k + (60.0 * k * k if pop > 0.0 else 0.0) - (40.0 * sin(k * PI) if pop > 0.0 else 0.0))
		var a := 1.0 - k * k * k
		var sc := 1.0
		if pop > 0.0:   # overshoot in the first 0.14 s, then settle
			var e := clampf(float(t["t"]) / 0.14, 0.0, 1.0)
			sc = 1.0 + pop * (1.0 - e) * (1.0 - e) + 0.12 * sin(e * PI)
		draw_set_transform(p, 0.0, Vector2(sc, sc))
		draw_string_outline(Fonts.bold(), Vector2(-150, 0), t["s"], HORIZONTAL_ALIGNMENT_CENTER, 300, t["size"], maxi(6, t["size"] / 5), Color(E.PAPER_LIGHT, a))
		draw_string(Fonts.bold(), Vector2(-150, 0), t["s"], HORIZONTAL_ALIGNMENT_CENTER, 300, t["size"], Color(t["col"], a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	for s in stamps:
		var k: float = s["t"] / s["life"]
		var e := clampf(float(s["t"]) / 0.12, 0.0, 1.0)
		var sc := lerpf(2.2, 1.0, 1.0 - (1.0 - e) * (1.0 - e))
		var a := 1.0 if k < 0.7 else 1.0 - (k - 0.7) / 0.3
		draw_set_transform(s["p"], -0.12, Vector2(sc, sc))
		var w := 640.0
		var fs: int = s["size"]
		var box := Rect2(-Fonts.title().get_string_size(s["s"], HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x / 2 - 24, -fs * 0.95, 0, fs * 1.25)
		box.size.x = -box.position.x * 2
		draw_rect(box, Color(E.PAPER_LIGHT, 0.85 * a))
		draw_rect(box, Color(s["col"], a), false, 6.0)
		draw_rect(box.grow(-9), Color(s["col"], a), false, 2.0)
		draw_string(Fonts.title(), Vector2(-w / 2, 0), s["s"], HORIZONTAL_ALIGNMENT_CENTER, w, fs, Color(s["col"], a))
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if edge > 0.0:   # she landed a barb: the edges of your sight burn red
		var vr := get_viewport_rect().size
		for i in 7:
			var g := float(i) * 14.0
			var al := edge * 0.38 * (1.0 - i / 7.0)
			var c := Color(edge_col, al)
			draw_rect(Rect2(0, 0, vr.x, 14), c)
			draw_rect(Rect2(0, g, vr.x, 14), c)
			draw_rect(Rect2(0, vr.y - 14 - g, vr.x, 14), c)
			draw_rect(Rect2(g, 0, 14, vr.y), c)
			draw_rect(Rect2(vr.x - 14 - g, 0, 14, vr.y), c)
	if paper > 0.0:
		draw_rect(get_viewport_rect(), Color(E.PAPER_LIGHT, 0.55 * paper))


func _draw_slash(s: Dictionary) -> void:
	var k: float = s["t"] / s["life"]
	var drawn := clampf(k / 0.22, 0.0, 1.0)   # the stroke is drawn in fast, then it fades
	var a := 1.0 if k < 0.35 else 1.0 - (k - 0.35) / 0.65
	var p0: Vector2 = s["a"]
	var p1: Vector2 = p0.lerp(s["b"], drawn)
	var dir := (p1 - p0)
	if dir.length() < 2.0:
		return
	var n := dir.normalized().orthogonal()
	var w: float = s["w"] * (1.0 - 0.35 * k)
	var mid := p0.lerp(p1, 0.55)
	var poly := PackedVector2Array([p0, mid + n * w * 0.5, p1, mid - n * w * 0.5])   # tapered brush stroke
	draw_colored_polygon(poly, Color(s["col"], a))
	draw_line(p0 + n * w * 0.12, p1, Color(E.PAPER_LIGHT, a * 0.7), maxf(1.0, w * 0.08))
