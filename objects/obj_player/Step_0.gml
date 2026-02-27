#region keys
/*
var key_left = keyboard_check(ord("A"));
var key_right = keyboard_check(ord("D"));
var key_jump = keyboard_check_pressed(vk_space);
var key_attack = keyboard_check_pressed(ord("K"));
*/
var key_left = gamepad_button_check(0, gp_padl)
var key_right = gamepad_button_check(0, gp_padr)
var key_jump = gamepad_button_check_pressed(0, gp_face1)
var key_attack = gamepad_button_check_pressed(0, gp_face3)
var key_restart = gamepad_button_check_pressed(0, gp_face2)

if key_restart game_restart()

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

audio_listener_set_position(0,x,y,0)
audio_listener_orientation(0, -1, 0, 0, 0, -1);
