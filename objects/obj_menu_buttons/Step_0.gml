if global.control_mode == "gamepad" {
var key_up = gamepad_button_check_pressed(0, global.keys.walk_up)
var key_down = gamepad_button_check_pressed(0, global.keys.walk_down)
var key_use = gamepad_button_check_pressed(0, global.keys.use)
var key_back = gamepad_button_check_pressed(0, global.keys.back)
} else {
var key_up = keyboard_check_pressed(global.keys.walk_up)
var key_down = keyboard_check_pressed(global.keys.walk_down)
var key_use = keyboard_check_pressed(global.keys.walk_up)
var key_back = keyboard_check_pressed(global.keys.walk_up)
}


selected += key_down - key_up

if selected > array_length(options[actual_menu])-1
selected = 0

if selected < 0
selected = array_length(options[actual_menu])-1

if key_use {
	options[actual_menu][selected][1]()
}

if key_back and actual_menu != 0 {
	start_menu()
}

