function grv_step(){
	if !place_meeting(x+hspd,y, obj_wall){
		hspeed = hspd
	} else {
		hspeed = 0
	}
	
	if hspeed > 0 last_dir = 1
	if hspeed < 0 last_dir = -1

	vspd += grv

	if place_meeting(x,y+vspd, obj_wall){
		vspd = 0
	} 



	vspeed = vspd
}

function grv_step_specific(obj, obj2 = noone){

	if !place_meeting(x+hspd,y, [obj, obj2, obj_wall]){
		hspeed = hspd
	} else {
		hspeed = 0
	}
	
	if hspeed > 0 last_dir = 1
	if hspeed < 0 last_dir = -1

	vspd += grv

	if place_meeting(x,y+vspd, [obj, obj_wall]){
		vspd = 0
	} 
	


	vspeed = vspd
}