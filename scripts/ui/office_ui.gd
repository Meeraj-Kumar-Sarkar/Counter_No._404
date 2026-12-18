class_name OfficeUI
extends CanvasLayer

signal modal_changed(open: bool)
signal dialogue_advanced
signal dialogue_dismissed
signal sensitivity_changed(value: float)
signal restart_requested
signal quit_requested
signal menu_requested

enum OfficePanel { NONE, DIALOGUE, DOCUMENTS, JOURNAL, PAUSE, FORM, PRINTING, COMPLETE }

const Keyboard := preload("res://scripts/ui/keyboard.gd")
const PAPER := Color("#e8dec3")
const INK := Color("#252923")
const RULE := Color("#a49b80")
const GREEN := Color("#35483b")
const RED := Color("#7c342f")

var _mode: OfficePanel = OfficePanel.NONE
var _documents: Array[Dictionary] = []
var _journal: Array[Dictionary] = []
var _sensitivity := 0.12

var _root: Control
var _hud: Control
var _prompt: PanelContainer
var _prompt_text: Label
var _objective_title: Label
var _objective_text: Label
var _modal: MarginContainer
var _sheet: PanelContainer
var _form: VBoxContainer
var _dialogue_text: Label
var _dialogue_page: Label
var _dialogue_next: Button
var _folio_title: Label
var _folio_status: Label
var _folio_body: Label
var _display_font: SystemFont
var _progress: ProgressBar
var _collect: Button


func _ready() -> void:
	_display_font = SystemFont.new()
	_display_font.font_names = PackedStringArray(["Georgia", "Times New Roman"])
	_build_hud()
	_build_modal()


func set_interaction_prompt(prompt: String) -> void:
	_prompt_text.text = prompt
	_prompt.visible = not prompt.is_empty()


func set_objective(title: String, objective: String) -> void:
	_objective_title.text = title
	_objective_text.text = objective


func set_journal(entries: Array[Dictionary]) -> void:
	_journal = entries


func set_documents(entries: Array[Dictionary]) -> void:
	_documents = entries


func open_dialogue(speaker: String, department: String) -> void:
	_open_sheet(OfficePanel.DIALOGUE, department, speaker)
	_dialogue_text = _label(_form, "", 24)
	_dialogue_text.custom_minimum_size.y = 106

	var actions := _button_row()
	_dialogue_page = _label(actions, "", 16, GREEN)
	_dialogue_page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_button(actions, "Leave conversation", dialogue_dismissed.emit)
	_dialogue_next = _button(actions, "Continue", dialogue_advanced.emit)
	_dialogue_next.grab_focus()


func show_dialogue_line(line: String, page: int, total: int) -> void:
	_dialogue_text.text = line
	_dialogue_page.text = "%02d / %02d" % [page, total]
	_dialogue_next.text = ("Finish" if page == total else "Continue") + " [%s]" % Keyboard.label("interact")


func close_dialogue() -> void:
	if _mode == OfficePanel.DIALOGUE:
		_close_sheet()


func show_request(office: String, title: String, details: String, action: String, accept: Callable) -> void:
	_open_sheet(OfficePanel.FORM, office, title, 760)
	_label(_form, details, 20)
	var row := _button_row()
	_button(row, "Close", _close_sheet)
	if accept.is_valid():
		_button(row, action, accept).grab_focus()


func show_numbers(letter: DocumentData, submit: Callable) -> void:
	_open_sheet(OfficePanel.FORM, "Education  /  Student register", "High School Certificate", 780)
	var reference := _label(_form, letter.description, 17, GREEN)
	reference.hide()
	var inspect := _button(_form, "Inspect Approval Request Letter", reference.show)
	var send := _two_fields("Birth Certificate Number", "High School ID", submit)
	send.disabled = true
	inspect.pressed.connect(func():
		inspect.hide()
		send.disabled = false
	)
	inspect.grab_focus()


func show_record(record: DocumentData, letter: DocumentData, request: Callable) -> void:
	_open_sheet(OfficePanel.FORM, "Housing  /  Register extract", "Compare your residential record", 850)
	_label(_form, record.display_name, 20, GREEN, true)
	_label(_form, record.description, 18)
	_rule(_form)
	_label(_form, letter.display_name, 20, GREEN, true)
	_label(_form, letter.description, 18)
	var row := _button_row()
	_button(row, "Close", _close_sheet)
	_button(row, "Request Revocation and Correction Form", request)


func show_correction(record: DocumentData, letter: DocumentData, submit: Callable) -> void:
	_open_sheet(OfficePanel.FORM, "Housing  /  Residential register", "Revocation and Correction Form", 800)
	_label(_form, "Residential Record\n" + record.description, 17, GREEN)
	_label(_form, "Approval Request Letter\n" + letter.description.get_slice("\n", 0), 17, GREEN)
	_two_fields("Incorrect name on record", "Corrected full name", submit)


