class_name Idle
extends State

@export var claw: Node3D;

var LEFT_BOUND := -3;
var HEIGHT := 4;


# Called when the node enters the scene tree for the first time.
func enter() -> void:
	claw.position.x = LEFT_BOUND;
	claw.position.y = HEIGHT


func update(_delta: float):
	print(claw.position)


func _input(event):
	if event.is_action_pressed("Left"):
		transitioned.emit(self, "moving")
