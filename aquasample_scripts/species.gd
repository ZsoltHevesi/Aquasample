class_name SpeciesDB

const DATA := {
	&"crayfish": { "name": "Crayfish", "scene": "res://aquasample_scenes/crayfish.tscn",
		"questions": [
			{"q": "Does it have big pincers?", "options": ["Yes", "No"], "correct": 0,
			 "why": "Two big claws = crayfish. Shrimp have none."}],
		"facts": "Shreds leaves and hunts small prey.\nSome species are invasive, but Ireland has native white-clawed crayfish.", "tolerance": 5 },
	&"mayflynymph": { "name": "Mayfly nymph", "scene": "res://aquasample_scenes/mayfly_nymph.tscn",
		"questions": [
			{"q": "How many tail filaments?", "options": ["0", "2", "3"], "correct": 2,
			 "why": "3 tails. Dragonfly nymphs have 0, damselflies 3 flat gills."},
			{"q": "Thin abdomen with gills?", "options": ["Yes", "No"], "correct": 0,
			 "why": "Those gills only work in clean, oxygen-rich water."}],
		"facts": "Clean-water indicator species.\nBecomes a winged adult.", "tolerance": 2 },
	&"dragonflynymph": { "name": "Dragonfly nymph", "scene": "res://aquasample_scenes/dragonfly_nymph.tscn",
		"questions": [
			{"q": "How many wings?", "options": ["2", "4"], "correct": 1,
			 "why": "Two pairs, moved independently — superb fliers."},
			{"q": "Wings folded back at rest?", "options": ["Yes", "No"], "correct": 1,
			 "why": "Dragonflies rest wings-spread; damselflies fold them."}],
		"facts": "Nymph lives underwater up to 3 years.\nMost successful aerial predator as adult.\nPrey catch rate of up to 97%", "tolerance": 3 },
}
