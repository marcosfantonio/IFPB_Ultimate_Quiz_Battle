class_name CharacterRegions
extends RefCounted
## Máscaras geométricas no espaço dos sprites (115 × 115).
## As fronteiras separam materiais, não cores: nariz nunca pertence ao cabelo.

const PROFILE_HAIR = [39, 14, 53, 13, 58, 18, 58, 20, 55, 20, 54, 24, 51, 25, 50, 27, 49, 26, 49, 24, 46, 24, 46, 29, 47, 30, 45, 33, 43, 32, 39, 28, 38, 19]
const IDLE_HAIR = [39, 14, 53, 13, 58, 18, 58, 20, 56, 20, 56, 24, 54, 25, 53, 27, 51, 27, 51, 30, 48, 33, 46, 34, 42, 32, 39, 28, 38, 19]
const FACE = [44, 19, 60, 19, 64, 31, 59, 37, 49, 38, 42, 35]
const TORSO = [31, 45, 38, 37, 44, 35, 50, 36, 57, 40, 61, 48, 65, 53, 59, 58, 58, 71, 54, 74, 52, 73, 53, 60, 50, 56, 30, 55]
const RESTING_ARM = [57, 56, 66, 51, 70, 51, 71, 56, 67, 62, 63, 64, 58, 61]
const REGIONS = {
	"idle_1.png": {"hair": IDLE_HAIR, "skin": [FACE, RESTING_ARM], "shirt": [TORSO]},
	"looking_right.png": {"hair": PROFILE_HAIR, "skin": [FACE, RESTING_ARM], "shirt": [TORSO]},
	"preparing_1.png": {"hair": PROFILE_HAIR, "skin": [FACE, [58, 56, 64, 52, 69, 43, 72, 38, 78, 36, 83, 38, 82, 44, 75, 49, 68, 59, 64, 63, 60, 62]], "shirt": [TORSO]},
	"preparing_2.png": {"hair": PROFILE_HAIR, "skin": [FACE, [55, 39, 62, 36, 67, 36, 70, 41, 64, 43, 60, 47, 56, 47], [58, 56, 64, 54, 70, 47, 73, 41, 77, 42, 79, 48, 77, 53, 69, 60, 62, 61]], "shirt": [TORSO]},
	"preparing_3.png": {"hair": PROFILE_HAIR, "skin": [[44, 19, 60, 19, 64, 31, 59, 35, 54, 35, 54, 39, 50, 44, 44, 39, 43, 33], [28, 40, 30, 31, 32, 25, 30, 24, 28, 21, 27, 19, 24, 22, 23, 26, 25, 28, 25, 32, 22, 42, 22, 46, 26, 48, 33, 47, 33, 41], [63, 49, 69, 51, 72, 55, 77, 57, 76, 62, 73, 64, 70, 61, 69, 59, 66, 57, 60, 55]], "shirt": [[32, 40, 43, 37, 50, 41, 54, 36, 59, 40, 62, 42, 67, 49, 64, 55, 59, 56, 58, 71, 54, 74, 52, 73, 53, 60, 50, 56, 33, 55, 33, 49, 30, 48, 31, 42]]},
	"throw.png": {"hair": [49, 15, 59, 14, 64, 17, 67, 21, 63, 20, 60, 20, 59, 24, 56, 25, 54, 25, 53, 29, 54, 31, 51, 35, 48, 31, 46, 28, 46, 20], "skin": [[53, 21, 68, 20, 68, 26, 69, 31, 67, 35, 63, 36, 57, 37, 52, 36, 51, 32], [69, 35, 78, 32, 85, 28, 89, 26, 92, 26, 94, 23, 95, 24, 95, 26, 98, 27, 97, 29, 94, 30, 95, 32, 92, 33, 87, 31, 79, 38, 69, 42], [30, 49, 35, 52, 37, 55, 29, 55, 29, 52]], "shirt": [[34, 46, 43, 36, 51, 35, 58, 35, 69, 34, 70, 42, 62, 48, 59, 50, 58, 72, 54, 74, 52, 73, 53, 60, 50, 56, 36, 55, 34, 52, 32, 51]]},
	"hurt.png": {"hair": [40, 17, 45, 14, 53, 13, 58, 15, 59, 20, 56, 21, 54, 21, 51, 24, 50, 29, 48, 30, 46, 29, 45, 26, 44, 26, 45, 32, 43, 33, 40, 29, 38, 23], "skin": [[44, 21, 60, 19, 65, 24, 65, 34, 59, 38, 49, 38, 43, 35], [58, 56, 63, 54, 66, 50, 67, 42, 68, 40, 70, 44, 71, 39, 74, 42, 76, 42, 78, 45, 77, 51, 73, 55, 69, 61, 65, 64, 62, 62], [30, 51, 34, 51, 36, 55, 29, 55]], "shirt": [[31, 49, 36, 40, 43, 36, 49, 37, 57, 39, 60, 42, 62, 49, 65, 54, 59, 58, 58, 71, 54, 74, 52, 73, 53, 60, 50, 56, 36, 55, 35, 52, 30, 51]]},
	"dizzy_1.png": {"hair": [53, 18, 58, 16, 65, 16, 70, 18, 73, 22, 73, 28, 70, 27, 67, 24, 61, 23, 60, 25, 56, 25, 55, 28, 52, 28, 51, 24], "skin": [[53, 24, 61, 23, 68, 25, 73, 28, 71, 34, 68, 39, 62, 42, 55, 40, 50, 37, 51, 29], [54, 58, 60, 58, 61, 77, 63, 81, 61, 85, 55, 88, 53, 87, 54, 83, 56, 79, 55, 72], [60, 54, 66, 55, 71, 58, 70, 61, 62, 60]], "shirt": [[34, 44, 40, 38, 47, 36, 52, 35, 57, 39, 59, 43, 60, 48, 62, 51, 61, 59, 54, 59, 53, 64, 51, 61, 50, 57, 33, 55]]},
	"dizzy_2.png": {"hair": [52, 19, 57, 16, 65, 15, 70, 17, 73, 21, 73, 27, 70, 26, 67, 24, 61, 23, 60, 25, 56, 25, 55, 29, 52, 30, 51, 25], "skin": [[53, 25, 61, 23, 68, 25, 73, 27, 73, 33, 71, 37, 66, 41, 60, 42, 54, 39, 50, 36, 51, 30], [54, 58, 60, 58, 61, 77, 63, 81, 61, 85, 55, 88, 53, 87, 54, 83, 56, 79, 55, 72], [60, 54, 66, 55, 71, 58, 70, 61, 62, 60]], "shirt": [[34, 44, 40, 38, 47, 36, 52, 35, 57, 39, 59, 43, 60, 48, 62, 51, 61, 59, 54, 59, 53, 64, 51, 61, 50, 57, 33, 55]]},
}


