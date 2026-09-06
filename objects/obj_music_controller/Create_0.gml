current_playing = audio_play_sound(msc_test, 100, true, 0)
actual_level = room
music_to_play = msc_test;

function instante_change_music(music_name) {
	current_playing = audio_play_sound(music_name,100,1)
}

function fade_music(music_name) {
	audio_sound_gain(current_playing, 0, 500)
	var music_to_play = music_name
	alarm[0] = 30
}

function change_music(music_name) {
	music_to_play = music_name
	fade_music(music_name)
}
