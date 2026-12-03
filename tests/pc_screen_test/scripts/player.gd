extends CharacterBody3D
class_name Player

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

var MOUSE_SENS:float = 0.001

@onready var head: Node3D = $Head
@onready var shape_cast_3d: ShapeCast3D = $Head/Camera3D/ShapeCast3D
@export var pc_scene: StaticBody3D

var input_locked: bool = false

func _ready() -> void:
	add_to_group("player")
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 1.5
	
	if input_locked:
		velocity.x = 0.0
		velocity.z = 0.0
		move_and_slide()
		return
	
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if input_locked:
		return
	
	if event is InputEventMouseMotion:
		head.rotate_x(-event.relative.y * MOUSE_SENS)
		head.rotation.x = clamp(head.rotation.x, -PI/2, PI/2)
		
		rotate_y(-event.relative.x * MOUSE_SENS)
	
	if event is InputEventMouse:
		if Input.is_action_just_pressed("interact"):
			if shape_cast_3d.is_colliding():
				var collided = shape_cast_3d.get_collision_result()[0]["collider"]
				if collided is PCStatic:
					input_locked = true
					collided.toggle_use()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
