extends Node2D

const WALK_SPEED := 190.0
const DRIVE_SPEED := 340.0
const GROW_SECONDS := 6.0
const INTERACT_RANGE := 52.0
const TOMATO_PRICE := 4
const SEED_COST := 1
const NIGHTLY_BILL := 5
const MAP_SIZE := Vector2(2200, 1200)

enum PlotState { EMPTY, GROWING, READY }

var money := 18
var tomatoes := 0
var seeds := 6
var day := 1
var driving := false
var status := "A quiet morning on the farm. Plant the garden, then take the red truck into town."

var player: CharacterBody2D
var player_visual: Node2D
var truck: Node2D
var camera: Camera2D
var hud_day: Label
var hud_money: Label
var hud_goods: Label
var hud_status: Label
var hud_hint: Label
var fade: ColorRect

var plots: Array[Dictionary] = []
var interactables: Array[Dictionary] = []
var sleeping := false


func _ready() -> void:
	_build_world()
	_build_player()
	_build_hud()
	_refresh_hud()


func _physics_process(delta: float) -> void:
	if sleeping:
		return
	_grow_crops(delta)
	_move_actor()
	_update_hint()
	_refresh_hud()
	camera.global_position = player.global_position


func _unhandled_input(event: InputEvent) -> void:
	if sleeping:
		return
	if event.is_action_pressed("ui_accept") or _is_interact_key(event):
		_try_interact()
		get_viewport().set_input_as_handled()


func _is_interact_key(event: InputEvent) -> bool:
	return event is InputEventKey and event.pressed and not event.echo and (
		event.keycode == KEY_E or event.physical_keycode == KEY_E
	)


func _move_actor() -> void:
	var direction := Vector2.ZERO
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT) or Input.is_action_pressed("ui_left"):
		direction.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT) or Input.is_action_pressed("ui_right"):
		direction.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP) or Input.is_action_pressed("ui_up"):
		direction.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN) or Input.is_action_pressed("ui_down"):
		direction.y += 1.0
	direction = direction.normalized()

	var speed := DRIVE_SPEED if driving else WALK_SPEED
	player.velocity = direction * speed
	player.move_and_slide()
	player.global_position.x = clampf(player.global_position.x, 40.0, MAP_SIZE.x - 40.0)
	player.global_position.y = clampf(player.global_position.y, 40.0, MAP_SIZE.y - 40.0)

	if driving:
		truck.global_position = player.global_position
		if direction != Vector2.ZERO:
			truck.rotation = direction.angle()
			player_visual.rotation = direction.angle()
	else:
		player_visual.rotation = 0.0
		if direction != Vector2.ZERO:
			player_visual.scale.x = -1.0 if direction.x < 0.0 else 1.0


func _grow_crops(delta: float) -> void:
	for plot in plots:
		if plot.state != PlotState.GROWING:
			continue
		plot.timer += delta
		if plot.timer >= GROW_SECONDS:
			plot.state = PlotState.READY
			_paint_plot(plot)
		else:
			var sprout: ColorRect = plot.crop
			sprout.size = Vector2(10, 8 + 16 * (plot.timer / GROW_SECONDS))
			sprout.position = Vector2(19, 34 - sprout.size.y)


func _try_interact() -> void:
	var nearest := _nearest_interactable()
	if nearest.is_empty():
		status = "Nothing close enough to use. Walk up to a plot, the truck, Mae's Market, or your bed."
		_refresh_hud()
		return

	match nearest.kind:
		"plot":
			_use_plot(nearest.plot)
		"truck":
			_toggle_truck()
		"shop":
			_sell_tomatoes()
		"seed_stall":
			_buy_seeds()
		"bed":
			_sleep()
	_refresh_hud()


func _nearest_interactable() -> Dictionary:
	var best: Dictionary = {}
	var best_dist := INTERACT_RANGE
	for item in interactables:
		if driving and item.kind != "truck":
			continue
		if not driving and item.kind == "truck" and driving:
			continue
		var dist := player.global_position.distance_to(item.node.global_position)
		if dist < best_dist:
			best_dist = dist
			best = item
	if driving:
		return {"kind": "truck", "node": truck}
	return best


