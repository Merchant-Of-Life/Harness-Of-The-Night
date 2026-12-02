class_name SkillData
extends RefCounted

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
		"desc": "+25% Cast Speed\n-20% Recharge Time"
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
		"name": "veil of mist",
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
		"desc": "Shots Pierce +1 enemy &\nfly +20 faster\n-1 Max Charge"
	},
	{
		"id": "cerscendo",
		"name": "Crescendo",
		"branch": "Grimorire Mastery",
		"desc": "Final charge deal 2.5x\ndmg & explodes\n-2 Max Charges (min 1)"
	},
	{
		"id": "ashen_brand",
		"name": "Ashen Brand",
		"branch": "Pyromancy",
		"desc": "Hits ignite enemies\n(3.0 dmg/0.5 for 2.5)\n-25% Direct Impact Dmg"
	},
	{
		"id": "hexed_sigil",
		"name": "Hexed Sigil",
		"branch": "Abyssal Pact",
		"desc": "Shots apply Curse\n(+25 dmg taken for 3s)\n-20% Projectile Speed"
	},
	{
		"id": "abyssal_lure",
		"name": "Abyssal Lure",
		"branch": "Abyssal Pact",
		"desc": "+30 XP Gained &\n+20% Spawn Density\nEnemies Move +15% faster"
	},
	{
		"id": "consecrated_halo",
		"name": "Consecrated Halo",
		"branch": "Lantern & Soul",
		"desc": "Burns enemies in your\nlight (4.0 dmg / 0.5s)\n-20 Direct Projectile Dmg"
	},
	{
		"id": "wraith_stride",
		"name": "Wraith Stride",
		"branch": "Shadow Step",
		"dese": "-30% Dash Cooldown &\ndashing empty give +1 charge\nDash uses 1 charge if able"
	}
]


static func get_random_skills(count: int) -> Array[Dictionary]:
	var pool: Array[Dictionary] = ALL_SKILLS.duplicate()
	pool.shuffle()
	var chosen: Array[Dictionary] = []
	for i in range(min(count, pool.size())):
		chosen.append(pool[i])
	return chosen
