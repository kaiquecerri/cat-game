if room != actual_level {
	switch(room) {
		case rm_menu: music_to_play = msc_test break;
		case rm_1_1: music_to_play = msc_test_1 break;
		default: music_to_play = msc_test  break;
	}
	
	if !audio_is_playing(music_to_play) {
		fade_music(music_to_play)
	}
	
	show_debug_message("mudou")
}


actual_level = room
