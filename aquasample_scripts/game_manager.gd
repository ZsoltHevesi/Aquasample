extends Node3D

@export var tank: Node3D
@export var tray: Node3D
@export var shelf: Node3D
@export var panel: Node3D
@export var journal: Label3D
@export var completion: Label3D
@export var scoop_button: Area3D


var creatures: Array = []
var identified := {}
var score := 0
var asked := 0

func _ready() -> void:
	var i := 0
	for id in SpeciesDB.DATA:
		var c: XRToolsPickable = load(SpeciesDB.DATA[id].scene).instantiate()
		add_child(c)
		c.species_id = id
		c.freeze = true
		c.global_position = tank.global_position + Vector3(((i % 3) - 1) * 0.08, 0.06, floori(i / 3.0) * 0.08 - 0.04)
		c.picked_up.connect(_on_picked)
		creatures.append(c)
		i += 1
	scoop_button.value_changed.connect(func(on): if on: _scoop())
	panel.finished.connect(_on_finished)
	completion.hide()
	_update_journal()

func _on_picked(c: XRToolsPickable) -> void:
	if panel.active:
		return
	if identified.has(c.species_id):
		panel.show_facts(c.species_id)
	else:
		panel.start(c.species_id)

func _scoop() -> void:
	var pool := creatures.filter(func(c): return c.place == &"tank" and not c.is_picked_up())
	if pool.is_empty():
		return
	pool.shuffle()
	var c: XRToolsPickable = pool[0]          # one specimen per scoop
	c.place = &"tray"
	var target := tray.global_position + Vector3(randf_range(-0.09, 0.09), 0.12, randf_range(-0.05, 0.05))
	c.move_tween = create_tween()
	c.move_tween.tween_property(c, "global_position", target, 0.6).set_trans(Tween.TRANS_SINE)
	c.move_tween.tween_callback(func():
		if c.is_picked_up(): return
		c.freeze = false
		c.home = target
		c.linear_velocity = Vector3(randf_range(-0.3, 0.3), 0.4, randf_range(-0.3, 0.3)))

func _on_finished(id: StringName, correct: int) -> void:
	identified[id] = true
	score += correct
	asked += SpeciesDB.DATA[id].questions.size()
	var c: XRToolsPickable = creatures.filter(func(x): return x.species_id == id)[0]
	c.place = &"shelf"
	var slot := shelf.global_position + Vector3((identified.size() - 2) * 0.3, 0.04, 0)
	c.move_tween = create_tween()
	c.move_tween.tween_property(c, "global_position", slot, 0.8)
	c.move_tween.tween_callback(func(): c.freeze = true; c.home = Vector3.INF)
	_update_journal()
	if identified.size() == SpeciesDB.DATA.size():
		completion.text = "Sample complete!\nID score: %d / %d" % [score, asked]
		completion.show()

func _update_journal() -> void:
	journal.text = "Species identified: %d / %d" % [identified.size(), SpeciesDB.DATA.size()]
