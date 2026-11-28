extends RigidBody2D

# Checkpoints in world coordinates (same numbers the print below shows)
const CHECKPOINT_1 := Vector2(270, -115)
const CHECKPOINT_2 := Vector2(1265, -133) #Baseball bat room
const CHECKPOINT_3 := Vector2(2185, 384) # start of the hammer room

var respawn_point := Vector2.ZERO # set in _ready to wherever the ball is placed

var respawn := false



func _ready() -> void: #Function to initialize things for the begginnign
	contact_monitor = true
	max_contacts_reported = 2
	continuous_cd = RigidBody2D.CCD_MODE_CAST_SHAPE # stops the ball tunneling through the floor when it's moving fast
	body_entered.connect(_on_body_entered)
	respawn_point = global_position # start point = where the ball sits in the editor

func _on_body_entered(body: Node) -> void: #Is it touching an emey?
	if body.is_in_group("enemey"):
		respawn = true

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void: #Respawn when it's touching an eenemy
	if respawn:
		state.transform.origin = respawn_point
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0.0
		respawn = false
# Only ever moves the checkpoint forward, so going back left doesn't undo progress

func set_checkpoint(point: Vector2) -> void:
	if point.x > respawn_point.x:
		respawn_point = point

func _physics_process(_delta: float) -> void:

	var right := Vector2(10, 0)
	var left := Vector2(-10,0)
	var jump_height := Vector2(0,-400)

	if Input.is_action_pressed("ui_left"):
		apply_central_impulse(left)

	if Input.is_action_pressed("ui_right"):
		apply_central_impulse(right)

	if global_position.x > 260 && global_position.x < 1175:
		set_checkpoint(CHECKPOINT_1)
		jump_height = Vector2(0,-550)

	if global_position.x > 1190:
		set_checkpoint(CHECKPOINT_2)

	if global_position.x > 2000:
		set_checkpoint(CHECKPOINT_3)


	# Jump: only when touching something
	if Input.is_action_just_pressed("ui_accept") and get_contact_count() > 0:
		apply_central_impulse(jump_height)



	print("ball position ", global_position)
