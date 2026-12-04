class_name CharacterAppearance
extends RefCounted
## Paletas compartilhadas pela prévia, batalha e lobby de rede.

const HAIR_NAMES = ["Original", "Preto", "Loiro", "Ruivo", "Azul"]
const HAIR_COLORS = [Color("918079"), Color("302c38"), Color("dfbd70"), Color("aa5036"), Color("426eb0")]
const SKIN_NAMES = ["Original", "Clara", "Morena", "Escura", "Retinta"]
const SKIN_COLORS = [Color("efbd9d"), Color("ffdac1"), Color("c48b66"), Color("915c40"), Color("603e31")]
const SHIRT_NAMES = ["Original", "Vermelha", "Azul", "Amarela", "Roxa"]
const SHIRT_COLORS = [Color("f1f3f2"), Color("db565a"), Color("548cdb"), Color("e5c45e"), Color("a578d0")]
const ACCESSORY_NAMES = ["Sem óculos", "Óculos de grau", "Óculos escuros"]
const KEYS = ["hair", "skin", "shirt", "accessory"]
static var _cache: Dictionary = {}


static func clean(data: Dictionary) -> Dictionary:
	var result := {}
	var counts := [HAIR_NAMES.size(), SKIN_NAMES.size(), SHIRT_NAMES.size(), ACCESSORY_NAMES.size()]
	for index in KEYS.size():
		var value: Variant = data.get(KEYS[index], 0)
		result[KEYS[index]] = clampi(int(value) if value is int or value is float else 0, 0, counts[index] - 1)
	return result


static func texture(source: Texture2D, data: Dictionary) -> Texture2D:
	var appearance := clean(data)
	var key := "%s:%s" % [source.resource_path, str(appearance)]
	if _cache.has(key):
		return _cache[key]
	if appearance.values() == [0, 0, 0, 0]:
		return source
	var image := source.get_image()
	image = recolor_image(image, source.resource_path.get_file(), appearance)
	var result := ImageTexture.create_from_image(image)
	_cache[key] = result
	return result


static func recolor_image(source: Image, filename: String, data: Dictionary) -> Image:
	var appearance := clean(data)
	var image := source.duplicate() as Image
	image.convert(Image.FORMAT_RGBA8)
	var regions := CharacterRegions.polygons(filename)
	for y in image.get_height():
		for x in image.get_width():
			var pixel := image.get_pixel(x, y)
			if pixel.a <= 0.0:
				continue
			var target := pixel
			var point := Vector2(x + 0.5, y + 0.5)
			var brightness := maxf(pixel.r, maxf(pixel.g, pixel.b))
			var spread := brightness - minf(pixel.r, minf(pixel.g, pixel.b))
			var hair := pixel.r > 0.2 and pixel.r < 0.66 and spread < 0.16 and pixel.r - pixel.g < 0.10 and pixel.r >= pixel.g * 0.97 and CharacterRegions.contains(regions.hair, point)
			var skin := pixel.r > 0.18 and pixel.r > pixel.g * 1.015 and pixel.r > pixel.b * 1.045 and not (pixel.r > 0.8 and spread < 0.1) and CharacterRegions.contains(regions.skin, point, 1.75)
			var sleeve := pixel.g > pixel.r * 1.12 and pixel.g > pixel.b * 1.14
			var fabric := spread < 0.24 or sleeve
			if hair:
				if appearance.hair > 0:
					target = HAIR_COLORS[appearance.hair] * (pixel.r / 0.57)
			elif skin:
				if appearance.skin > 0:
					target = SKIN_COLORS[appearance.skin] * (pixel.r / 0.94)
			elif brightness > 0.23 and fabric and CharacterRegions.contains(regions.shirt, point, 0.75):
				if appearance.shirt > 0:
					target = SHIRT_COLORS[appearance.shirt] * (brightness / (0.63 if sleeve else 0.95))
			target.a = pixel.a
			image.set_pixel(x, y, target)
	if appearance.accessory > 0:
		# A lente acompanha a posição do rosto em cada pose do sprite.
		var face := Vector2i(57, 24)
		if filename.begins_with("dizzy"):
			face = Vector2i(65, 28)
		elif filename == "hurt.png":
			face = Vector2i(58, 25)
		elif filename == "throw.png":
			face = Vector2i(65, 24)
		var frame := Color("242336")
		for dx in range(-6, 3):
			image.set_pixel(face.x + dx, face.y, frame)
		for dy in range(1, 4):
			for dx in range(-1, 3):
				if dx == -1 or dx == 2 or dy == 3 or appearance.accessory == 2:
					image.set_pixel(face.x + dx, face.y + dy, frame)
	return image
