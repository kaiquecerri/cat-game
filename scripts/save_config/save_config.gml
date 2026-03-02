function save_config(){
	ini_open("gameconfig.ini")
	ini_write_real("configs", "fullscreen", window_get_fullscreen())
	ini_write_real("configs", "music", audio_group_get_gain(ag_musics))
	ini_write_real("configs", "sounds", audio_group_get_gain(ag_sounds))
	ini_write_string("configs", "control", global.control_mode)
	ini_close()
}

function load_config(){
	ini_open("gameconfig.ini")
	window_set_fullscreen(ini_read_real("configs","fullscreen", 0))
	audio_group_set_gain(ag_musics,ini_read_real("configs", "music",1),0)
	audio_group_set_gain(ag_sounds,ini_read_real("configs", "sounds",1),0)
	global.control_mode = ini_read_string("configs", "control", "keyboard")
	
	set_buttons(global.control_mode)
	
	ini_close()
}

function set_buttons(input_option){
	if input_option == "keyboard" {
		global.keys = {
			"walk_right" : ord("D"),
			"walk_left" : ord("A"),
			"walk_up" : ord("W"),
			"walk_down" : ord("S"),
			"jump" : vk_space,
			"attack" : ord("K"),
			"use" : ord("F"),
			"back": vk_backspace,
			"menu" : vk_escape
			
		}
	}
	
	if input_option == "gamepad" {
		global.keys = {
			"walk_right" : gp_padr, // como faz isso
			"walk_left" : gp_padl,
			"walk_up" : gp_padu,
			"walk_down" : gp_padd,
			"jump" : gp_face1,
			"attack" : gp_face3,
			"use" : gp_face4,
			"back": gp_face2,
			"menu" : gp_start
		}
	}
}

function button_name(btn) {
	if global.control_mode == "gamepad" {
		switch(btn) {
			case global.keys.walk_up: return "UP";
			case global.keys.walk_down: return "DOWN";
			case global.keys.walk_left: return "LEFT";
			case global.keys.walk_right: return "RIGHT";
			case global.keys.jump: return "A";
			case global.keys.attack: return "X";
			case global.keys.use: return "Y";
			case global.keys.back: return "B";
			case global.keys.menu: return "START";
			default: return "";
		}
	} else {
		switch(btn) {
			case global.keys.walk_up: return "W";
			case global.keys.walk_down: return "S";
			case global.keys.walk_left: return "A";
			case global.keys.walk_right: return "D";
			case global.keys.jump: return "SPACE";
			case global.keys.attack: return "K";
			case global.keys.use: return "F";
			case global.keys.back: return "BACKSPACE";
			case global.keys.menu: return "ESCAPE";
			default: return "";
		}
	}
	
} 



