extends GutTest

func _fight(seed_value: int) -> Combat:
	var t := CombatTuning.new()
	var hero := {"hp": 100.0, "max_hp": 100.0, "dmg": 20.0, "speed": 1.0, "armor": 20.0, "crit": 10.0, "block": 5.0, "vamp": 3.0}
	var enemy := {"hp": 90.0, "max_hp": 90.0, "dmg": 12.0, "speed": 0.8, "armor": 10.0, "crit": 0.0, "block": 0.0, "vamp": 0.0}
	var c := Combat.new(hero, enemy, t, seed_value)
	c.advance(60.0)
	return c


func test_armor_damage() -> void:
	assert_almost_eq(Formulas.armor_damage(100.0, 50.0, 100.0), 66.667, 0.01)
	assert_eq(Formulas.armor_damage(10.0, 0.0, 100.0), 10.0)


func test_deterministic() -> void:
	var a := _fight(42)
	var b := _fight(42)
	assert_true(a.over)
	assert_eq(a.winner, b.winner)
	assert_almost_eq(a.time, b.time, 0.0001)
	assert_almost_eq(a.f["hero"]["hp"], b.f["hero"]["hp"], 0.0001)


func test_fight_fits_budget() -> void:
	# stronger hero wins well under the 10 s budget
	var c := _fight(1)
	assert_eq(c.winner, "hero")
	assert_lt(c.time, 10.0)


func test_penetration_and_thorns() -> void:
	var t := CombatTuning.new()
	t.block_cap = 0.0
	var tank := {"hp": 1000.0, "max_hp": 1000.0, "dmg": 0.0, "speed": 0.1, "armor": 100.0, "crit": 0.0, "block": 0.0, "vamp": 0.0, "thorns": 50.0}
	var a := {"hp": 100.0, "max_hp": 100.0, "dmg": 10.0, "speed": 1.0, "armor": 0.0, "crit": 0.0, "block": 0.0, "vamp": 0.0, "pen": 50.0}
	var c := Combat.new(a, tank, t, 1)
	var evs := c.advance(0.5)   # first hero hit at 0.3 s
	var hit: Dictionary = evs.filter(func(e): return e["kind"] == "hit")[0]
	assert_almost_eq(float(hit["amount"]), 10.0 * 100.0 / 150.0, 0.01)   # 50% of armor ignored
	c.advance(2.0)
	assert_eq(c.winner, "enemy")   # 50 thorns per hit kill a 100 HP attacker on the 2nd hit


func test_resonance_levels() -> void:
	var lo := Loadout.new({"sell_base": [1, 1, 1, 1], "sell_per_ilvl": 0.0, "melt_bonus": 0.1}, {})
	for s in ["weapon", "helm"]:
		lo.equipped[s] = {"slot": s, "stats": {}, "tags": ["готика"]}
	var res: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/m04/resonance.json"))
	assert_eq(lo.resonance_level(int(lo.tag_counts()["готика"])), 1)
	assert_almost_eq(float(lo.total_stats()["вампиризм"]), float(res["tags"]["готика"]["v"][0]), 0.001)


func _pair(hero_extra := {}, enemy_extra := {}) -> Array:
	var hero := {"hp": 100.0, "max_hp": 100.0, "dmg": 10.0, "speed": 1.0, "armor": 0.0, "crit": 0.0, "block": 0.0, "vamp": 0.0}
	var enemy := {"hp": 100.0, "max_hp": 100.0, "dmg": 1.0, "speed": 0.01, "armor": 0.0, "crit": 0.0, "block": 0.0, "vamp": 0.0}
	hero.merge(hero_extra, true)
	enemy.merge(enemy_extra, true)
	return [hero, enemy]


func test_no_one_shots_hit_caps() -> void:
	var t := CombatTuning.new()
	t.hit_cap = 0.2
	t.foe_hit_cap = 0.1
	var p := _pair({"dmg": 5000.0}, {"dmg": 5000.0, "speed": 1.0})
	var c := Combat.new(p[0], p[1], t, 3)
	c.advance(0.75)   # hero hits at 0.3 s, she answers at 0.7 s
	assert_almost_eq(float(c.f["enemy"]["hp"]), 80.0, 0.01, "one hit takes at most 20% of her")
	assert_almost_eq(float(c.f["hero"]["hp"]), 90.0, 0.01, "her hit takes at most 10% of the hero")


func test_first_impression_floor_keeps_dates_long() -> void:
	var t := CombatTuning.new()
	t.impression_time = 7.0
	var p := _pair({"dmg": 400.0, "speed": 5.0})
	var c := Combat.new(p[0], p[1], t, 5)
	c.advance(6.9)
	assert_false(c.over, "nobody leaves a date before 7 s")
	assert_gt(float(c.f["enemy"]["hp"]), 0.0)
	c.advance(1.0)
	assert_true(c.over)
	assert_eq(c.winner, "hero")
	assert_gte(c.time, 7.0)


func test_poison_respects_first_impression() -> void:
	var t := CombatTuning.new()
	t.impression_time = 7.0
	var p := _pair({"dmg": 60.0, "poison": 500.0})
	var c := Combat.new(p[0], p[1], t, 5)
	c.advance(5.0)
	assert_false(c.over, "damage over time can't end a date early either")


func test_mirror_returns_her_barb_before_armor() -> void:
	var t := CombatTuning.new()
	var p := _pair({"dmg": 0.0, "speed": 0.01, "armor": 100.0, "reflect": 50.0}, {"dmg": 20.0, "speed": 1.0})
	var c := Combat.new(p[0], p[1], t, 7)
	c.advance(0.75)   # her first barb at 0.7 s
	assert_almost_eq(float(c.f["hero"]["hp"]), 90.0, 0.01, "armor 100 halves her 20")
	assert_almost_eq(float(c.f["enemy"]["hp"]), 90.0, 0.01, "the mirror sends back 50% of the full 20")


func test_second_wind_saves_once_per_date() -> void:
	var t := CombatTuning.new()
	var p := _pair({"dmg": 0.0, "speed": 0.01, "hp": 10.0, "max_hp": 100.0, "flags": ["second_wind"]}, {"dmg": 30.0, "speed": 1.0})
	var c := Combat.new(p[0], p[1], t, 9)
	c.advance(0.75)
	assert_false(c.over, "the relic catches the first fall")
	assert_almost_eq(float(c.f["hero"]["hp"]), 25.0, 0.01)
	c.advance(2.0)
	assert_true(c.over, "only once")
	assert_eq(c.winner, "enemy")
