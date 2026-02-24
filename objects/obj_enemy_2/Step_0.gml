event_inherited();

if place_meeting(x,y+1, obj_wall){
	if hspeed == 0 dir *= -1
	hspd = spd * dir
}

grv_step()
hp_step()
death()

