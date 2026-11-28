extends RigidBody2D

@export var start_position: Vector2 = Vector2(1029, -76)
@export var speed: float = 100.0
@onready var timer: Timer = $Timer

var direction := -1
var base_y := 0.0 # height it stays at, taken from where it's placed in the editor

func _ready() -> void:
	gravity_scale = 0
	lock_rotation = true
	base_y = global_position.y

	#global_position = start_position
	timer.timeout.connect(_on_timer_timeout)
	timer.start()


func _physics_process(_delta: float) -> void:
	# Move at a steady speed; direction is 1 (right) or -1 (left)
	linear_velocity = Vector2(speed * direction, 0)
	print("hand mob", global_position) #ya never know
	global_position.y = base_y #Makes sure it's level

func _on_timer_timeout():
	direction *= -1
