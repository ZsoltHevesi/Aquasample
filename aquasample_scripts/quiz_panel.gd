extends Node3D

signal finished(species_id: StringName, correct: int)

@onready var question: Label3D = $question
@onready var feedback: Label3D = $feedback
@onready var buttons: Array = [$A0, $A1, $A2]

var active := false
var _id: StringName
var _q := 0
var _correct := 0
var _locked := false

func _ready() -> void:
	for i in buttons.size():
		buttons[i].value_changed.connect(_on_button.bind(i))
	hide()

func _on_button(on: bool, i: int) -> void:
	# HoloButton IN_OUT also emits false when the finger leaves — ignore that
	if on:
		_answer(i)

func start(id: StringName) -> void:
	_id = id; _q = 0; _correct = 0; _locked = false; active = true
	feedback.text = ""
	show()
	_show_question()

func show_facts(id: StringName) -> void:
	question.text = SpeciesDB.DATA[id].name
	feedback.text = SpeciesDB.DATA[id].facts
	for b in buttons: _set_button(b, false, "")
	show()

func _show_question() -> void:
	var q: Dictionary = SpeciesDB.DATA[_id].questions[_q]
	question.text = q.q
	feedback.text = ""
	for i in buttons.size():
		if i < q.options.size():
			_set_button(buttons[i], true, q.options[i])
		else:
			_set_button(buttons[i], false, "")

func _set_button(b: Area3D, visible_on: bool, caption: String) -> void:
	b.visible = visible_on
	b.monitoring = visible_on   # invisible buttons must not be poke-able
	b.get_node("Caption").text = caption

func _answer(i: int) -> void:
	if _locked or not active:
		return
	_locked = true
	var q: Dictionary = SpeciesDB.DATA[_id].questions[_q]
	var ok: bool = (i == q.correct)
	if ok:
		_correct += 1
	feedback.text = ("Correct! " if ok else "Not quite. ") + q.why
	await get_tree().create_timer(1.8).timeout
	if not active:
		return
	_q += 1
	_locked = false
	if _q >= SpeciesDB.DATA[_id].questions.size():
		active = false
		finished.emit(_id, _correct)
		show_facts(_id)
	else:
		_show_question()
