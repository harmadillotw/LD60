extends Node2D

@export var maps : Dictionary[String,Texture2D] 
@export var color_height : Array[Color]
@export var map_configs : Array[MapConfig]

@export var level_select : OptionButton
@export var loading_panel : Panel

@export var map_display : Node2D

var current_map : int
var tg 
var width = 1920
var height  = 1080

var thread :Thread
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loading_panel.visible = false
	#create array of height colours
	for x in 22:
		color_height.append(  Color.html(Global.color_height[x]))
	Global.current_map = 0
	#Create the list of hand made map
	create_map_list()
	map_display.load_map(Global.map_configs[0].display_map,  Global.map_configs[0].start_loction, Global.map_configs[0].destination_location)
	#map_display.map_sprite.texture
	tg = get_node("TerrainGenerator")
	current_map = 0
	
	var map : Texture2D  = Global.map_configs[Global.current_map].map_texture
	#var map : Texture2D  = maps.get("map1")
	#Global.current_display_map = maps.get("map1")
	Global.current_height_map = map.get_image()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_generate_button_pressed() -> void:
	tg.generate_height_map()


func _on_start_button_pressed() -> void:
	loading_panel.visible = true
	loading_panel.show()
	thread= Thread.new()
	thread.start(_prepare_next_level)
	
func _prepare_next_level():
	Global.generated_level = false
	Global.current_map = level_select.selected
	#create_display_map(Global.map_configs[Global.current_map].map_texture.get_image())
	Global.current_display_map = Global.map_configs[Global.current_map].display_map
	call_deferred("_start_next_level")
func _start_next_level():
	get_tree().change_scene_to_file("res://scenes/map.tscn")

func _exit_tree():
	if thread:
		thread.wait_to_finish()

func process_display_map(height_map : Image) -> Image:
	var image : Image = Image.create_empty(width,height, false,Image.FORMAT_RGB8)
	var buffer:= PackedByteArray()
	buffer.resize(width * height * 3)
	buffer = image.get_data()
	print(str(width) + "," + str(height))
	print(str(image.get_width()) + "," + str(image.get_height()))
	for y in width:
		for x in height:		
			var grayscale_value = 1
			buffer.append(grayscale_value) # Red
			buffer.append(grayscale_value) # Green
			buffer.append(grayscale_value) # Blue
	for y in image.get_width():
		for x in image.get_height():
			var height_value = snapped(height_map.get_pixel(y,x).r8,10)			
			#print("MAP:" + str(height_map.get_pixel(y,x).r8) + "," + str(height_value))
			var color = height_to_color(height_value)
	#		var test = image.get_pixel(x,y)
	#		print(str(test.r8))
			image.set_pixel(y,x,Color.from_rgba8(height_value,height_value,height_value))
	return image
	
func create_display_map(height_map : Image) -> Texture2D:
	Global.current_height_map = height_map
	#if Global.generated_level:
	#	Global.current_height_map = Global.current_gen_map
	#else:
	#	Global.current_height_map = Global.map_configs[Global.current_map].map_texture.get_image()
	#var image := Image.new()
	
	var image : Image = Image.create_empty(width,height, false,Image.FORMAT_RGB8)
	print(str(image.get_width()) + "," + str(image.get_height()))
	var buffer:= PackedByteArray()
	buffer.resize(width * height * 3)
	buffer = image.get_data()
	for y in width:
		for x in height:		
			var grayscale_value = 1
			buffer.append(grayscale_value) # Red
			buffer.append(grayscale_value) # Green
			buffer.append(grayscale_value) # Blue
	#image.set_data(width,height,false,Image.FORMAT_RGB8, buffer)
	print(str(image.get_width()) + "," + str(image.get_height()))
	for y in image.get_width():
		for x in image.get_height():
			var height_value = height_map.get_pixel(y,x).r8
			var color = height_to_color(height_value)
	#		var test = image.get_pixel(x,y)
	#		print(str(test.r8))
			image.set_pixel(y,x,color)
	Global.current_display_map = ImageTexture.create_from_image(image)
	return Global.current_display_map
	
func height_to_color(height : float) -> Color:
	#for i in range (23,-1,-1):
	for i in Global.color_height.size() -1 :
		if (height * Global.HEIGHT_SCALE) < (i * Global.CONTOUR_GAP):
			#print(str(i * Global.HEIGHT_SCALE))
			return color_height[i] 
	#print("H:"+ str(height))		
	return color_height[0] 
	
func create_map_list() -> void:
	var map_config = MapConfig.new()
	#map_config.map_texture =
	#map_config.start_loction = Vector2(0,0)
	#map_config.destination_location = Vector2(0,0)
	#map_config.wind_direction =
	#map_config.wind_speed =
	#map_config.start_height = 
	
	map_config.map_texture = load("res://images/map1.png")
	map_config.start_loction = Vector2(1172,981)
	map_config.destination_location = Vector2(296,143)
	map_config.wind_direction = -45
	map_config.wind_speed =5
	map_config.start_height = 200
	map_config.display_map = load("res://images/map1_display.png")
	#map_config.display_map = create_display_map(map_config.map_texture.get_image())	
	#map_config.display_map.get_image().save_png("res://map1_display.png")
	Global.map_configs.append(map_config)
	
	map_config = MapConfig.new()
	map_config.map_texture = load("res://images/map2.png")
	map_config.start_loction = Vector2(1605,730)
	map_config.destination_location = Vector2(873,597)
	map_config.wind_direction = -45
	map_config.wind_speed =10
	map_config.start_height = 100
	var temp_map : Image = process_display_map(map_config.map_texture.get_image())
	temp_map.save_png("res://map2_test.png")
	map_config.display_map = load("res://images/map2_display.png")
	#map_config.display_map = create_display_map(temp_map)
	#map_config.display_map = create_display_map(map_config.map_texture.get_image())
	map_config.display_map.get_image().save_png("res://map2_display.png")
	Global.map_configs.append(map_config)
	
	map_config = MapConfig.new()
	map_config.map_texture = load("res://images/map3.png")
	map_config.start_loction = Vector2(1295,592)
	map_config.destination_location = Vector2(138,152)
	map_config.wind_direction = 90
	map_config.wind_speed =25
	map_config.start_height = 100
	map_config.display_map = load("res://images/map3_display.png")
	#map_config.display_map = create_display_map(map_config.map_texture.get_image())
	#map_config.display_map.get_image().save_png("res://map3_display.png")
	Global.map_configs.append(map_config)
	pass


func _on_gen_start_button_pressed() -> void:
	Global.generated_level = true
	
	Global.gen_map_config = MapConfig.new()
	Global.gen_map_config.map_texture = ImageTexture.create_from_image(Global.current_gen_map)
	Global.gen_map_config.start_loction = Vector2(1172,981)
	Global.gen_map_config.destination_location = Vector2(296,143)
	Global.gen_map_config.wind_direction = -45
	Global.gen_map_config.wind_speed =5
	Global.gen_map_config.start_height = Global.current_gen_map.get_pixel(1172,981).r8 + 100
	Global.current_map = level_select.selected
	Global.current_height_map = Global.gen_map_config.map_texture.get_image()
	create_display_map(Global.current_height_map)
	get_tree().change_scene_to_file("res://scenes/map.tscn")


func _on_option_button_item_selected(index: int) -> void:
	current_map = index
	Global.current_map = index
	map_display.load_map(Global.map_configs[index].display_map,  Global.map_configs[index].start_loction, Global.map_configs[index].destination_location)


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/options.tscn")


func _on_button_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/splash.tscn")


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
