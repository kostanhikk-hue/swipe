extends SceneTree
## Balance lab: many runs on the real run rules (RunRules, Loadout, Combat) with per-fight detail.
## godot --headless --path . -s res://tools/balance_lab.gd -- --runs=500 --policy=smart|greedy|<vector>
##   [--set=k:v,...] [--seed=0] [--until=60] [--detail=30]
## Prints, for regular (non-boss) dates up to --detail: fight seconds (min/p5/median), dates < 7 s,
## the biggest single hit of each side as a share of the target's max HP, HP lost per date;
## plus death depths, boss pass rates, damage sources and the vector's key stats at depth 30.

## Build vectors: the player favours these stats (score = power × (1 + Σ w·stat / 100)).
const VECTORS := {
	"crit": {"крит": 1.2, "сила крита": 0.35, "tag": "нуар"},
	"vamp": {"вампиризм": 3.0, "жизнь": 0.05, "tag": "готика"},
	"pierce": {"пробивание": 0.8, "урон": 0.8, "tag": "гранж"},
	"vital": {"жизнь": 0.15, "регенерация": 8.0, "передышка": 4.0, "оберег": 0.3, "tag": "невинность"},
	"poison": {"яд": 1.0, "казнь": 0.4, "tag": "роковой"},
	"reflect": {"отражение": 2.0, "шипы": 3.0, "ответный удар": 0.4, "броня": 0.3, "tag": "милитари"},
	"greed": {"алчность": 0.8, "удача": 0.6, "проворство": 0.5, "tag": "гламур"},
	"tempo": {"проворство": 1.2, "натиск": 0.15},
	"rage": {"ярость": 0.8, "казнь": 0.8},
}

var vec := {}
var lo: Loadout
var fast_shown := 0
var dump_at := -1
var boss_log := {}
var commit := 1.0   # how hard a vector player sticks to the vector (--commit=2)


func score_of(stats: Dictionary, fl: Array) -> float:
	var p := lo.power_of_stats(stats, fl)
	if vec.is_empty():
		return p
	var a := 0.0
	for k in vec:
		if k != "tag":
			a += float(vec[k]) * maxf(0.0, float(stats.get(k, 0.0)))
	return p * (1.0 + commit * a / 100.0)


## A vector player also likes items of its style (resonance and themed affixes follow).
func tag_k(counts: Dictionary) -> float:
	return 1.0 + commit * 0.08 * float(counts.get(vec.get("tag", ""), 0))


func score_now() -> float:
	return score_of(lo.total_stats(), lo.flags()) * tag_k(lo.tag_counts())


func score_with(it: Dictionary) -> float:
	var s := lo.target_slot(it)
	return score_of(lo.total_stats(s, it), lo.flags(s, it)) * tag_k(lo.tag_counts(s, it))


func score_melt(sl: String) -> float:
	return score_of(lo.total_stats(sl, lo.equipped[sl], lo.mult(sl) + float(lo.econ["melt_bonus"])), lo.flags()) * tag_k(lo.tag_counts())


