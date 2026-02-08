extends CanvasLayer

signal scene_loaded

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var texture_rect: TextureRect = $TextureRect
@onready var node_2d: CanvasLayer = $"."
@onready var label: Label = $Label
@onready var timer: Timer = $Timer
@onready var timer_2: Timer = $Timer2
@onready var color_rect: ColorRect = $ColorRect
@onready var animation_player: AnimationPlayer = $ColorRect/AnimationPlayer

var dots_count: int = 0
var scene_path: String = "res://Hackaton-main/Scenes/underworld.tscn"
var loading_status: int = 0
var scene_ready_to_load = false
var loaded_scene: PackedScene
var artificial_delay_timer: Timer

func _ready() -> void:
	hide()
	set_process(false)
	
	timer.timeout.connect(_on_dots_timer_timeout)
	
	artificial_delay_timer = Timer.new()
	artificial_delay_timer.wait_time = 7.0
	artificial_delay_timer.one_shot = true
	artificial_delay_timer.timeout.connect(_on_artificial_delay_timer_timeout)
	add_child(artificial_delay_timer)

func _process(delta: float) -> void:
	loading_status = ResourceLoader.load_threaded_get_status(scene_path)
	match loading_status:
		ResourceLoader.THREAD_LOAD_LOADED:
			_on_scene_loaded()
		ResourceLoader.THREAD_LOAD_FAILED:
			push_error("Scene failed to load!")

func start_loading(path:String) ->void:
	show()
	set_process(true)
	timer.start()
	label.text = "Loading"
	
	ResourceLoader.load_threaded_request(scene_path)
	artificial_delay_timer.start()

func _on_dots_timer_timeout() -> void:
	dots_count = (dots_count + 1) % 4
	var dots = ""
	match dots_count:
		0:
			dots = ""
		1: 
			dots = "."
		2:
			dots = ".."
		3:
			dots = "..."
	label.text = "Loading" + dots

func _on_scene_loaded() -> void:
	loaded_scene = ResourceLoader.load_threaded_get(scene_path)
	scene_ready_to_load = true
	if artificial_delay_timer.time_left > 0:
		return
	animation_player.play("fade")
	timer_2.start()
	await get_node("Timer2").timeout
	_change_scene()

func _on_artificial_delay_timer_timeout() -> void:
	if scene_ready_to_load:
		animation_player.play("fade")
		timer_2.start()
		await get_node("Timer2").timeout
		_change_scene()

func _change_scene() -> void:
	set_process(false)
	timer.stop()
	artificial_delay_timer.stop()
	
	var current_scene = get_tree().current_scene
	var scene_instance = loaded_scene.instantiate()
	get_tree().root.add_child(scene_instance)
	get_tree().current_scene = scene_instance
	
	current_scene.queue_free()
	texture_rect.visible = false
	label.visible = false
	sprite_2d.visible = false
	#hide()
	
	scene_path = ""
	scene_ready_to_load = false
	loaded_scene = null
	scene_loaded.emit()
	
	timer_2.start()
	await get_node("Timer2").timeout
	animation_player.stop(true)
