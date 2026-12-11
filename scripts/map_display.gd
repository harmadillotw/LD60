extends Node2D

@export var map_sprite : Sprite2D
@export var start_sprite : Sprite2D
@export var end_zone : Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func load_map(texture : Texture2D, start_position: Vector2, endzone_position : Vector2) -> void:
	map_sprite.material.set("shader_parameter/outline_color",Global.contour_colour)
	map_sprite.texture = texture
	map_sprite.position = Vector2(map_sprite.texture.get_width()/2,map_sprite.texture.get_height()/2)
	start_sprite.position = start_position
	end_zone.position = endzone_position