func _initialize() -> void:
	var runs := 300
	var policy := "smart"
	var seed0 := 0
	var until := 60
	var detail := 30
	var ct: CombatTuning = (load("res://data/tuning/m03_combat.tres") as CombatTuning).duplicate()
	for a in OS.get_cmdline_user_args():
		var v := a.get_slice("=", 1)
		if a.begins_with("--runs="):
			runs = int(v)
		elif a.begins_with("--policy="):
			policy = v
		elif a.begins_with("--seed="):
			seed0 = int(v)
		elif a.begins_with("--until="):
			until = int(v)
		elif a.begins_with("--detail="):
			detail = int(v)
		elif a.begins_with("--set="):
			for kv in v.split(","):
				ct.set(kv.get_slice(":", 0), float(kv.get_slice(":", 1)))
	vec = VECTORS.get(policy, {})
	var god := "--god" in OS.get_cmdline_user_args()
	var first := "--first" in OS.get_cmdline_user_args()   # onboarding night: first_night enemies + guided drops
	var guided: Array = (JSON.parse_string(FileAccess.get_file_as_string("res://data/onboarding/tips.json")) as Dictionary)["guided_drops"]
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--commit="):
			commit = float(a.get_slice("=", 1))
		if a.begins_with("--dump="):
			dump_at = int(a.get_slice("=", 1))   # never die: measures the natural power curve
	var greedy := policy == "greedy"
	var econ: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/m01/economy.json"))
	var deaths := []
	var by_depth := {}      # depth -> {t:[], hh:[], eh:[], lost:[]}
	var boss_pass := {15: 0, 30: 0, 45: 0}
	var boss_seen := {15: 0, 30: 0, 45: 0}
	var src := {}
	var key_at30 := {}
	var reached30 := 0
	var run_secs := []
	for r in runs:
		var rng := RandomNumberGenerator.new()
		rng.seed = 7919 * (seed0 + r) + 13
		var rules := RunRules.new(ct, [], false)
		_jset(rules)
		rules.first_night = first
		lo = Loadout.new(econ, {}, ct)
		var hp := -1.0
		var depth := 1
		var secs := 0.0
		while depth <= until:
			var hero := Combat.hero_from(lo.total_stats(), 0.0, ct, lo.flags())
			var maxhp: float = hero["max_hp"]
			hp = maxhp if hp < 0.0 else minf(hp, maxhp)
			hero["hp"] = hp
			var info := rules.enemy_for(depth, rng)
			var boss: bool = info["boss"]
			if boss and depth in boss_seen:
				boss_seen[depth] += 1
			var c := rules.make_combat(hero, info["fighter"], boss, (seed0 + r) * 1000 + depth)
			var emax: float = c.f["enemy"]["max_hp"]
			var evs := []
			var min_hp := hp
			while not c.over:   # chunks of 5 steps: same simulation, but we see the deepest dip
				evs += c.advance(0.25)
				min_hp = minf(min_hp, float(c.f["hero"]["hp"]))
			secs += c.time + 4.0
			var hh := 0.0
			var eh := 0.0
			for ev in evs:
				var k: String = ev["kind"]
				if k == "steal":
					lo.coins = maxi(0, lo.coins - int(ev["amount"]))
				elif k == "coin":
					lo.coins += int(ev["amount"])
				if k in ["hit", "crit"]:
					if ev["src"] == "hero":
						hh = maxf(hh, float(ev["amount"]) / emax)
					else:
						eh = maxf(eh, float(ev["amount"]) / maxhp)
				if ev["src"] == "hero" and depth > 15 and depth <= 30 and k in ["hit", "crit", "poison", "thorns", "riposte", "reflect"]:
					var kk := k
					if k == "poison":
						kk = "poison"   # poison ticks are reported on the poisoned side
					src[kk] = float(src.get(kk, 0.0)) + float(ev["amount"])
				elif k == "poison" and ev["src"] == "enemy" and depth > 15 and depth <= 30:
					src["poison"] = float(src.get("poison", 0.0)) + float(ev["amount"])
			if not boss and depth <= detail and c.winner == "hero" and c.time < 7.0 and fast_shown < 25 and "--fast" in OS.get_cmdline_user_args():
				fast_shown += 1
				var hs := lo.total_stats()
				print("FAST d%d %s%s t=%.1f dmg=%.0f spd=%.2f crit=%.0f cd=%.0f pen=%.0f poison=%.0f th=%.0f rip=%.0f onset=%.0f exe=%.0f atk=%.0f her=%.0f/%.0f arm" % [depth, info["def"]["id"],
					"*" if info["elite"] else "", c.time, hero["dmg"], hero["speed"], hero["crit"], hero["critdmg"], hero["pen"], hero["poison"], hero["thorns"], hero["riposte"], hero["onset"], hero["execute"], Formulas.build_parts(hero, ct).x, emax, info["fighter"]["armor"]])
			if depth == dump_at:
				var rs := 0
				var rar := []
				for sl in Loadout.SLOTS:
					rs += int(lo.rank[sl])
					rar.append(int(lo.equipped[sl].get("rarity", -1)))
				var w: Dictionary = lo.equipped["weapon"]
				print("DUMP atk=%.0f def=%.0f dmg=%.0f spd=%.2f crit=%.0f cd=%.0f pen=%.0f poi=%.0f th=%.0f rip=%.0f blk=%.0f arm=%.0f hp=%.0f ranks=%d wrank=%d wpn=%s rar=%s relics=%s" % [Formulas.build_parts(hero, ct).x, Formulas.build_parts(hero, ct).y, hero["dmg"], hero["speed"], hero["crit"], hero["critdmg"], hero["pen"], hero["poison"], hero["thorns"], hero["riposte"], hero["block"], hero["armor"], hero["max_hp"], rs, lo.rank["weapon"], w.get("type", "-"), str(rar), str(lo.flags())])
			if not boss and depth <= detail:
				var row: Dictionary = by_depth.get(depth, {"t": [], "hh": [], "eh": [], "lost": [], "win": 0, "atk": [], "def": []})
				var pp := Formulas.build_parts(hero, ct)
				row["atk"].append(pp.x)
				row["def"].append(pp.y)
				row["t"].append(c.time)
				row["hh"].append(hh)
				row["eh"].append(eh)
				row["lost"].append((hp - min_hp) / maxhp)   # deepest dip of this date
				if c.winner == "hero":
					row["win"] += 1
				by_depth[depth] = row
			if boss and c.winner != "hero":
				var bl2: Dictionary = boss_log.get(depth, {"t": [], "lost": [], "name": info["def"]["name"]})
				bl2["fail_t"] = (bl2.get("fail_t", []) as Array) + [c.time]
				bl2["enter"] = (bl2.get("enter", []) as Array) + [hp / maxhp]
				boss_log[depth] = bl2
			if c.winner != "hero" and not god:
				break
			if boss and depth in boss_pass:
				boss_pass[depth] += 1
			if boss:
				var bl: Dictionary = boss_log.get(depth, {"t": [], "lost": [], "name": info["def"]["name"]})
				bl["t"].append(c.time)
				bl["lost"].append((hp - float(c.f["hero"]["hp"])) / maxhp)
				boss_log[depth] = bl
			if depth == 30:
				reached30 += 1
				var st := lo.total_stats()
				for kk in ["урон", "скорость", "проворство", "крит", "сила крита", "пробивание", "яд", "броня", "блок", "шипы", "отражение", "ответный удар", "вампиризм", "регенерация", "жизнь", "алчность", "ярость", "казнь"]:
					key_at30[kk] = float(key_at30.get(kk, 0.0)) + float(st.get(kk, 0.0))
				key_at30["hp"] = float(key_at30.get("hp", 0.0)) + maxhp
				var anchored := 0.0
				for sl in Loadout.SLOTS:
					var eq: Dictionary = lo.equipped[sl]
					if bool(eq.get("unique", false)) and (vec.get("tag", "") in (eq.get("tags", []) as Array)):
						anchored = 1.0
				key_at30["anchor"] = float(key_at30.get("anchor", 0.0)) + anchored
				key_at30["dmg"] = float(key_at30.get("dmg", 0.0)) + float(hero["dmg"])
				key_at30["spd"] = float(key_at30.get("spd", 0.0)) + float(hero["speed"])
			if c.winner != "hero":
				c.f["hero"]["hp"] = maxhp * 0.5
			hp = minf(maxhp, float(c.f["hero"]["hp"]) + maxhp * rules.heal_share(boss, float(hero["rest"])))
			lo.coins += rules.coins_for_win(depth, rng, float(hero["greed"]), boss, bool(info["elite"]))
			var every := int(rules.enemies["boss_every"])
			var pre_boss := (depth + 1) % every == 0
			var heal_at := 0.5 if greedy else (0.9 if pre_boss else 0.6)
			for _i in 3:
				var hc := rules.heal_cost(depth + 1)
				if hp < maxhp * heal_at and lo.coins >= hc:
					lo.coins -= hc
					hp = minf(maxhp, hp + maxhp * float(rules.spend["heal"]["pct"]))
			var it := rules.drop(depth, rng, lo, boss, bool(info["elite"]))
			if first and depth - 1 < guided.size():
				var g: Dictionary = guided[depth - 1]
				it = ItemGen.roll(depth, rng, rules.loot, rules.affixes, 0, g["type"], 0, {"tags": (g["tags"] as Array).duplicate()})
			var now := score_now()
			if lo.can_equip(it) and score_with(it) > now:
				lo.equip(it)
			elif not greedy and lo.can_equip(it) and score_melt(lo.target_slot(it)) - now > 0.04 * now:
				lo.melt(it)
			else:
				lo.sell(it)
			if not greedy and rules.shop_due(depth):
				var best_it := {}
				var best_gain := 0.0
				for _k in int(rules.spend["shop"]["items"]):
					var s_it := rules.shop_item(depth + 1, rng, lo)
					var price := roundi(lo.sell_price(s_it) * float(rules.spend["shop"]["price_mult"]))
					var gain := score_with(s_it) - score_now()
					if lo.can_equip(s_it) and gain > best_gain and lo.coins - price >= rules.heal_cost(depth):
						best_gain = gain
						best_it = s_it
						best_it["price"] = price
				if not best_it.is_empty():
					lo.coins -= int(best_it["price"])
					lo.equip(best_it)
			if not greedy:
				for _s in 6:
					var reserve := rules.heal_cost(depth + 1) * 3
					var best_slot := ""
					var best_val := 0.0
					var base := score_now()
					for sl in Loadout.SLOTS:
						if lo.equipped[sl].is_empty():
							continue
						var cost := rules.sharpen_cost(depth + 1, lo.rank[sl])
						if lo.coins - cost < reserve:
							continue
						var gain := score_melt(sl) - base
						if gain / cost > best_val:
							best_val = gain / cost
							best_slot = sl
					if best_slot == "":
						break
					lo.coins -= rules.sharpen_cost(depth + 1, lo.rank[best_slot])
					lo.rank[best_slot] += 1
			depth += 1
		deaths.append(depth)
		run_secs.append(secs)
	_report(policy, runs, deaths, by_depth, boss_pass, boss_seen, src, key_at30, reached30, run_secs)
	quit(0)


