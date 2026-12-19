class_name SkillData
extends RefCounted

const MAX_SKILL_SLOTS: int = 6

const ALL_SKILLS: Array[Dictionary] = [
	{
		"id": "wick_and_flint",
		"name": "Wick and Flint",
		"branch": "Pyromancy",
		"desc": "+4 Power\n-15% Cast Speed"
	},
	{
		"id": "murmur",
		"name": "Murmur",
		"branch": "Grimoire Mastery",
		"desc": "+25% Cast Speed\n+20% Recharge Time"
	},
	{
		"id": "guideness_of_light",
		"name": "Guideness Of Light",
		"branch": "Lantern & Soul",
		"desc": "+40% Light Radius\n-20 Movement Speed"
	},
	{
		"id": "quire",
		"name": "Quire",
		"branch": "Deep Tome",
		"desc": "+2 Max Charges &\nrefills your book\n+25% Recharge Time"
	},
	{
		"id": "swift",
		"name": "Swift",
		"branch": "Shadow Step",
		"desc": "+40 Movement Speed\n-15% Light Radius"
	},
	{
		"id": "grit_of_blood",
		"name": "Grit Of Blood",
		"branch": "Blood & Vitality",
		"desc": "+1 Max Heart &\nheals 1 Heart\n-15% XP Gained"
	},
	{
		"id": "krakens_gamble",
		"name": "Kraken's Gamble",
		"branch": "Abyssal Pact",
		"desc": "60% chance for 1.60x dmg,\n40% chance for 0.70x dmg"
	},
	{
		"id": "quick_chant",
		"name": "Quick Chant",
		"branch": "Grimoire Mastery",
		"desc": "+35% Recharge Speed\n-25% Move Speed\nwhile recharging"
	},
	{
		"id": "glass_lantern",
		"name": "Glass Lantern",
		"branch": "Abyssal Pact",
		"desc": "+6 Power &\n+30% Cast Speed\n-1 Max Heart"
	},
	{
		"id": "veil_of_mist",
		"name": "Veil of Mist",
		"branch": "Shadow Step",
		"desc": "15% Dodge Chance\n-30% Iframes Duration"
	},
	{
		"id": "soul_beacon",
		"name": "Soul Beacon",
		"branch": "Lantern & Soul",
		"desc": "+65% Soul Magnet &\n+20% XP Gained\n-20% Light Radius"
	},
	{
		"id": "split_ember",
		"name": "Split Ember",
		"branch": "Pyromancy",
		"desc": "+1 Projectile per shot\nin a fan spread\n-35% Damage per shot"
	},
	{
		"id": "searing_lance",
		"name": "Searing Lance",
		"branch": "Pyromancy",
		"desc": "Shots pierce +1 enemy &\nfly +20% faster\n-1 Max Charge"
	},
	{
		"id": "crescendo",
		"name": "Crescendo",
		"branch": "Grimoire Mastery",
		"desc": "Final charge deals 2.5x\ndmg & explodes\n-2 Max Charges (min 1)"
	},
	{
		"id": "ashen_brand",
		"name": "Ashen Brand",
		"branch": "Pyromancy",
		"desc": "Hits ignite enemies\n(3.0 dmg/0.5s for 2.5s)\n-25% Direct Impact Dmg"
	},
	{
		"id": "hexed_sigil",
		"name": "Hexed Sigil",
		"branch": "Abyssal Pact",
		"desc": "Shots apply Curse\n(+25% dmg taken for 3s)\n-20% Projectile Speed"
	},
	{
		"id": "abyssal_lure",
		"name": "Abyssal Lure",
		"branch": "Abyssal Pact",
		"desc": "+30% XP Gained &\n+20% Spawn Density\nEnemies move +15% faster"
	},
	{
		"id": "consecrated_halo",
		"name": "Consecrated Halo",
		"branch": "Lantern & Soul",
		"desc": "Burns enemies in your\nlight (4.0 dmg / 0.5s)\n-20% Direct Projectile Dmg"
	},
	{
		"id": "wraith_stride",
		"name": "Wraith Stride",
		"branch": "Shadow Step",
		"desc": "-30% Dash Cooldown &\ndashing empty gives +1 charge\nDash uses 1 charge if able"
	},
	{
		"id": "crimson_ward",
		"name": "Crimson Ward",
		"branch": "Blood & Vitality",
		"desc": "Blocks 1 hit every 40s\n(max 2 barriers)\n-35% Iframes Duration"
	},
	{
		"id": "blood_tithe",
		"name": "Blood Tithe",
		"branch": "Blood & Vitality",
		"desc": "Every 100 kills heals\n1 missing Heart\n-15% XP Gained"
	},
	{
		"id": "sanguine_retaliation",
		"name": "Sanguine Retaliation",
		"branch": "Blood & Vitality",
		"desc": "Taking damage triggers a\n25 dmg knockback wave\n-10% Movement Speed"
	},
	{
		"id": "kindled_harvest",
		"name": "Kindled Harvest",
		"branch": "Lantern & Soul",
		"desc": "Every 15 Soul Shards\nunleashes a 15 dmg Nova\nUncollected shards fade (8s)"
	}
]

static func get_random_skills(count: int, owned_skills: Dictionary = {}) -> Array[Dictionary]:
	var pool: Array[Dictionary] = []
	var slots_full: bool = owned_skills.size() >= MAX_SKILL_SLOTS
	for skill in ALL_SKILLS:
		if slots_full:
			if owned_skills.has(skill["id"]):
				pool.append(skill)
			else:
				pool.append(skill)
	if pool.is_empty():
		pool = ALL_SKILLS.duplicate()
	pool.shuffle()
	var chosen: Array[Dictionary] = []
	for i in range(min(count, pool.size())):
		chosen.append(pool[i])
	return chosen
static func get_skill_by_id(skill_id: String) -> Dictionary:
	for skill in ALL_SKILLS:
		if skill["id"] == skill_id:
			return skill
	return {}
