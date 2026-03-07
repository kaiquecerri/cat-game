var key_up = global.key_up
if can_use == true {
var key_down = global.key_down
var key_use = global.key_jump
var key_back = global.key_back
var key_delete = global.key_attack
} else {
var key_down = 0
var key_use = 0
var key_back = 0
var key_delete = 0
}


if delay <= 0 and (key_down or key_up) {
	selected += key_down - key_up
	delay = 10
} else {
	if key_down == 0 and key_up == 0 {
		delay = 0
		}
	delay -= 1
}

if selected > array_length(options[actual_menu])-1
selected = 0

if selected < 0
selected = array_length(options[actual_menu])-1

if key_use {
	options[actual_menu][selected][1](selected)
}

if key_delete and actual_menu == 2 and selected < 3 {
	delete_save(selected)
	for(var i = 0; i <= 2; i++) {
	if !load_exist(i) {
		options[2][i][0] = "New Save"
	}
}
}

if key_back and actual_menu != 0 {
	start_menu()
}

