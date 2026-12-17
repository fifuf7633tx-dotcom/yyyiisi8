extends Area3D

signal collected

func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _process(delta: float) -> void:
    rotate_y(delta * 2.2)

func _on_body_entered(body: Node3D) -> void:
    if body.name == "Hero":
        collected.emit()
        queue_free()
