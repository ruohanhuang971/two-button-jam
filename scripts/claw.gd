extends Node3D
#
#var LEFT_BOUND := -3;
#var RIGHT_BOUND := 3;
#var SPEED := 0.05;
#
#var isReady := true;
#var isMoving := false;
#var isDropping := false;
#var isGrabbing := false;
#var isReturning := false;
#
#var isMovingLeft := false;


#func _ready() -> void:
	#reset();
#
#
#func _process(_delta: float) -> void:
	#if (isMoving):
		### move claw continous left and right
		#if (not isMovingLeft):
			#position.x += SPEED;
			#if (position.x >= RIGHT_BOUND):
				#isMovingLeft = true;
		#else:
			#position.x -= SPEED;
			#if (position.x <= LEFT_BOUND):
				#isMovingLeft = false;
#
#
#func _input(event):
	## left button starts the crane
	## right button stops the crane & starts pickup
	#if event.is_action_pressed("Left"):
		#isMoving = true;
	#if  event.is_action_pressed("Right"):
		#isMoving = false;
		#pickUp();
#
#
#func pickUp():
	#print("pick up");
	#reset()
#
#
#func reset():
	#position.x = LEFT_BOUND;
	#isMoving = false;
	#isMovingLeft = false;
