function save_game(savestate){
	savestate = string(savestate)
	ini_open("save.ini")
	global.coins += global.current_level_coins
	global.current_level_coins = 0
	ini_write_string("save"+savestate, "level", room_get_name(room))
	ini_write_real("save"+savestate, "coins", global.coins)
	ini_write_real("save"+savestate, "hp", obj_player.hp)
	ini_write_real("save"+savestate, "hp_max", obj_player.hp_max)
	ini_close()
}

function load_game(savestate){
	global.savestate = savestate
	savestate = string(savestate)
	ini_open("save.ini")
	global.level = asset_get_index(ini_read_string("save"+savestate, "level", "rm_1_1"))
	global.coins = ini_read_real("save"+savestate, "coins", 0)
	global.hp = ini_read_real("save"+savestate, "hp", 3)
	global.hp_max = ini_read_real("save"+savestate, "hp_max", 3)
	transition(rm_load_level, 0, 0)
	ini_close()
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

