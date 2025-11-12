extends Camera2D

# Zoom hastighet
@export var zoom_speed: float = 0.1
# Minsta och största zoom nivå
@export var min_zoom: float = 3.0
@export var max_zoom: float = 5.0
# Pan hastighet
@export var pan_speed: float = 0.5

# Musknappar
enum MouseButtons { LEFT = 1, MIDDLE = 2, RIGHT = 3 }

var is_panning: bool = false
var last_mouse_pos: Vector2

func _ready():
	# Sätt initial zoom
	zoom = Vector2(max_zoom, max_zoom)

func _input(event):
	# Hantera zoom med scrollhjul
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			# Zooma in
			zoom_camera(zoom_speed)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			# Zooma ut
			zoom_camera(-zoom_speed)
		elif event.button_index == MOUSE_BUTTON_MIDDLE:
			# Starta/stoppa panning med scrollhjulsklick
			if event.pressed:
				start_panning()
			else:
				stop_panning()
	
	# Hantera panning med musrörelse
	elif event is InputEventMouseMotion:
		if is_panning:
			pan_camera(event.relative)

func zoom_camera(zoom_delta: float):
	var new_zoom = zoom.x + zoom_delta
	# Begränsa zoom inom min och max värden
	new_zoom = clamp(new_zoom, min_zoom, max_zoom)
	zoom = Vector2(new_zoom, new_zoom)

func start_panning():
	is_panning = true
	last_mouse_pos = get_global_mouse_position()

func stop_panning():
	is_panning = false

func pan_camera(movement: Vector2):
	# Flytta kameran i motsatt riktning av musrörelsen
	position -= movement * pan_speed
