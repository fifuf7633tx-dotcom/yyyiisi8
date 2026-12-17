extends CharacterBody3D

const SPEED := 6.0
const JUMP_VELOCITY := 5.5
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
    if not is_on_floor():
        velocity.y -= gravity * delta

    var input_dir := Vector2.ZERO
    if Input.is_key_pressed(KEY_A) or Input.is_action_pressed("move_left"):
        input_dir.x -= 1.0
    if Input.is_key_pressed(KEY_D) or Input.is_action_pressed("move_right"):
        input_dir.x += 1.0
    if Input.is_key_pressed(KEY_W) or Input.is_action_pressed("move_forward"):
        input_dir.y -= 1.0
    if Input.is_key_pressed(KEY_S) or Input.is_action_pressed("move_back"):
        input_dir.y += 1.0

    var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
    velocity.x = direction.x * SPEED
    velocity.z = direction.z * SPEED

    if (Input.is_key_pressed(KEY_SPACE) or Input.is_action_just_pressed("jump")) and is_on_floor():
        velocity.y = JUMP_VELOCITY

    move_and_slide()