func _use_plot(plot: Dictionary) -> void:
	if driving:
		status = "Step out of the truck before you work the garden."
		return
	match plot.state:
		PlotState.EMPTY:
			if seeds <= 0:
				status = "You are out of seeds. Mae sells a packet at the market."
				return
			seeds -= 1
			plot.state = PlotState.GROWING
			plot.timer = 0.0
			_paint_plot(plot)
			status = "You set a tomato start in the warm soil."
		PlotState.GROWING:
			status = "Give it a minute. The tomatoes are still ripening."
		PlotState.READY:
			tomatoes += 1
			plot.state = PlotState.EMPTY
			plot.timer = 0.0
			_paint_plot(plot)
			status = "You picked a ripe tomato. The basket feels a little heavier."


func _toggle_truck() -> void:
	if driving:
		driving = false
		player.global_position = truck.global_position + Vector2(0, 46)
		player_visual.visible = true
		status = "You hop down from the old red truck."
	else:
		driving = true
		player.global_position = truck.global_position
		player_visual.visible = false
		status = "The truck rattles awake. Drive the dirt road into town."


func _sell_tomatoes() -> void:
	if tomatoes <= 0:
		status = "Mae smiles. \"Bring me tomatoes and I'll pay a fair price.\""
		return
	var earned := tomatoes * TOMATO_PRICE
	money += earned
	var noun := "tomato" if tomatoes == 1 else "tomatoes"
	status = "Mae buys %d %s for $%d. \"Come back tomorrow.\"" % [tomatoes, noun, earned]
	tomatoes = 0


func _buy_seeds() -> void:
	if money < SEED_COST:
		status = "A seed packet is $1. You need a little more cash."
		return
	money -= SEED_COST
	seeds += 3
	status = "You bought 3 tomato seeds."


func _sleep() -> void:
	if driving:
		return
	sleeping = true
	status = "You turn in. The farm settles for the night."
	_refresh_hud()
	var tween := create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.6)
	tween.tween_callback(_begin_new_day)
	tween.tween_property(fade, "color:a", 0.0, 0.6)
	tween.tween_callback(func() -> void: sleeping = false)


func _begin_new_day() -> void:
	day += 1
	money = max(money - NIGHTLY_BILL, 0)
	driving = false
	player_visual.visible = true
	player.global_position = Vector2(250, 430)
	truck.global_position = Vector2(390, 470)
	truck.rotation = 0.0
	camera.global_position = player.global_position
	camera.reset_smoothing()
	for plot in plots:
		if plot.state == PlotState.GROWING:
			plot.state = PlotState.READY
			_paint_plot(plot)
	if money <= 0:
		status = "Day %d. The bills took the last of your cash. Sell a harvest and the farm can breathe again." % day
	else:
		status = "Day %d. Overnight the farm paid $%d in bills. The garden is ready if you left it growing." % [day, NIGHTLY_BILL]
	_refresh_hud()


func _update_hint() -> void:
	if driving:
		hud_hint.text = "Driving  ·  WASD to steer  ·  E to step out"
		return
	var nearest := _nearest_interactable()
	if nearest.is_empty():
		hud_hint.text = "WASD to walk  ·  E to use"
		return
	match nearest.kind:
		"plot":
			match nearest.plot.state:
				PlotState.EMPTY:
					hud_hint.text = "E  Plant tomato  ·  seeds %d" % seeds
				PlotState.GROWING:
					hud_hint.text = "Tomatoes ripening..."
				PlotState.READY:
					hud_hint.text = "E  Harvest tomato"
		"truck":
			hud_hint.text = "E  Drive the red truck"
		"shop":
			hud_hint.text = "E  Sell tomatoes to Mae  ·  $%d each" % TOMATO_PRICE
		"seed_stall":
			hud_hint.text = "E  Buy 3 seeds for $1"
		"bed":
			hud_hint.text = "E  Sleep until morning"
		_:
			hud_hint.text = "WASD to walk  ·  E to use"


func _refresh_hud() -> void:
	hud_day.text = "Day %d" % day
	hud_money.text = "$%d" % money
	hud_goods.text = "Seeds %d   Tomatoes %d" % [seeds, tomatoes]
	hud_status.text = status


