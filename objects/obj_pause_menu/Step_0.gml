if global.key_jump {
	if selected == 0 {
		instance_destroy(self)
		instance_activate_all()
		return
	} else {
		room_goto(rm_menu)
	}
}
if global.key_menu {
	instance_destroy(self)
	instance_activate_all()
	return
}
	
	
key_down = global.key_down
key_up = global.key_up

if delay <= 0 and (key_down or key_up) {
	selected += 1
	if selected > 1 selected = 0
	delay = 10
} else {
	if key_down == 0 and key_up == 0 {
		delay = 0
		}
	delay -= 1
}
