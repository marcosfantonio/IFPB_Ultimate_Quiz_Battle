class_name CharacterCustomizationScreen
extends Control
## Uma mesma tela para os dois representantes locais ou a identidade online.

signal confirmed(appearances: Array)
signal back_requested

var _cards: HBoxContainer
var _choices: Array = []
var _confirm: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	z_index = 700
	var background := TextureRect.new()
	background.texture = GameAssets.TEX_MENU_BACKGROUND
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	add_child(background)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var shade := ColorRect.new()
	shade.color = Color(0.01, 0.025, 0.04, 0.92)
	add_child(shade)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var margin := MarginContainer.new()
	add_child(margin)
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 20)
	var layout := VBoxContainer.new()
	margin.add_child(layout)
	layout.add_theme_constant_override("separation", 10)
	_label(layout, "PERSONALIZE SEU PERSONAGEM", 30)
	_label(layout, "Use as setas ao lado do personagem para mudar o visual", 16)
	_cards = HBoxContainer.new()
	_cards.alignment = BoxContainer.ALIGNMENT_CENTER
	_cards.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_cards.add_theme_constant_override("separation", 36)
	layout.add_child(_cards)
	var actions := HBoxContainer.new()
	actions.alignment = BoxContainer.ALIGNMENT_CENTER
	actions.add_theme_constant_override("separation", 24)
	layout.add_child(actions)
	var back := _button(actions, "VOLTAR", Vector2(180, 44))
	back.pressed.connect(func() -> void: back_requested.emit())
	_confirm = _button(actions, "CONTINUAR", Vector2(240, 44))
	_confirm.pressed.connect(func() -> void: confirmed.emit(_choices.duplicate(true)))
	UITheme.apply_font(self)
	visible = false


func open(players: Array, appearances: Array = []) -> void:
	for child in _cards.get_children():
		_cards.remove_child(child)
		child.queue_free()
	_choices.clear()
	for index in players.size():
		_choices.append(CharacterAppearance.clean(appearances[index] if index < appearances.size() else {}))
		_create_card(players[index], index, players.size() == 2)
	_confirm.text = "INICIAR BATALHA" if players.size() == 2 else "CONTINUAR"
	UITheme.apply_font(self)
	show()
	_confirm.grab_focus()


func _unhandled_key_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_cancel"):
		back_requested.emit()
		get_viewport().set_input_as_handled()


func _create_card(player: Dictionary, index: int, local: bool) -> void:
	var card := PanelContainer.new()
	card.custom_minimum_size = Vector2(480, 430)
	card.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.025, 0.055, 0.075, 0.97)
	style.border_color = Color(1, 0.35, 0.35) if local and index == 0 else Color(0.35, 0.65, 1)
	style.set_border_width_all(2)
	card.add_theme_stylebox_override("panel", style)
	_cards.add_child(card)
	var content := VBoxContainer.new()
	card.add_child(content)
	_label(content, str(player.name), 24)
	_label(content, str(player.team), 17)
	var stage := Control.new()
	stage.custom_minimum_size = Vector2(476, 345)
	stage.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_child(stage)
	var avatar := TextureRect.new()
	avatar.position = Vector2(78, 0)
	avatar.size = Vector2(320, 320)
	avatar.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	avatar.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	avatar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	avatar.flip_h = index == 1
	stage.add_child(avatar)
	avatar.texture = CharacterAppearance.texture(GameAssets.TEX_STUDENT_ALT, _choices[index])
	var names := [CharacterAppearance.HAIR_NAMES, CharacterAppearance.ACCESSORY_NAMES, CharacterAppearance.SKIN_NAMES, CharacterAppearance.SHIRT_NAMES]
	var keys := ["hair", "accessory", "skin", "shirt"]
	var titles := ["CABELO", "ÓCULOS", "PELE", "CAMISA"]
	var heights := [34, 92, 160, 230]
	for row in keys.size():
		var caption := Label.new()
		caption.position = Vector2(350, heights[row])
		caption.size = Vector2(120, 44)
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		caption.add_theme_font_size_override("font_size", 13)
		stage.add_child(caption)
		var key: String = keys[row]
		var options: Array = names[row]
		caption.text = "%s · %s" % [titles[row], options[_choices[index][key]]]
		for direction in [-1, 1]:
			var arrow := _button(stage, "◀" if direction < 0 else "▶", Vector2(46, 38))
			arrow.position = Vector2(118 if direction < 0 else 302, heights[row])
			arrow.pressed.connect(func() -> void:
				_choices[index][key] = posmod(int(_choices[index][key]) + direction, options.size())
				caption.text = "%s · %s" % [titles[row], options[_choices[index][key]]]
				avatar.texture = CharacterAppearance.texture(GameAssets.TEX_STUDENT_ALT, _choices[index])
			)


func _label(parent: Node, text: String, font_size: int) -> void:
	var label := Label.new()
	label.text = text
	label.clip_text = true
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	parent.add_child(label)


func _button(parent: Node, text: String, minimum: Vector2) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = minimum
	button.size = minimum
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	parent.add_child(button)
	return button
