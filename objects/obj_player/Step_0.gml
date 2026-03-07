#region keys
/*
var key_left = keyboard_check(ord("A"));
var key_right = keyboard_check(ord("D"));
var key_jump = keyboard_check_pressed(vk_space);
var key_attack = keyboard_check_pressed(ord("K"));
*/
if can_move {
var key_left = global.key_left
var key_right = global.key_right
var key_jump = global.key_jump
var key_attack = global.key_attack
var key_use = global.key_use
var key_restart = global.key_menu
} else {
var key_left = 0
var key_right = 0
var key_jump = 0
var key_attack = 0
var key_use = 0
var key_restart = 0
}



#endregion

#region movement (and attack)

var _move = key_right - key_left ;
hspd = _move * spd

#region attack

if atk_delay_act > 0 {
	atk_delay_act -= 1
} else {
	status = "idle"
}

if key_attack {
	attack()
}

#endregion

if hspd != 0 last_dir = sign(hspd)
grv_step()

if key_jump {
	jump();
}

image_xscale = last_dir

#endregion

#region life


hp_step()

if hp <= 0 {
	can_move = false
	if !instance_exists(obj_gameover) {
		instance_create_layer(x,y,layer,obj_gameover)
	}
}

#endregion

#region animation

if status == "idle" {
	sprite_index = spr_player_idle
}
if status == "attack" {
	sprite_index = spr_player_attack
	if image_index >= 2.8 {
		status = "idle"
	}
} else {
if (hspd != 0 and status == "idle") status = "walk"
if hspd == 0 status = "idle"

if status == "walk" {
	sprite_index = spr_player_walk
}

if !place_meeting(x,y+1, obj_wall) {
	sprite_index = spr_player_falling	
}
}





#endregion

#region sound

if hspd != 0 and place_meeting(x,y+1, obj_wall) {
wall = instance_place(x,y+1, obj_wall)
if !audio_is_playing(wall.walk_sound)
walk_sound = audio_play_sound(wall.walk_sound,1,1)
} else {
	audio_stop_sound(walk_sound)
}

#endregion

if key_restart  { 
	instance_create_layer(x,y,layer,obj_pause_menu)
	/*
	self.persistent = false
	obj_hud.persistent = false
	room_goto(rm_menu) 
	*/
	}