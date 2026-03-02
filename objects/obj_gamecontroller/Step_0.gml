if keyboard_check_pressed(vk_anykey) {
	global.control_mode = "keyboard"
}

if gamepad_button_check_pressed(0, gamepad_anybutton()) {
	global.control_mode = "gamepad"
}

set_buttons(global.control_mode)
save_config()

if global.control_mode == "gamepad" {
	global.key_up = gamepad_button_check(0, global.keys.walk_up)
	global.key_down = gamepad_button_check(0, global.keys.walk_down)
	global.key_left = gamepad_button_check(0, global.keys.walk_left)
	global.key_right = gamepad_button_check(0, global.keys.walk_right)
	global.key_jump = gamepad_button_check_pressed(0, global.keys.jump)
	global.key_attack = gamepad_button_check_pressed(0, global.keys.attack)
	global.key_use = gamepad_button_check_pressed(0, global.keys.use)
	global.key_back = gamepad_button_check_pressed(0, global.keys.back)
	global.key_menu = gamepad_button_check_pressed(0, global.keys.menu)
	
	if gamepad_axis_value(0, gp_axislh) >= 0.5 {
		global.key_right = 1
		global.key_left = 0
	}
	
	if gamepad_axis_value(0, gp_axislh) <= -0.5 {
		global.key_right = 0
		global.key_left = 1
	}
	
	if gamepad_axis_value(0, gp_axislv) >= 0.5 {
		global.key_up = 0
		global.key_down = 1
	}
	
	if gamepad_axis_value(0, gp_axislv) <= -0.5 {
		global.key_up = 1
		global.key_down = 0
	}
}


if global.control_mode == "keyboard" {
	global.key_up = keyboard_check(global.keys.walk_up)
	global.key_down = keyboard_check(global.keys.walk_down)
	global.key_left = keyboard_check(global.keys.walk_left)
	global.key_right = keyboard_check(global.keys.walk_right)
	global.key_jump = keyboard_check_pressed(global.keys.jump)
	global.key_attack = keyboard_check_pressed(global.keys.attack)
	global.key_use = keyboard_check_pressed(global.keys.use)
	global.key_back = keyboard_check_pressed(global.keys.back) 
	global.key_menu = keyboard_check_pressed(global.keys.menu) 
}

show_debug_message(global.key_use)
show_debug_message(global.control_mode)
show_debug_message(global.keys.use)