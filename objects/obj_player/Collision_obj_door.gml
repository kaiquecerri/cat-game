if other.open and global.key_use and can_move {
	can_move = false
	transition(other.level, other.xx, other.yy)
	audio_play_sound(snd_door,1,0)
}