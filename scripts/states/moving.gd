class_name Moving
extends State

@export var claw: CharacterBody3D;

var LEFT_BOUND := -3;
var RIGHT_BOUND := 3;
var SPEED := 0.05;

var is_moving_left := false;


func enter() -> void:
	pass # Replace with function body.


func update(_delta: float) -> void:
	if (not is_moving_left):
		claw.position.x += SPEED;
		if (claw.position.x >= RIGHT_BOUND):
			is_moving_left = true;
	else:
		claw.position.x -= SPEED;
		if (claw.position.x <= LEFT_BOUND):
			is_moving_left = false;


func _input(event):
	if event.is_action_pressed("Left"):
		transitioned.emit(self, "grabbing")
