class_name Grabbing
extends State

@export var claw: Node3D;
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"


func enter() -> void:
	animation_player.play("Open")


func update(_delta: float):
	pass
