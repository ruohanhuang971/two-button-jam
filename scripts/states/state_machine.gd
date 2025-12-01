extends Node

var current_state: State;
var states := {};

@export var inital_state: State;

func _ready() -> void:
	# register all the states
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transitioned.connect(on_child_transition)
	
	# start in inital state
	if inital_state:
		inital_state.enter();
		current_state = inital_state


# update behavior based on current state
func _process(delta: float) -> void:
	print(current_state.name)
	if current_state:
		current_state.update(delta);


func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta);


func on_child_transition(state, new_state_name):
	if (state != current_state):
		return;
	
	# get state from dictionary
	var new_state = states.get(new_state_name.to_lower())
	if not new_state:
		return
	
	# transition to new state
	if current_state:
		current_state.exit();
	new_state.enter();
	current_state = new_state;
