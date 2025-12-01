class_name Returning
extends State

@export var claw: CharacterBody3D;

var LEFT_BOUND := -3;
var HEIGHT := 4;
var SPEED := 5;


func update(_delta: float):
	print(claw.position)
	if (claw.position.y < HEIGHT):
		claw.velocity.y = SPEED;
	elif (claw.position.x > LEFT_BOUND):
		claw.velocity.y = 0;
		claw.velocity.x = -SPEED;
	else:
		claw.velocity = Vector3(0, 0, 0);
		transitioned.emit(self, "Dropping")