func _two_fields(first: String, second: String, submit: Callable) -> Button:
	var fields: Array[LineEdit] = []
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 18)
	grid.add_theme_constant_override("v_separation", 10)
	_form.add_child(grid)
	for caption in [first, second]:
		_label(grid, caption, 18).autowrap_mode = TextServer.AUTOWRAP_OFF
		var field := LineEdit.new()
		field.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		field.max_length = 64
		field.add_theme_font_size_override("font_size", 19)
		grid.add_child(field)
		fields.append(field)
	var error := _label(_form, "", 17, RED)
	var row := _button_row()
	_button(row, "Cancel", _close_sheet)
	var send := _button(row, "Submit", func():
		var message: String = submit.call(fields[0].text, fields[1].text)
		if not message.is_empty():
			error.text = message
	)
	fields[0].grab_focus()
	return send


func show_id_application(items: Array[DocumentData], submit: Callable) -> void:
	_open_sheet(OfficePanel.FORM, "Civilian Identification  /  New card", "Civilian ID application", 820)
	_label(_form, QuestManager.PERSONAL % QuestManager.FULL_NAME, 18)
	var verify := _check_box("I have verified my name, date of birth and address.")
	_rule(_form)
	var count := _label(_form, "Application package   /   0 attached", 19, GREEN, true)
	var selected: Array[StringName] = []
	for item in items:
		var option := _check_box("%s   •   %s" % [item.display_name, item.status])
		option.toggled.connect(func(checked: bool):
			if checked:
				selected.append(item.id)
			else:
				selected.erase(item.id)
			count.text = "Application package   /   %d attached" % selected.size()
		)
	var error := _label(_form, "", 17, RED)
	var row := _button_row()
	_button(row, "Cancel", _close_sheet)
	_button(row, "Submit package", func():
		var message: String = submit.call(selected, verify.button_pressed)
		if not message.is_empty():
			error.text = message
	)


func _check_box(text: String) -> CheckBox:
	var option := CheckBox.new()
	option.text = text
	option.add_theme_font_size_override("font_size", 18)
	for state in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color", "font_focus_color"]:
		option.add_theme_color_override(state, INK)
	_form.add_child(option)
	return option


func show_printing(remaining: float, collect: Callable) -> void:
	_open_sheet(OfficePanel.PRINTING, "Civilian Identification  /  Card printer", "Civilian ID", 660)
	_progress = ProgressBar.new()
	_progress.custom_minimum_size.y = 32
	_form.add_child(_progress)
	var row := _button_row()
	_button(row, "Come back later", _close_sheet)
	_collect = _button(row, "Collect Civilian ID", collect)
	update_printing(remaining)


func update_printing(remaining: float) -> void:
	if _mode == OfficePanel.PRINTING:
		_progress.value = 100.0 * (1.0 - remaining / QuestManager.ID_SECONDS)
		_collect.disabled = remaining > 0
		_collect.text = "Printing…" if remaining > 0 else "Collect Civilian ID"


func show_completion(elapsed: float, departments: int, letter: DocumentData) -> void:
	_open_sheet(OfficePanel.COMPLETE, "Main Approval Office  /  Final receipt", "SCHOLARSHIP APPROVED", 730)
	_label(_form, letter.display_name + " returned to your folder", 22, RED, true)
	_label(_form, letter.description, 18)
	var seconds := floori(elapsed)
	var minutes := floori(seconds / 60.0)
	var totals := GridContainer.new()
	totals.columns = 2
	totals.add_theme_constant_override("h_separation", 20)
	totals.add_theme_constant_override("v_separation", 8)
	_form.add_child(totals)
	_receipt_line(totals, "Processing time", "%02d:%02d" % [minutes, seconds % 60])
	_receipt_line(totals, "Departments visited", str(departments))
	_rule(_form)
	var actions := _button_row()
	_button(actions, "Main menu", menu_requested.emit)
	_button(actions, "Restart demo", restart_requested.emit).grab_focus()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		if _mode == OfficePanel.NONE:
			_open_pause()
		elif _mode == OfficePanel.DIALOGUE:
			dialogue_dismissed.emit()
		elif _mode != OfficePanel.COMPLETE:
			_close_sheet()
	elif event.is_action_pressed("interact") and _mode == OfficePanel.DIALOGUE:
		get_viewport().set_input_as_handled()
		dialogue_advanced.emit()
	elif event.is_action_pressed("documents") and _mode in [OfficePanel.NONE, OfficePanel.DOCUMENTS, OfficePanel.JOURNAL]:
		get_viewport().set_input_as_handled()
		if _mode == OfficePanel.DOCUMENTS:
			_close_sheet()
		else:
			_open_documents()
	elif event.is_action_pressed("journal") and _mode in [OfficePanel.NONE, OfficePanel.DOCUMENTS, OfficePanel.JOURNAL]:
		get_viewport().set_input_as_handled()
		if _mode == OfficePanel.JOURNAL:
			_close_sheet()
		else:
			_open_journal()


