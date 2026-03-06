function save_game(savestate){
	savestate = string(savestate)
	ini_open("save.ini")
	global.coins += global.current_level_coins
	global.current_level_coins = 0
	//ini_write_string("save"+savestate, "level", room_get_name(room))
	ini_write_string("save"+savestate+"levels", "level_", 1)
	ini_write_real("save"+savestate, "coins", global.coins)
	ini_write_real("save"+savestate, "hp", obj_player.hp)
	ini_write_real("save"+savestate, "hp_max", obj_player.hp_max)
	act_level = 0
	do {
		if (act_level > array_length(global.levels)) {
			ini_write_real("save"+savestate+"levels", "level_"+act_level, true) 
			act_level += 1
			can_pass = false
		} else {
			can_pass = true
		}
	} until (can_pass)
	
	ini_close()
}

function load_game(savestate){
	global.savestate = savestate
	savestate = string(savestate)
	ini_open("save.ini")

	global.coins = ini_read_real("save"+savestate, "coins", 0)
	global.hp = ini_read_real("save"+savestate, "hp", 3)
	global.hp_max = ini_read_real("save"+savestate, "hp_max", 3)
	/*
	global.level = asset_get_index(ini_read_string("save"+savestate, "level", "rm_1_1"))
	transition(rm_load_level, 0, 0)
	*/
	
	if ini_section_exists("save"+savestate+"levels") {
		act_level = 0
		levels = []
		do {
			if ini_key_exists("save"+savestate+"levels", "level_"+act_level){
					array_insert(levels, act_level, true)
					act_level += 1
					can_pass = false
			} else {
				can_pass = true
			}
		} until(can_pass);
	}
	global.levels = levels;
	ini_close()
	transition(rm_levels,0,0)
}

function load_exist(savestate) {
	savestate = string(savestate)
	ini_open("save.ini")
	exists = ini_read_string("save"+savestate, "level", -1)
	ini_close()
	if exists != -1 return true;
	else return false;
	
}

function delete_save(savestate) {
	savestate = string(savestate)
	ini_open("save.ini")
	ini_section_delete("save"+savestate)
	ini_close()
}

