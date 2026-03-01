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
			"use" : ord("J"),
			"back": vk_escape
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
			"back": gp_face2
		}
	}
	
}
