extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")

func _ready() -> void:
    _setup_input()
    _make_environment()
    _make_city_block()
    var player: CharacterBody3D = PLAYER_SCENE.instantiate()
    player.position = Vector3(0, 1.1, 7)
    add_child(player)

func _setup_input() -> void:
    _bind_key("move_forward", KEY_W)
    _bind_key("move_back", KEY_S)
    _bind_key("move_left", KEY_A)
    _bind_key("move_right", KEY_D)
    _bind_key("move_forward", KEY_UP)
    _bind_key("move_back", KEY_DOWN)
    _bind_key("move_left", KEY_LEFT)
    _bind_key("move_right", KEY_RIGHT)

func _bind_key(action: StringName, key: Key) -> void:
    if not InputMap.has_action(action):
        InputMap.add_action(action)
    var event := InputEventKey.new()
    event.physical_keycode = key
    InputMap.action_add_event(action, event)

func _make_environment() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_COLOR
    env.background_color = Color(0.012, 0.018, 0.03)
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.30, 0.36, 0.48)
    env.ambient_light_energy = 0.65
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -25, 0)
    sun.light_color = Color(0.55, 0.62, 0.78)
    sun.light_energy = 0.35
    add_child(sun)

func _make_city_block() -> void:
    _add_box("Street", Vector3(0, -0.2, 0), Vector3(44, 0.4, 44), Color(0.055, 0.065, 0.08))
    _add_box("Sidewalk_North", Vector3(0, 0.02, -10), Vector3(44, 0.3, 3), Color(0.18, 0.19, 0.20))
    _add_box("Sidewalk_South", Vector3(0, 0.02, 10), Vector3(44, 0.3, 3), Color(0.18, 0.19, 0.20))
    for i in range(5):
        var x := -18.0 + float(i) * 9.0
        _add_building(Vector3(x, 0, -19), Vector3(7, randf_range(9, 19), 7))
        _add_building(Vector3(x, 0, 19), Vector3(7, randf_range(8, 16), 7))
    _add_box("Road_Marking", Vector3(0, 0.012, 0), Vector3(0.18, 0.02, 30), Color(0.65, 0.58, 0.32))

func _add_building(origin: Vector3, dimensions: Vector3) -> void:
    var body := StaticBody3D.new()
    body.position = origin + Vector3(0, dimensions.y * 0.5, 0)
    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = dimensions
    mesh.mesh = box
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.075, 0.09, 0.13)
    material.roughness = 0.92
    mesh.material_override = material
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = dimensions
    collision.shape = shape
    body.add_child(collision)
    add_child(body)

func _add_box(label: String, origin: Vector3, dimensions: Vector3, tint: Color) -> void:
    var body := StaticBody3D.new()
    body.name = label
    body.position = origin
    var mesh := MeshInstance3D.new()
    var box := BoxMesh.new()
    box.size = dimensions
    mesh.mesh = box
    var material := StandardMaterial3D.new()
    material.albedo_color = tint
    material.roughness = 0.95
    mesh.material_override = material
    body.add_child(mesh)
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = dimensions
    collision.shape = shape
    body.add_child(collision)
    add_child(body)