static func polygons(filename: String) -> Dictionary:
	var result := {"hair": [], "skin": [], "shirt": []}
	var regions: Dictionary = REGIONS.get(filename, {})
	for key in result:
		var shapes: Array = [regions.get(key, [])] if key == "hair" else regions.get(key, [])
		for coordinates in shapes:
			var polygon := PackedVector2Array()
			for index in range(0, coordinates.size(), 2):
				polygon.append(Vector2(coordinates[index], coordinates[index + 1]))
			result[key].append(polygon)
	# Pequenas áreas parcialmente encobertas pela cadeira e pelas mãos.
	if filename.begins_with("dizzy"):
		result.shirt.append(PackedVector2Array([Vector2(51, 59), Vector2(55, 59), Vector2(55, 71), Vector2(57, 73), Vector2(54, 75), Vector2(52, 73)]))
		result.shirt.append(PackedVector2Array([Vector2(58, 43), Vector2(61, 43), Vector2(62, 48), Vector2(58, 48)]))
	elif filename == "throw.png":
		result.shirt.append(PackedVector2Array([Vector2(66, 41), Vector2(70, 41), Vector2(70, 45), Vector2(66, 47)]))
		result.skin.append(PackedVector2Array([Vector2(33, 48), Vector2(36, 49), Vector2(40, 54), Vector2(35, 56), Vector2(32, 53)]))
	elif filename in ["idle_1.png", "looking_right.png", "preparing_1.png"]:
		result.skin.append(PackedVector2Array([Vector2(30, 52), Vector2(34, 52), Vector2(35, 56), Vector2(30, 56)]))
	elif filename == "preparing_3.png":
		result.skin.append(PackedVector2Array([Vector2(66, 57), Vector2(70, 57), Vector2(70, 62), Vector2(66, 62)]))
	return result


static func contains(polygons: Array, point: Vector2, edge_margin := 0.0) -> bool:
	for polygon in polygons:
		if Geometry2D.is_point_in_polygon(point, polygon):
			return true
		if edge_margin > 0.0:
			for index in polygon.size():
				var closest := Geometry2D.get_closest_point_to_segment(point, polygon[index], polygon[(index + 1) % polygon.size()])
				if point.distance_squared_to(closest) <= edge_margin * edge_margin:
					return true
	return false
