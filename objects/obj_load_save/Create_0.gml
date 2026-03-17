obj_transition.persistent = false
instance_destroy(obj_transition)
if !layer_exists("player")
layer_p = layer_create(300, "player")
instance_create_layer(0,0, "player", obj_player)
global.current_level_coins = 0

switch(global.level) {
	case rm_test : xx= 32; yy= 96; break;
	case rm_1_3 : xx = 96; yy= 2976; break;
	default : xx= 32; yy= 96; break;
}

transition(global.level, xx, yy)