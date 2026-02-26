function save_config(){
	ini_open("gameconfig.ini")
	ini_write_real("configs", "fullscreen", window_get_fullscreen())
	ini_close()
}

function load_config(){
	ini_open("gameconfig.ini")
	window_set_fullscreen(ini_read_real("configs","fullscreen", 0))
	ini_close()
}
