#region keys
/*
var key_left = keyboard_check(ord("A"));
var key_right = keyboard_check(ord("D"));
var key_jump = keyboard_check_pressed(vk_space);
var key_attack = keyboard_check_pressed(ord("K"));
*/
if can_move {
var key_left = gamepad_button_check(0, gp_padl)
var key_right = gamepad_button_check(0, gp_padr)
var key_jump = gamepad_button_check_pressed(0, gp_face1)
var key_attack = gamepad_button_check_pressed(0, gp_face3)
var key_use = gamepad_button_check_pressed(0, gp_face4)
var key_restart = gamepad_button_check_pressed(0, gp_start)
} else {
var key_left = 0
var key_right = 0
var key_jump = 0
var key_attack = 0
var key_use = 0
var key_restart = 0
}

if key_restart  { 
	self.persistent = false
	obj_hud.persistent = false
	room_goto(rm_menu) 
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
	show_message("PERDEU")
	game_restart()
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
