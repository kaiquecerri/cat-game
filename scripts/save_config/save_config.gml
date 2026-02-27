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
	ini_close()
}
