class_name Grabbing
extends State

@export var claw: CharacterBody3D;
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"


@onready var timer: Timer = $"../../Timer"
var down_time := 1.0
var SPEED := 5;


func enter() -> void:
	animation_player.play("Open");
	await get_tree().create_timer(0.5).timeout;
	
	timer.wait_time = down_time;
	timer.start();
	claw.velocity = Vector3(0, -SPEED, 0);


func update(_delta: float):
	print(timer.time_left)


func _on_timer_timeout() -> void:
	claw.velocity = Vector3(0, 0, 0);
	animation_player.play("Close");
	await get_tree().create_timer(0.5).timeout;
	
	transitioned.emit(self, "returning")
