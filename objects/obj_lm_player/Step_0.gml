var key_left = global.key_left
var key_right = global.key_right
var key_up = global.key_up
var key_down = global.key_down
var key_menu = global.key_menu

var _moveh = key_right - key_left ;
hspd = _moveh * spd

var _movev = key_down - key_up ;
vspd = _movev * spd

if hspd != 0 and vspd != 0 {
	hspd /= 2
	vspd /= 2
}

if !place_meeting(x+hspd,y, obj_wall){
		hspeed = hspd
	} else {
		hspeed = 0
	}
	
if !place_meeting(x,y+vspd, obj_wall){
		vspeed = vspd
} else {
		vspeed = 0
}

if speed != 0 {
	sprite_index = spr_player_walk
} else sprite_index = spr_player_idle

if _moveh != 0 {
	image_xscale = _moveh
}

if key_menu transition(rm_menu,0,0)