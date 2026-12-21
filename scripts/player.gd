extends CharacterBody3D

@export var move_speed: float = 5.0
@export var gravity: float = 18.0

func _physics_process(delta: float) -> void:
    var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    var direction := Vector3(input.x, 0.0, input.y)
    if direction.length() > 1.0:
        direction = direction.normalized()

    if not is_on_floor():
        velocity.y -= gravity * delta
    else:
        velocity.y = 0.0

    velocity.x = direction.x * move_speed
    velocity.z = direction.z * move_speed
    move_and_slide()
