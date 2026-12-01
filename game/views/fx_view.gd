extends Node2D
## Juice: coins flying to the purse, card shards, ink bursts, floating text; on a date — hearts,
## speech bubbles, «печатает…» and a short dim when a barb stings (a date, not a brawl).
## Pools are plain arrays reused in place; runs on scaled time (hitstop / slow motion).

signal coin_arrived

const E := preload("res://scripts/engrave.gd")

var coins: Array = []
var shards: Array = []
var bursts: Array = []
var texts: Array = []
var specks: Array = []
var hearts: Array = []      # your line landed: little hearts float up from her
var bubbles: Array = []     # speech bubbles: her retorts, «в точку!», short notes
var stamps: Array = []      # big stamped words (МЭТЧ!)
var typing := 0.0           # 0..1: «печатает…» bubble by her face (her tell before a barb)
var typing_at := Vector2(820, 215)
var dim := 0.0              # a barb stung: the view dims for a moment (cringe), no red
const HEART := Color("#D2456E")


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


## Your line landed: n little hearts rise from p (more hearts = a better line).
func heart_burst(p: Vector2, n: int, rng: RandomNumberGenerator, big := false) -> void:
	for i in n:
		var side := -1.0 if rng.randf() < 0.5 else 1.0   # beside her, never over the face
		hearts.append({"p": p + Vector2(side * rng.randf_range(100, 190), rng.randf_range(-30, 50)),
			"v": Vector2(rng.randf_range(-90, 90) * (2.0 if big else 1.0), rng.randf_range(-170, -90) * (1.6 if big else 1.0)),
			"t": 0.0, "life": rng.randf_range(0.8, 1.2), "s": rng.randf_range(7, 12) * (1.5 if big else 1.0), "ph": rng.randf_range(0, TAU)})


## A speech bubble: text at p, tail pointing to `to` (her mouth / you); grey = shrugged off.
func bubble(s: String, p: Vector2, to: Vector2, col := E.INK, life := 1.1, size := 22) -> void:
	bubbles = bubbles.filter(func(b): return b["p"].distance_to(p) > 60.0)   # one bubble per spot: the new line replaces
	bubbles.append({"s": s, "p": p, "to": to, "col": col, "t": 0.0, "life": life, "size": size})


func sting(strength: float) -> void:
	dim = maxf(dim, clampf(strength, 0.0, 1.0))


func stamp(s: String, p: Vector2, col: Color, size := 96) -> void:
	stamps.append({"s": s, "p": p, "t": 0.0, "life": 1.1, "col": col, "size": size})


func busy() -> bool:
	return not (coins.is_empty() and shards.is_empty() and bursts.is_empty() and texts.is_empty() and specks.is_empty()
		and hearts.is_empty() and bubbles.is_empty() and stamps.is_empty() and typing <= 0.0 and dim <= 0.0)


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
	for h in hearts:
		h["t"] += delta
		h["v"] *= 0.97
		h["p"] += h["v"] * delta + Vector2(sin(h["t"] * 6.0 + h["ph"]) * 30.0 * delta, 0)
	for b in bubbles:
		b["t"] += delta
	for s in stamps:
		s["t"] += delta
	dim = maxf(0.0, dim - delta * 2.5)
	hearts = hearts.filter(func(h): return h["t"] < h["life"])
	bubbles = bubbles.filter(func(b): return b["t"] < b["life"])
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
	for h in hearts:
		var a := 1.0 - pow(h["t"] / h["life"], 2.0)
		var grow := clampf(float(h["t"]) / 0.12, 0.0, 1.0)
		_heart(h["p"], float(h["s"]) * (0.4 + 0.6 * grow), Color(HEART, a))
	if typing > 0.0:   # «печатает…»: three dots bouncing in a small bubble
		var r := Rect2(typing_at - Vector2(44, 22), Vector2(88, 40))
		_bubble_box(r, typing_at + Vector2(-60, 40), Color(1, 1, 1, typing))
		for i in 3:
			var hop := maxf(0.0, sin(Time.get_ticks_msec() / 130.0 - i * 0.9)) * 6.0
			draw_circle(typing_at + Vector2(-20 + i * 20, 0 - hop), 5.0, Color(E.INK, typing))
	for b in bubbles:
		var k: float = b["t"] / b["life"]
		var a := clampf(float(b["t"]) / 0.08, 0.0, 1.0) * (1.0 if k < 0.75 else 1.0 - (k - 0.75) / 0.25)
		var e := clampf(float(b["t"]) / 0.15, 0.0, 1.0)
		var sc := 0.85 + 0.15 * (1.0 - (1.0 - e) * (1.0 - e))
		var fs: int = b["size"]
		var w := Fonts.bold().get_string_size(b["s"], HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x + 36.0
		var p: Vector2 = b["p"] + Vector2(0, -10.0 * k)
		p.x = clampf(p.x, 380.0 + w / 2.0, 980.0 - w / 2.0)   # stay inside the view, off the side sheets
		draw_set_transform(p, 0.0, Vector2(sc, sc))
		_bubble_box(Rect2(-w / 2, -fs * 0.9, w, fs * 1.6), (b["to"] - p) / sc, Color(1, 1, 1, a))
		draw_string(Fonts.bold(), Vector2(-w / 2, fs * 0.38), b["s"], HORIZONTAL_ALIGNMENT_CENTER, w, fs, Color(b["col"], a))
		draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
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
	if dim > 0.0:   # cringe: the view dims for a moment
		draw_rect(get_viewport_rect(), Color(0.12, 0.08, 0.06, 0.22 * dim))


func _heart(c: Vector2, r: float, col: Color) -> void:
	draw_circle(c + Vector2(-r * 0.5, -r * 0.2), r * 0.55, col)
	draw_circle(c + Vector2(r * 0.5, -r * 0.2), r * 0.55, col)
	draw_colored_polygon(PackedVector2Array([c + Vector2(-r * 1.02, 0), c + Vector2(r * 1.02, 0), c + Vector2(0, r * 1.1)]), col)


## Parchment speech bubble with an ink outline and a tail from its edge towards `tail` (local coords).
func _bubble_box(r: Rect2, tail: Vector2, m: Color) -> void:
	var c := r.get_center()
	var d := (tail - c).normalized()
	var t := minf(r.size.x / 2.0 / maxf(0.001, absf(d.x)), r.size.y / 2.0 / maxf(0.001, absf(d.y)))
	var base := c + d * (t - 2.0)
	var side := d.orthogonal() * 8.0
	var tip := c + d * (t + 24.0)
	draw_rect(r, Color(E.PAPER_LIGHT, 0.97 * m.a))
	draw_rect(r, Color(E.INK, m.a), false, 2.0)
	draw_colored_polygon(PackedVector2Array([base + side, base - side, tip]), Color(E.PAPER_LIGHT, m.a))
	draw_polyline(PackedVector2Array([base + side, tip, base - side]), Color(E.INK, m.a), 2.0)
