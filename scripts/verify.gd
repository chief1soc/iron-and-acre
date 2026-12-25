extends SceneTree

func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game: Node = packed.instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	await _shot("res://verify_start.png")

	# Plant and harvest the first plot.
	var plot: Dictionary = game.plots[0]
	game.player.global_position = plot.node.global_position + Vector2(35, 35)
	game._use_plot(plot)
	if plot.state != game.PlotState.GROWING:
		push_error("Plant failed")
		quit(1)
		return

	plot.timer = game.GROW_SECONDS
	game._grow_crops(0.0)
	if plot.state != game.PlotState.READY:
		push_error("Grow failed")
		quit(1)
		return

	game._use_plot(plot)
	game._refresh_hud()
	if game.tomatoes != 1:
		push_error("Harvest failed")
		quit(1)
		return
	await _shot("res://verify_harvest.png")

	# Drive to town and sell.
	game.player.global_position = game.truck.global_position
	game._toggle_truck()
	if not game.driving:
		push_error("Enter truck failed")
		quit(1)
		return
	game.player.global_position = Vector2(1820, 415)
	game.truck.global_position = game.player.global_position
	game.camera.global_position = game.player.global_position
	game.camera.reset_smoothing()
	game._toggle_truck()
	game.player.global_position = Vector2(1820, 415)
	game.camera.global_position = game.player.global_position
	game.camera.reset_smoothing()
	game._sell_tomatoes()
	game._refresh_hud()
	if game.tomatoes != 0 or game.money != 22:
		push_error("Sell failed: tomatoes=%s money=%s" % [game.tomatoes, game.money])
		quit(1)
		return
	await _shot("res://verify_town.png")

	# Sleep advances the day and charges the bill.
	game.player.global_position = Vector2(185, 400)
	game._begin_new_day()
	game.camera.global_position = game.player.global_position
	game.camera.reset_smoothing()
	if game.day != 2 or game.money != 17:
		push_error("Sleep failed: day=%s money=%s" % [game.day, game.money])
		quit(1)
		return
	await _shot("res://verify_morning.png")

	print("VERIFY_OK day=%d money=%d seeds=%d" % [game.day, game.money, game.seeds])
	quit(0)


func _shot(path: String) -> void:
	for _i in 8:
		await process_frame
	var image := root.get_viewport().get_texture().get_image()
	if image:
		image.save_png(path)
		print("saved ", path)
	else:
		print("no image for ", path)