func _open_documents() -> void:
	_open_sheet(OfficePanel.DOCUMENTS, "Applicant's folder  /  Inventory", "Scholarship documents", 920)
	if _documents.is_empty():
		_label(_form, "The folder is empty.", 23)
	else:
		var open_folder := HBoxContainer.new()
		open_folder.custom_minimum_size.y = 226
		open_folder.add_theme_constant_override("separation", 22)
		_form.add_child(open_folder)
		var tabs := VBoxContainer.new()
		tabs.custom_minimum_size.x = 306
		open_folder.add_child(tabs)
		var page := VBoxContainer.new()
		page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		open_folder.add_child(page)
		_folio_title = _label(page, "", 26, INK, true)
		_folio_status = _label(page, "", 16, GREEN)
		_rule(page)
		_folio_body = _label(page, "", 18)

		for document in _documents:
			var selector := _button(tabs, document["name"], _inspect_document.bind(document))
			selector.alignment = HORIZONTAL_ALIGNMENT_LEFT
			selector.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		_inspect_document(_documents[0])

	var actions := _button_row()
	_button(actions, "Close folder [%s]" % Keyboard.label("documents"), _close_sheet).grab_focus()


func _inspect_document(document: Dictionary) -> void:
	_folio_title.text = document["name"]
	_folio_status.text = "%s   /   %s" % [document["category"], document["state"]]
	_folio_status.add_theme_color_override("font_color", RED if document["state"] == "Revoked" else GREEN)
	_folio_body.text = document["description"]


func _open_journal() -> void:
	_open_sheet(OfficePanel.JOURNAL, "Applicant's copy  /  Routing record", "Application journal", 700)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size.y = 290
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_form.add_child(scroll)
	var ledger := VBoxContainer.new()
	ledger.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	ledger.add_theme_constant_override("separation", 9)
	scroll.add_child(ledger)

	for index in range(_journal.size()):
		var entry := _journal[index]
		var state: String = entry["state"]
		_label(ledger, "%02d    %s   /   %s" % [index + 1, entry["title"], state], 20, GREEN, true)
		if state == "Active":
			_label(ledger, entry["description"], 17)
			_label(ledger, entry["objective"], 18)
		_rule(ledger)

	var actions := _button_row()
	_button(actions, "Close journal [%s]" % Keyboard.label("journal"), _close_sheet).grab_focus()


func _open_pause() -> void:
	_open_sheet(OfficePanel.PAUSE, "Office of Academic Claims", "Processing suspended", 560)
	_label(_form, "Mouse sensitivity", 20)
	var slider := HSlider.new()
	slider.min_value = 0.03
	slider.max_value = 0.35
	slider.step = 0.01
	slider.value = _sensitivity
	slider.custom_minimum_size.y = 28
	slider.value_changed.connect(_update_sensitivity)
	_form.add_child(slider)
	_label(_form, "%s / %s / %s / %s: walk   •   %s: walk briskly\n%s: interact   •   %s: documents   •   %s: journal" % [
		Keyboard.label("move_forward"), Keyboard.label("move_left"), Keyboard.label("move_backward"),
		Keyboard.label("move_right"), Keyboard.label("sprint"), Keyboard.label("interact"),
		Keyboard.label("documents"), Keyboard.label("journal")], 18, GREEN)
	var actions := _button_row()
	_button(actions, "Exit", quit_requested.emit)
	_button(actions, "Main menu", menu_requested.emit)
	_button(actions, "Resume [Esc]", _close_sheet).grab_focus()


func _update_sensitivity(value: float) -> void:
	_sensitivity = value
	sensitivity_changed.emit(value)


func _open_sheet(mode: OfficePanel, letterhead: String, title: String, width: float = 640) -> void:
	var already_open := _mode != OfficePanel.NONE
	_mode = mode
	_modal.show()
	_hud.hide()
	_sheet.custom_minimum_size.x = width
	for child in _form.get_children():
		_form.remove_child(child)
		child.queue_free()
	_label(_form, letterhead, 16, GREEN)
	_label(_form, title, 34, INK, true)
	_rule(_form)
	if not already_open:
		modal_changed.emit(true)


func _close_sheet() -> void:
	_mode = OfficePanel.NONE
	_modal.hide()
	_hud.show()
	modal_changed.emit(false)


