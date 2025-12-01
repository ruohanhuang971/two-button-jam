class_name Dropping
extends State

@export var claw: CharacterBody3D;
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

func enter():
	animation_player.play("Open");
	await get_tree().create_timer(0.5).timeout;
	
	animation_player.play("Close");
	await get_tree().create_timer(0.5).timeout;
	
	transitioned.emit(self, "Idle")
