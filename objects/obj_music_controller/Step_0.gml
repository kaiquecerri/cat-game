if room != actual_level {
	switch(room) {
		case rm_menu: music_to_play = msc_test break;
		case rm_1_1: music_to_play = msc_test_1 break;
		case rm_1_3: music_to_play = msc_castle break;
		case rm_intro: audio_stop_sound(current_playing) break;
		case rm_ending: audio_stop_sound(current_playing) break;
		default: music_to_play = msc_test  break;
	}
	
	if !audio_is_playing(music_to_play) {
		fade_music(music_to_play)
	}
	
}


actual_level = room