func _build_world() -> void:
	_add_rect(Vector2.ZERO, MAP_SIZE, Color("7fb069"))
	_add_rect(Vector2(0, 0), Vector2(MAP_SIZE.x, 220), Color("8ecae6"))
	_add_label(Vector2(74, 150), "Grandfather's farm  ·  a peaceful day", 20, Color("1d3557"))

	# Farm yard
	_add_rect(Vector2(80, 250), Vector2(620, 820), Color("d7b377"))
	_add_rect(Vector2(110, 280), Vector2(250, 170), Color("f4efe4"))
	_add_rect(Vector2(110, 250), Vector2(250, 40), Color("9b2226"))
	_add_label(Vector2(150, 330), "Farmhouse", 22, Color("3d2b1f"))
	_add_rect(Vector2(150, 380), Vector2(70, 40), Color("6d4c41"))
	_add_label(Vector2(158, 388), "Bed", 16, Color("f8f1e3"))

	# Garden
	_add_label(Vector2(120, 500), "Kitchen garden", 20, Color("3d2b1f"))
	var origin := Vector2(120, 540)
	for row in 2:
		for col in 3:
			_make_plot(origin + Vector2(col * 90, row * 90))

	# Road
	_add_rect(Vector2(700, 430), Vector2(980, 120), Color("8d6a4f"))
	_add_rect(Vector2(700, 478), Vector2(980, 18), Color("e9c46a"))
	_add_label(Vector2(980, 400), "Town road", 18, Color("3d2b1f"))

	# Town
	_add_rect(Vector2(1680, 250), Vector2(440, 820), Color("c9ada7"))
	_add_rect(Vector2(1720, 290), Vector2(360, 200), Color("f8f1e3"))
	_add_rect(Vector2(1720, 250), Vector2(360, 50), Color("bc4749"))
	_add_label(Vector2(1790, 262), "Mae's Market", 24, Color("fff8ee"))
	_add_label(Vector2(1760, 340), "Tomatoes  ·  seeds  ·  a kind word", 16, Color("3d2b1f"))
	_add_rect(Vector2(1760, 390), Vector2(120, 50), Color("6d4c41"))
	_add_label(Vector2(1774, 404), "Sell desk", 16, Color("f8f1e3"))
	_add_rect(Vector2(1920, 390), Vector2(120, 50), Color("386641"))
	_add_label(Vector2(1936, 404), "Seed stall", 16, Color("f8f1e3"))
	_add_rect(Vector2(1760, 560), Vector2(300, 180), Color("e9edc9"))
	_add_label(Vector2(1810, 630), "Town square", 22, Color("3d2b1f"))
	_add_label(Vector2(1788, 668), "Quiet, sunny, and in no hurry", 16, Color("3d2b1f"))

	truck = Node2D.new()
	truck.position = Vector2(390, 470)
	add_child(truck)
	var truck_body := ColorRect.new()
	truck_body.size = Vector2(92, 46)
	truck_body.position = Vector2(-46, -23)
	truck_body.color = Color("e63946")
	truck.add_child(truck_body)
	var cab := ColorRect.new()
	cab.size = Vector2(32, 32)
	cab.position = Vector2(10, -16)
	cab.color = Color("9b2226")
	truck.add_child(cab)
	var wheel_a := ColorRect.new()
	wheel_a.size = Vector2(14, 14)
	wheel_a.position = Vector2(-34, 16)
	wheel_a.color = Color("1d1d1d")
	truck.add_child(wheel_a)
	var wheel_b := ColorRect.new()
	wheel_b.size = Vector2(14, 14)
	wheel_b.position = Vector2(18, 16)
	wheel_b.color = Color("1d1d1d")
	truck.add_child(wheel_b)

	interactables.append({"kind": "truck", "node": truck})
	interactables.append({"kind": "shop", "node": _marker(Vector2(1820, 415))})
	interactables.append({"kind": "seed_stall", "node": _marker(Vector2(1980, 415))})
	interactables.append({"kind": "bed", "node": _marker(Vector2(185, 400))})


func _make_plot(pos: Vector2) -> void:
	var node := Node2D.new()
	node.position = pos
	add_child(node)
	var soil := ColorRect.new()
	soil.size = Vector2(70, 70)
	soil.color = Color("6f4e37")
	node.add_child(soil)
	var crop := ColorRect.new()
	crop.size = Vector2(10, 8)
	crop.position = Vector2(30, 40)
	crop.color = Color("2d6a4f")
	crop.visible = false
	node.add_child(crop)
	var plot := {
		"node": node,
		"soil": soil,
		"crop": crop,
		"state": PlotState.EMPTY,
		"timer": 0.0,
	}
	plots.append(plot)
	interactables.append({"kind": "plot", "node": node, "plot": plot})


