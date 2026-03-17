function save_game(savestate, level_){
	savestate = string(savestate)
	ini_open("save.ini")
	global.coins += global.current_level_coins
	global.current_level_coins = 0
	ini_write_string("save"+savestate, "level", room_get_name(level_))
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

function level_complete(actual_room) {
	global.coins += global.current_level_coins
	global.current_level_coins = 0
	if instance_exists(obj_player) {
	global.hp = obj_player.hp
	global.hp_max = obj_player.hp_max
	obj_player.persistent = false
	}
	actual_room_ = actual_room
	levels = [
		["introduction", rm_test],
		["1_1", rm_1_1],
		["1_2", rm_1_2],
		["1_3", rm_1_3]
	]
	
	var _f = function(value){
		return value[1] == actual_room_
	}
	
	actual_level = array_find_index(levels, _f)
	level_to_go = levels[actual_level+1][1]
	
	global.level = level_to_go
	save_game(global.savestate, level_to_go)
	transition(rm_load_level, 0,0)
}
