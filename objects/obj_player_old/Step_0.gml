var key_left = keyboard_check(vk_left);
var key_right = keyboard_check(vk_right);
var key_jump = keyboard_check_pressed(vk_up);

var _move = key_right - key_left ;
hspd = _move * spd

if !place_meeting(x+hspd,y, obj_wall){
	hspeed = hspd
} else {
	hspeed = 0
}

vspd += grv

if key_jump {
	if place_meeting(x, y+1, obj_wall) {
	vspd += jump_force * -1
	}
}


if place_meeting(x,y+vspd, obj_wall){
	vspd = 0
} 

vspeed = vspd





