class_name SpeciesDB

const DATA := {
	&"crayfish": {
		"name": "Crayfish",
		"scene": "res://aquasample_scenes/crayfish.tscn",
		"questions": [
			{"q": "Does it have big pincers?", "options": ["Yes", "No"], "correct": 0,
			 "why": "Two large claws mark a crayfish. The nymphs have none."},
			{"q": "Walking legs (not claws)?", "options": ["6", "8", "10"], "correct": 1,
			 "why": "A decapod has 10 limbs; the front pair are claws, so 8 walk."},
		],
		"facts": "Shreds leaves and hunts small prey.\nModerately pollution-tolerant.\nInvasive in some regions,\nIreland has native endangered white-clawed crayfish.",
		"tolerance": 5,
	},
	&"mayfly_nymph": {
		"name": "Mayfly nymph",
		"scene": "res://aquasample_scenes/mayfly_nymph.tscn",
		"questions": [
			{"q": "How many tail filaments?", "options": ["0", "2", "3"], "correct": 2,
			 "why": "Mayfly nymphs have 3 thread-like tails. Dragonfly nymphs have 0."},
			{"q": "Feathery/spiky gills on the abdomen?", "options": ["Yes", "No"], "correct": 0,
			 "why": "Those gills only work in clean, oxygen-rich water."},
		],
		"facts": "Clean-water indicator species.\nBecomes a winged adult.",
		"tolerance": 2,
	},
	&"dragonfly_nymph": {
		"name": "Dragonfly nymph",
		"scene": "res://aquasample_scenes/dragonfly_nymph.tscn",
		"questions": [
			{"q": "How many tail filaments?", "options": ["0", "2", "3"], "correct": 0,
			 "why": "Stocky dragonfly nymphs have no tails. Mayfly nymphs have 3."},
			{"q": "Feathery gills visible outside?", "options": ["Yes", "No"], "correct": 1,
			 "why": "It breathes with internal gills, none are visible outside."},
		],
		"facts": "Ambush predator with an extendable jaw.\nTolerates moderate pollution.",
		"tolerance": 4,
	},
}
