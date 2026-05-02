event_inherited()
if x < room_width/2 image_xscale = 1 else image_xscale = -1
if attacking { 
	sprite_index = spr_megarat_hand_attack 
	speed = 0
}

if !attacking {
	array_insert(last_pos, 0, obj_player.x);
	array_pop(last_pos);
	
	diference = abs(obj_player.x - x)
	if(diference > 5)
    move_towards_point(last_pos[14],y, 1.3)
	else
	speed = 0
}