## --jset=enemies.boss_mult.hp:1.3,spend.heal.pct:0.3 — override data numbers for a sweep.
func _jset(rules: RunRules) -> void:
	for a in OS.get_cmdline_user_args():
		if not a.begins_with("--jset="):
			continue
		for kv in a.get_slice("=", 1).split(","):
			var path := kv.get_slice(":", 0).split(".")
			var val := float(kv.get_slice(":", 1))
			var d: Variant = rules.get(path[0])
			for i in range(1, path.size() - 1):
				d = d[int(path[i])] if d is Array else d[path[i]]
			var last := path[path.size() - 1]
			if d is Array:
				d[int(last)] = val
			else:
				d[last] = val


func _q(a: Array, p: float) -> float:
	var s := a.duplicate()
	s.sort()
	return float(s[clampi(int(p * (s.size() - 1)), 0, s.size() - 1)])


func _report(policy: String, runs: int, deaths: Array, by_depth: Dictionary, bp: Dictionary, bs: Dictionary,
		src: Dictionary, key: Dictionary, r30: int, run_secs: Array) -> void:
	var pinned := 0
	for d in by_depth:
		pinned += (by_depth[d]["t"] as Array).filter(func(x): return x < 7.1).size()
	var under := 0
	var total := 0
	var tmin := 1e9
	var hh_max := 0.0
	var eh_max := 0.0
	print("policy=%s runs=%d" % [policy, runs])
	print("depth  n    win%   t_min  t_p5   t_med  t_p95 | <7s | heroHit max/p99 | foeHit max/p99 | lost med  easy<5% | atk p5/p50/p95 | def p50")
	var ks := by_depth.keys()
	ks.sort()
	for d in ks:
		var row: Dictionary = by_depth[d]
		var t: Array = row["t"]
		var u := t.filter(func(x): return x < 7.0).size()
		under += u
		total += t.size()
		tmin = minf(tmin, _q(t, 0.0))
		hh_max = maxf(hh_max, _q(row["hh"], 1.0))
		eh_max = maxf(eh_max, _q(row["eh"], 1.0))
		var easy: int = (row["lost"] as Array).filter(func(x): return x < 0.10).size()
		print("%3d  %4d  %5.1f  %5.1f  %5.1f  %5.1f  %5.1f | %3d | %4.2f / %4.2f | %4.2f / %4.2f | %5.2f  %4.0f%% | %4.0f/%4.0f/%4.0f | %5.0f" % [d, t.size(),
			100.0 * row["win"] / t.size(), _q(t, 0.0), _q(t, 0.05), _q(t, 0.5), _q(t, 0.95), u,
			_q(row["hh"], 1.0), _q(row["hh"], 0.99), _q(row["eh"], 1.0), _q(row["eh"], 0.99), _q(row["lost"], 0.5), 100.0 * easy / t.size(),
			_q(row["atk"], 0.05), _q(row["atk"], 0.5), _q(row["atk"], 0.95), _q(row["def"], 0.5)])
	print("SUMMARY dates<=30: %d · under 7 s: %d (%.2f%%) · min %.2f s · biggest hero hit %.0f%% of her · biggest foe hit %.0f%% of you" % [total, under, 100.0 * under / maxf(1, total), tmin, 100 * hh_max, 100 * eh_max])
	print("PINNED to the 7 s floor (t<7.1): %.2f%%" % [100.0 * pinned / maxf(1, total)])
	print("DEATH p10=%d p25=%d med=%d p75=%d p90=%d · reached 30: %d%% · boss 15: %d/%d 30: %d/%d 45: %d/%d · run med %.1f min" % [
		_q(deaths, 0.1), _q(deaths, 0.25), _q(deaths, 0.5), _q(deaths, 0.75), _q(deaths, 0.9), roundi(100.0 * r30 / runs),
		bp[15], bs[15], bp[30], bs[30], bp[45], bs[45], _q(run_secs, 0.5) / 60.0])
	for d in boss_log:
		var bl: Dictionary = boss_log[d]
		var ft: Array = bl.get("fail_t", [])
		print("BOSS %d %s: wins %d t_med %.1f lost_med %.2f | fails %d fail_t_med %.1f enter_hp_med %.2f" % [d, bl["name"], (bl["t"] as Array).size(),
			_q(bl["t"], 0.5) if not (bl["t"] as Array).is_empty() else 0.0, _q(bl["lost"], 0.5) if not (bl["lost"] as Array).is_empty() else 0.0,
			ft.size(), _q(ft, 0.5) if not ft.is_empty() else 0.0, _q(bl.get("enter", [0.0]), 0.5)])
	var all_t := []
	var late_lost := []
	var late_easy := 0
	var band := {"1-5": [], "6-15": [], "16-30": []}
	for d in by_depth:
		var row: Dictionary = by_depth[d]
		all_t += row["t"]
		var bk := "1-5" if d <= 5 else ("6-15" if d <= 15 else "16-30")
		band[bk] += row["t"]
		if d > 15:
			late_lost += row["lost"]
			late_easy += (row["lost"] as Array).filter(func(x): return x < 0.10).size()
	var res := {"policy": policy, "runs": runs, "dates": total, "under7": under, "under7_pct": 100.0 * under / maxf(1, total),
		"t_min": tmin, "t_med": _q(all_t, 0.5) if not all_t.is_empty() else 0.0, "reach30": float(r30) / runs,
		"death_med": _q(deaths, 0.5), "boss15": float(bp[15]) / maxf(1, bs[15]), "boss30": float(bp[30]) / maxf(1, bs[30]),
		"late_easy": float(late_easy) / maxf(1, late_lost.size()), "late_lost_med": _q(late_lost, 0.5) if not late_lost.is_empty() else 0.0,
		"run_min": _q(run_secs, 0.5) / 60.0, "foe_hit_max": eh_max, "hero_hit_max": hh_max}
	for bk in band:
		res["t_med_" + bk] = _q(band[bk], 0.5) if not (band[bk] as Array).is_empty() else 0.0
		res["t_p5_" + bk] = _q(band[bk], 0.05) if not (band[bk] as Array).is_empty() else 0.0
	var at := {}
	for k in key:
		at[k] = float(key[k]) / maxf(1, r30)
	res["at30"] = at
	var stot := 0.0
	for k in src:
		stot += float(src[k])
	var sh := {}
	for k in src:
		sh[k] = float(src[k]) / maxf(1.0, stot)
	res["src"] = sh
	print("RESULT " + JSON.stringify(res))
	var tot := 0.0
	for k in src:
		tot += float(src[k])
	var sl := "DMG SHARE 16-30:"
	for k in src:
		sl += " %s %.0f%%" % [k, 100.0 * float(src[k]) / maxf(1.0, tot)]
	print(sl)
	var kl := "AT 30 (avg):"
	for k in key:
		kl += " %s %.1f" % [k, float(key[k]) / maxf(1, r30)]
	print(kl)
