if keyboard_check_pressed(vk_space) {
	global.control_mode = "keyboard"
}

if gamepad_button_check_pressed(0, gp_face1) {
	global.control_mode = "gamepad"
}

if global.control_mode == "keyboard" {
	image_index = 0
	
	if keyboard_check_pressed(global.keys.back) room_goto(rm_menu)
}

if global.control_mode == "gamepad" {
	image_index = 1
	if gamepad_button_check_pressed(0, global.keys.back) room_goto(rm_menu)
}

set_buttons(global.control_mode)
save_config()
