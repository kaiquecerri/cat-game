event_inherited();

if place_meeting(x,y+1, obj_wall){
	if hspeed == 0 dir *= -1
	hspd = spd * dir
}

image_xscale = dir

grv_step_specific(obj_enemy_wall)
hp_step()
death()

