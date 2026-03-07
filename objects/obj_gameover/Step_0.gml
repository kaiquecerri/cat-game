if global.key_jump {
	if selected == 0 {
		global.current_level_coins = 0
		if instance_exists(obj_player) {
		obj_player.persistent = false
		}
		transition(rm_load_level,0,0)
		return
	} else {
		transition(rm_menu,0,0)
	}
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
