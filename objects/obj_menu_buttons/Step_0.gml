var key_up = gamepad_button_check_pressed(0, gp_padu)
var key_down = gamepad_button_check_pressed(0, gp_padd)
var key_use = gamepad_button_check_pressed(0, gp_face1)
var key_back = gamepad_button_check_pressed(0, gp_face2)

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