func _paint_plot(plot: Dictionary) -> void:
	var crop: ColorRect = plot.crop
	var soil: ColorRect = plot.soil
	match plot.state:
		PlotState.EMPTY:
			crop.visible = false
			soil.color = Color("6f4e37")
		PlotState.GROWING:
			crop.visible = true
			crop.color = Color("40916c")
			crop.size = Vector2(10, 8)
			crop.position = Vector2(30, 40)
			soil.color = Color("5c4033")
		PlotState.READY:
			crop.visible = true
			crop.color = Color("e63946")
			crop.size = Vector2(22, 22)
			crop.position = Vector2(24, 24)
			soil.color = Color("5c4033")


func _build_player() -> void:
	player = CharacterBody2D.new()
	player.position = Vector2(250, 430)
	add_child(player)

	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(28, 28)
	shape.shape = rect
	player.add_child(shape)

	player_visual = Node2D.new()
	player.add_child(player_visual)
	var body := ColorRect.new()
	body.size = Vector2(30, 34)
	body.position = Vector2(-15, -8)
	body.color = Color("1d4e89")
	player_visual.add_child(body)
	var head := ColorRect.new()
	head.size = Vector2(20, 18)
	head.position = Vector2(-10, -26)
	head.color = Color("f1c27d")
	player_visual.add_child(head)
	var hat := ColorRect.new()
	hat.size = Vector2(28, 10)
	hat.position = Vector2(-14, -34)
	hat.color = Color("bc6c25")
	player_visual.add_child(hat)

	camera = Camera2D.new()
	camera.enabled = true
	camera.position_smoothing_enabled = true
	camera.limit_left = 0
	camera.limit_top = 0
	camera.limit_right = int(MAP_SIZE.x)
	camera.limit_bottom = int(MAP_SIZE.y)
	player.add_child(camera)

	# Soft map bounds
	for wall in [
		[Vector2(MAP_SIZE.x / 2.0, -10), Vector2(MAP_SIZE.x, 20)],
		[Vector2(MAP_SIZE.x / 2.0, MAP_SIZE.y + 10), Vector2(MAP_SIZE.x, 20)],
		[Vector2(-10, MAP_SIZE.y / 2.0), Vector2(20, MAP_SIZE.y)],
		[Vector2(MAP_SIZE.x + 10, MAP_SIZE.y / 2.0), Vector2(20, MAP_SIZE.y)],
	]:
		var body_wall := StaticBody2D.new()
		body_wall.position = wall[0]
		var wall_shape := CollisionShape2D.new()
		var wall_rect := RectangleShape2D.new()
		wall_rect.size = wall[1]
		wall_shape.shape = wall_rect
		body_wall.add_child(wall_shape)
		add_child(body_wall)


func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	var panel := ColorRect.new()
	panel.color = Color(0.12, 0.16, 0.14, 0.82)
	panel.size = Vector2(1280, 78)
	layer.add_child(panel)

	var title := _hud_label(layer, Vector2(24, 10), 18)
	title.text = "IRON AND ACRE"
	hud_day = _hud_label(layer, Vector2(190, 10), 20)
	hud_money = _hud_label(layer, Vector2(280, 10), 20)
	hud_goods = _hud_label(layer, Vector2(360, 10), 20)
	hud_hint = _hud_label(layer, Vector2(760, 12), 18)
	hud_status = _hud_label(layer, Vector2(24, 44), 16)
	hud_status.size = Vector2(1220, 28)

	fade = ColorRect.new()
	fade.color = Color(0.05, 0.07, 0.08, 0.0)
	fade.size = Vector2(4000, 4000)
	fade.position = Vector2(-1000, -1000)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(fade)


func _hud_label(layer: CanvasLayer, pos: Vector2, size: int) -> Label:
	var label := Label.new()
	label.position = pos
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", Color("f8f1e3"))
	layer.add_child(label)
	return label


func _add_rect(pos: Vector2, size: Vector2, color: Color) -> ColorRect:
	var rect := ColorRect.new()
	rect.position = pos
	rect.size = size
	rect.color = color
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(rect)
	return rect


func _add_label(pos: Vector2, text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.position = pos
	label.text = text
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	add_child(label)
	return label


func _marker(pos: Vector2) -> Node2D:
	var node := Node2D.new()
	node.position = pos
	add_child(node)
	return node
