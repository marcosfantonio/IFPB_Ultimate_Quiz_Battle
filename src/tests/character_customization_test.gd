extends SceneTree
## Execute: godot --headless --path src --script res://tests/character_customization_test.gd

var _failures := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)


func _run() -> void:
	var battle = load("res://main.tscn").instantiate()
	root.add_child(battle)
	await process_frame
	battle._on_local_battle_requested()
	battle._on_local_setup_continue()
	battle._on_customize_local("Ana", "Equipe A", "Bia", "Equipe B")
	var screen: CharacterCustomizationScreen = battle._customization_screen
	_check(screen.visible and screen._cards.get_child_count() == 2, "Local deve exibir dois personagens")
	var stage := screen._cards.get_child(0).get_child(0).get_child(2)
	var arrows: Array[Button] = []
	for child in stage.get_children():
		if child is Button:
			arrows.append(child)
	_check(arrows.size() == 8, "Cada personagem precisa de oito setas")
	for index in range(1, arrows.size(), 2):
		arrows[index].pressed.emit()
	_check(screen._choices[0] == {"hair": 1, "skin": 1, "shirt": 1, "accessory": 1}, "As setas devem mudar cada opção independentemente")
	_check(screen._choices[1] == CharacterAppearance.clean({}), "As escolhas do segundo jogador devem ser independentes")
	arrows[0].pressed.emit()
	arrows[0].pressed.emit()
	_check(screen._choices[0].hair == 4, "Seta anterior deve circular entre as opções")
	var saved: Array = screen._choices.duplicate(true)
	battle._on_customization_back()
	_check(battle._battle_setup_screen.visible, "Voltar deve retornar ao cadastro local")
	battle._on_customize_host("Ana", "Equipe A")
	_check(screen._cards.get_child_count() == 1, "Host deve exibir um personagem")
	battle._on_customization_back()
	battle._on_customize_join("127.0.0.1", "Bia", "Equipe B")
	_check(screen._cards.get_child_count() == 1, "Cliente deve exibir um personagem")
	battle._on_customization_back()
	_check(battle._lan_server_screen.visible, "Voltar deve restaurar o cadastro online")
	for source in [GameAssets.TEX_STUDENT_IDLE, GameAssets.TEX_STUDENT_ALT, GameAssets.TEX_STUDENT_HURT, GameAssets.TEX_STUDENT_DIZZY_1, GameAssets.TEX_STUDENT_DIZZY_2, GameAssets.TEX_STUDENT_PREPARING_1, GameAssets.TEX_STUDENT_PREPARING_2, GameAssets.TEX_STUDENT_PREPARING_3, GameAssets.TEX_STUDENT_THROW]:
		var customized := CharacterAppearance.texture(source, saved[0])
		_check(customized.get_size() == source.get_size(), "Personalização deve preservar as dimensões da pose")
		_check(customized != source, "Personalização deve gerar uma textura para a pose")
		if DisplayServer.get_name() != "headless":
			_check(customized.get_image().get_data() != source.get_image().get_data(), "Personalização deve alterar os pixels da pose")
	_check(CharacterAppearance.clean({"hair": 900, "skin": -2, "shirt": "inválido"}) == {"hair": 4, "skin": 0, "shirt": 0, "accessory": 0}, "Dados de rede devem ser validados")
	var network = battle._lan_network
	network.local_appearance = saved[0]
	_check(network.host("Teste", "Ana", "Equipe A", 29841) == OK, "Servidor de teste deve abrir")
	_check(network.lobby_players[1].appearance == saved[0], "Lobby deve preservar a aparência do host")
	network.lobby_players[1].role = 0
	network.lobby_players[1].ready = true
	network.lobby_players[2] = {"name": "Bia", "team": "Equipe B", "role": 2, "ready": true, "appearance": saved[1]}
	var received: Array = []
	network.match_started.connect(func(payload: Array) -> void: received.append(payload))
	network._start_if_ready()
	_check(received.size() == 1 and received[0].slice(4) == saved, "Início da partida deve transmitir os dois visuais")
	network.close()
	battle._appearances = saved
	battle._local_setup_active = true
	battle._on_battle_setup_started("Ana", "Equipe A", "Bia", "Equipe B")
	_check(battle._hud.get_panel(1)._appearance == saved[0], "A batalha deve receber o visual escolhido")
	print("Personalização: %d falha(s)" % _failures)
	battle.queue_free()
	await process_frame
	CharacterAppearance._cache.clear()
	quit(1 if _failures > 0 else 0)