func _build_hud() -> void:
	_root = Control.new()
	add_child(_root)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_hud = Control.new()
	_root.add_child(_hud)
	_hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hud.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var objective := PanelContainer.new()
	_hud.add_child(objective)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	objective.position = Vector2(22, 22)
	objective.size.x = 340
	objective.add_theme_stylebox_override("panel", _border(Color("#e8dec3ef"), GREEN, 12))
	var summary := VBoxContainer.new()
	objective.add_child(summary)
	summary.add_theme_constant_override("separation", 4)
	_label(summary, "Scholarship application  /  Current task", 15, GREEN)
	_objective_title = _label(summary, "", 23, INK, true)
	_objective_text = _label(summary, "", 17)
	_objective_text.custom_minimum_size.x = 315

	var reticle := ColorRect.new()
	_hud.add_child(reticle)
	reticle.mouse_filter = Control.MOUSE_FILTER_IGNORE
	reticle.color = Color("#fbf2d9")
	reticle.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	reticle.offset_left = -2
	reticle.offset_top = -2
	reticle.offset_right = 2
	reticle.offset_bottom = 2

	var prompt_center := CenterContainer.new()
	_hud.add_child(prompt_center)
	prompt_center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	prompt_center.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	prompt_center.offset_left = -220
	prompt_center.offset_right = 220
	prompt_center.offset_top = 98
	prompt_center.offset_bottom = 146
	_prompt = PanelContainer.new()
	prompt_center.add_child(_prompt)
	_prompt.add_theme_stylebox_override("panel", _border(Color("#28382c"), RULE, 8))
	_prompt_text = _label(_prompt, "", 18, PAPER)
	_prompt_text.autowrap_mode = TextServer.AUTOWRAP_OFF
	_prompt.hide()

	var controls := _label(_hud, "[%s] Documents     [%s] Journal     [Esc] Pause" % [
			Keyboard.label("documents"), Keyboard.label("journal")], 16, PAPER)
	controls.add_theme_color_override("font_shadow_color", Color("#202925"))
	controls.add_theme_constant_override("shadow_offset_y", 2)
	controls.autowrap_mode = TextServer.AUTOWRAP_OFF
	controls.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	controls.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	controls.offset_left = -720
	controls.offset_right = -22
	controls.offset_top = -50
	controls.offset_bottom = -18


func _build_modal() -> void:
	_modal = MarginContainer.new()
	_root.add_child(_modal)
	_modal.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var shade := ColorRect.new()
	shade.color = Color("#202720a8")
	_modal.add_child(shade)
	var center := CenterContainer.new()
	_modal.add_child(center)
	_sheet = PanelContainer.new()
	center.add_child(_sheet)
	_sheet.add_theme_stylebox_override("panel", _border(PAPER, GREEN, 29, 2))
	_form = VBoxContainer.new()
	_form.add_theme_constant_override("separation", 15)
	_sheet.add_child(_form)
	_modal.hide()


func _label(parent: Control, text: String, font_size: int, color: Color = INK, display: bool = false) -> Label:
	var label := Label.new()
	label.text = text
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	if display:
		label.add_theme_font_override("font", _display_font)
	parent.add_child(label)
	return label


func _button(parent: Container, text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.add_theme_font_size_override("font_size", 18)
	button.add_theme_color_override("font_color", PAPER)
	button.add_theme_color_override("font_pressed_color", PAPER)
	button.add_theme_color_override("font_focus_color", PAPER)
	button.add_theme_color_override("font_hover_color", PAPER)
	button.add_theme_stylebox_override("normal", _border(GREEN, GREEN, 9))
	button.add_theme_stylebox_override("hover", _border(Color("#4d6151"), GREEN, 9))
	button.add_theme_stylebox_override("pressed", _border(INK, GREEN, 9))
	var focus := _border(Color.TRANSPARENT, Color("#c7ab72"), 8, 2)
	focus.draw_center = false
	button.add_theme_stylebox_override("focus", focus)
	parent.add_child(button)
	button.pressed.connect(callback)
	return button


func _button_row() -> HBoxContainer:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_END
	row.add_theme_constant_override("separation", 8)
	_form.add_child(row)
	return row


func _receipt_line(grid: GridContainer, caption: String, value: String) -> void:
	_label(grid, caption, 19, GREEN).size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var figure := _label(grid, value, 21)
	figure.autowrap_mode = TextServer.AUTOWRAP_OFF
	figure.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func _rule(parent: Control) -> void:
	var line := ColorRect.new()
	line.color = RULE
	line.custom_minimum_size.y = 1
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(line)


func _border(fill: Color, ink: Color, padding: int, thickness: int = 1) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = ink
	style.set_border_width_all(thickness)
	for side in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
		style.set_content_margin(side, padding)
	return style
