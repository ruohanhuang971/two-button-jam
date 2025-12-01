extends CharacterBody3D

var LEFT_BOUND := -3;
var HEIGHT := 4;
var RIGHT_BOUND := 3;
var SPEED := 0.05;


func _physics_process(delta: float) -> void:
	move_and_collide(velocity * delta)
