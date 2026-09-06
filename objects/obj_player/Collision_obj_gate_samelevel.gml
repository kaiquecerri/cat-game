if other.open and global.key_use and can_move {
	can_move = false
	transition(other.level, other.xx, other.yy)
	audio_play_sound(snd_door,1,0)
	if instance_exists(obj_music_controller)
		obj_music_controller.change_music(msc_castle_battle)
}