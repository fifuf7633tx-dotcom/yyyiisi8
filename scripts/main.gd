extends Node3D

var score := 0
var score_label: Label
var message_label: Label
var player: CharacterBody3D
var collected := 0

func _ready() -> void:
    _make_world()
    _make_player()
    _make_collectibles()
    _make_ui()

func _make_world() -> void:
    var world_env := WorldEnvironment.new()
    var env := Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.72, 0.78, 0.88)
    env.ambient_light_energy = 0.8
    world_env.environment = env
    add_child(world_env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -28, 0)
    sun.light_energy = 1.25
    add_child(sun)

    var ground := StaticBody3D.new()
    ground.name = "Ground"
    var mesh := MeshInstance3D.new()
    var plane := PlaneMesh.new()
    plane.size = Vector2(80, 80)
    mesh.mesh = plane
    var mat := StandardMaterial3D.new()
    mat.albedo_color = Color(0.25, 0.48, 0.24)
    mat.roughness = 1.0
    mesh.material_override = mat
    ground.add_child(mesh)
    var shape_node := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(80, 0.3, 80)
    shape_node.shape = shape
    shape_node.position.y = -0.15
    ground.add_child(shape_node)
    add_child(ground)

    # Simple village-style buildings made from primitive meshes.
    for i in range(8):
        var building := MeshInstance3D.new()
        var box := BoxMesh.new()
        box.size = Vector3(3.5, randf_range(2.5, 4.5), 3.5)
        building.mesh = box
        var bm := StandardMaterial3D.new()
        bm.albedo_color = [Color("#d8b47a"), Color("#c98254"), Color("#e0d3b6")][i % 3]
        building.material_override = bm
        building.position = Vector3(-17 + (i % 4) * 11, box.size.y / 2.0, -13 - int(i / 4) * 17)
        add_child(building)

func _make_player() -> void:
    player = CharacterBody3D.new()
    player.name = "Hero"
    player.position = Vector3(0, 1.1, 5)
    player.set_script(load("res://scripts/player.gd"))
    add_child(player)

    var body := MeshInstance3D.new()
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.48
    capsule.height = 1.8
    body.mesh = capsule
    var skin := StandardMaterial3D.new()
    skin.albedo_color = Color("#26384b")
    body.material_override = skin
    body.position.y = 0.9
    player.add_child(body)

    var head := MeshInstance3D.new()
    var sphere := SphereMesh.new()
    sphere.radius = 0.34
    sphere.height = 0.68
    head.mesh = sphere
    var face := StandardMaterial3D.new()
    face.albedo_color = Color("#bd805e")
    head.material_override = face
    head.position.y = 1.95
    player.add_child(head)

    var turban := MeshInstance3D.new()
    var turban_mesh := SphereMesh.new()
    turban_mesh.radius = 0.38
    turban_mesh.height = 0.32
    turban.mesh = turban_mesh
    var turban_mat := StandardMaterial3D.new()
    turban_mat.albedo_color = Color("#b52e36")
    turban.material_override = turban_mat
    turban.position.y = 2.22
    player.add_child(turban)

    var collision := CollisionShape3D.new()
    var capsule_shape := CapsuleShape3D.new()
    capsule_shape.radius = 0.45
    capsule_shape.height = 1.8
    collision.shape = capsule_shape
    collision.position.y = 0.9
    player.add_child(collision)

    var camera := Camera3D.new()
    camera.name = "FollowCamera"
    camera.position = Vector3(0, 5.0, 8.5)
    camera.rotation_degrees = Vector3(-22, 0, 0)
    camera.current = true
    player.add_child(camera)

func _make_collectibles() -> void:
    for i in range(12):
        var coin := Area3D.new()
        coin.position = Vector3(-12 + (i % 4) * 8, 1.0, -10 + int(i / 4) * 9)
        coin.set_script(load("res://scripts/coin.gd"))
        coin.collected.connect(_on_coin_collected)
        var mesh := MeshInstance3D.new()
        var cylinder := CylinderMesh.new()
        cylinder.top_radius = 0.38
        cylinder.bottom_radius = 0.38
        cylinder.height = 0.12
        mesh.mesh = cylinder
        var gold := StandardMaterial3D.new()
        gold.albedo_color = Color("#ffd447")
        gold.metallic = 0.65
        mesh.material_override = gold
        coin.add_child(mesh)
        var collision := CollisionShape3D.new()
        var sphere := SphereShape3D.new()
        sphere.radius = 0.7
        collision.shape = sphere
        coin.add_child(collision)
        add_child(coin)

func _make_ui() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    var panel := PanelContainer.new()
    panel.position = Vector2(18, 16)
    panel.custom_minimum_size = Vector2(250, 76)
    layer.add_child(panel)
    var vbox := VBoxContainer.new()
    panel.add_child(vbox)
    score_label = Label.new()
    score_label.text = "COINS: 0"
    score_label.add_theme_font_size_override("font_size", 24)
    vbox.add_child(score_label)
    message_label = Label.new()
    message_label.text = "Explore the village and collect coins!"
    vbox.add_child(message_label)

    var controls := GridContainer.new()
    controls.columns = 3
    controls.position = Vector2(24, 500)
    controls.add_theme_constant_override("h_separation", 8)
    controls.add_theme_constant_override("v_separation", 8)
    layer.add_child(controls)
    _add_control_button(controls, "", "")
    _add_control_button(controls, "UP", "move_forward")
    _add_control_button(controls, "", "")
    _add_control_button(controls, "LEFT", "move_left")
    _add_control_button(controls, "DOWN", "move_back")
    _add_control_button(controls, "RIGHT", "move_right")
    _add_control_button(controls, "JUMP", "jump")

func _add_control_button(parent: GridContainer, caption: String, action: String) -> void:
    var b := Button.new()
    b.text = caption
    b.custom_minimum_size = Vector2(88, 58)
    if action == "":
        b.disabled = true
    else:
        b.button_down.connect(func(): Input.action_press(action))
        b.button_up.connect(func(): Input.action_release(action))
    parent.add_child(b)

func _on_coin_collected() -> void:
    score += 10
    collected += 1
    score_label.text = "COINS: %d" % score
    if collected == 12:
        message_label.text = "Level complete! All coins collected."
