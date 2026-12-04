extends SceneTree
## Regressões dos pixels: godot --headless --path src --script res://tests/character_recolor_test.gd

var _failures := 0


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures += 1
		push_error(message)


func _initialize() -> void:
	for filename in CharacterRegions.REGIONS:
		var source := Image.new()
		var error := source.load_png_from_buffer(FileAccess.get_file_as_bytes("res://assets/player/" + filename))
		_check(error == OK, "Não foi possível ler " + filename)
		var skin := CharacterAppearance.recolor_image(source, filename, {"skin": 4})
		var hair := CharacterAppearance.recolor_image(source, filename, {"hair": 4})
		var shirt := CharacterAppearance.recolor_image(source, filename, {"shirt": 1})
		_check(CharacterAppearance.recolor_image(source, filename, {}).get_data() == source.get_data(), "Visual original deve preservar todos os pixels: " + filename)
		for y in source.get_height():
			for x in source.get_width():
				var original := source.get_pixel(x, y)
				if original.a == 0.0:
					continue
				# Pixels quentes incluem luzes e bordas da pele, não apenas o tom principal.
				if filename != "hurt.png" and original.a > 0.6 and original.r > 155.0 / 255.0 and original.r > original.g * 1.08 and original.r > original.b * 1.12:
					_check(skin.get_pixel(x, y) != original, "Pele antiga restante em %s (%d, %d)" % [filename, x, y])
				if y >= 34 and y < 61 and x >= 20 and x < 75 and original.a > 0.6 and original.g > 65.0 / 255.0 and original.g > original.r * 1.25 and original.g > original.b * 1.3:
					_check(shirt.get_pixel(x, y) != original, "Manga antiga restante em %s (%d, %d)" % [filename, x, y])
		for point in [Vector2i(80, 60), Vector2i(30, 90), Vector2i(85, 95)]:
			_check(skin.get_pixelv(point) == source.get_pixelv(point) and shirt.get_pixelv(point) == source.get_pixelv(point) and hair.get_pixelv(point) == source.get_pixelv(point), "Carteira deve manter a cor: " + filename)
		if filename == "looking_right.png":
			_check(hair.get_pixel(59, 31) == source.get_pixel(59, 31), "Cabelo não pode alterar a ponta do nariz")
			_check(skin.get_pixel(59, 31) != source.get_pixel(59, 31), "A sombra do nariz deve acompanhar a pele")
			for point in [Vector2i(58, 48), Vector2i(56, 68), Vector2i(55, 71)]:
				_check(shirt.get_pixelv(point) != source.get_pixelv(point), "Mangas, sombras e barra devem acompanhar a camisa")
	print("Recoloração: %d falha(s)" % _failures)
	quit(1 if _failures > 0 else 0)
