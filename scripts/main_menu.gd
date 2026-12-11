extends Node2D
@export var sprite : Sprite2D

@export var blimp :CharacterBody2D

const pre_main_menu = preload("res://scenes/start_scene.tscn")
var phase : int
var timer : float
var timer_max : float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	phase = 0
	timer = 0.0
	timer_max =10.0
	blimp.increase_speed()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	if timer > timer_max:
		phase +=1
		match phase:
			1:
				blimp.left_rudder()
				timer_max = 2.0
				#sprite.texture = load("res://images/map2_display.png")
			2:
				blimp.stop_rudder()
				blimp.increase_speed()
				timer_max =5.0
				#sprite.texture = load("res://images/map3_display.png")
			3:
				timer_max =10.0
				sprite.texture = load("res://images/map2_display.png")
			4:
				blimp.right_rudder()
				timer_max = 8.0
			5:
				blimp.stop_rudder()
				blimp.increase_speed()
			6:
				sprite.texture = load("res://images/map3_display.png")
				timer_max = 8.0
			7:
				blimp.decrease_speed()
				timer_max = 2.0
			8:
				blimp.left_rudder()	
				blimp.decrease_speed()
				timer_max = 6.0
			9:
				sprite.texture = load("res://images/map1_display.png")
				blimp.position = Vector2(376.0,334.0)
				blimp.stop_rudder()
				timer_max =10.0
				phase=0
		timer = 0


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_packed(pre_main_menu)


func _on_options_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/options.tscn")
