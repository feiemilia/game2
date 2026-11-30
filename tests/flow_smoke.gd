extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var game = load("res://scripts/game.gd").new()
	root.add_child(game)
	await process_frame
	_check(game.screen == "title", "title screen starts")

	game._start_stage(1)
	_check(game.screen == "play" and game.stage == 1, "level one starts")
	game._step_move(75.0)
	game._step_move(75.0)
	_check(game.x == 240.0 and game.score == 10, "tap movement collects a star fruit")
	game.x = 825.0
	game._open_quiz()
	_check(game.question_open, "level one prompt opens")
	game.allocation = [100, 0, 0]
	game._check_allocation()
	_check(game.interaction_phase == "allocate" and not game.keys[0], "level one blocks a plan that misses the savings goal")
	game.allocation = [20, 60, 20]
	game._check_allocation()
	_check(game.interaction_phase == "reason" and game.stage_score == 50, "valid budget opens reason step and awards planning points")
	game._answer(1)
	_check(game.wrong and game.question_open and not game.keys[0], "wrong reason does not grant the key")
	game._answer(0)
	_check(game.screen == "key1" and game.keys[0], "correct reason grants first key")
	_check(game.score == 80 and game.stage_score == 80 and game.stage_scores[0] == 80, "wrong guess reduces reason score but allows recovery")

	game._start_stage(2)
	_check(game.screen == "play" and game.stage == 2, "level two starts")
	game.x = 1640.0
	game._open_quiz()
	game.allocation = [100, 0, 0]
	game._check_allocation()
	_check(game.interaction_phase == "allocate" and not game.keys[1], "level two rejects concentrated resources")
	game.allocation = [80, 20, 0]
	game._check_allocation()
	_check(game.interaction_phase == "allocate", "level two enforces the concentration limit")
	game.allocation = [40, 40, 20]
	game._check_allocation()
	_check(game.interaction_phase == "reason", "diversified orchard opens the explanation step")
	game._answer(0)
	_check(game.screen == "results" and game.keys[1], "correct risk explanation grants second key and results")
	_check(game.score == 180 and game.stage_score == 100 and game.stage_scores[1] == 100, "final score includes both level results")
	print("FLOW TESTS PASSED: title, movement, star fruit, allocation targets, hint/reason penalty, keys, both levels, results")
	quit()

func _check(condition: bool, label: String) -> void:
	if not condition:
		push_error("FAILED: " + label)
		quit(1)
