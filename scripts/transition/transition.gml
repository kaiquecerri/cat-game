function transition(next_level, next_x, next_y){
	if !layer_exists("transition_layer")
	layer_create(-999, "transition_layer")
	instance_create_layer(0,0,"transition_layer",obj_transition)
	obj_transition.next_level = next_level
	obj_transition.next_x = next_x
	obj_transition.next_y = next_y
}