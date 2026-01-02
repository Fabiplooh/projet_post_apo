class_name Crop
extends Node2D

var cropData : CropData
var day_until_grown : int
var tile_map_cord : Vector2i

@onready var sprite : Sprite2D = $Sprite

func set_crop (data : CropData, tilesCord : Vector2i) : 
	cropData = data
	tile_map_cord = tilesCord
