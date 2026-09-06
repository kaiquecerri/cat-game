if battle_started == true and !dead {
	if !instance_exists(obj_megarat_hand)
	   hand = instance_create_depth(64,3280,349,obj_megarat_hand)
	
	attack_timing -= 1;
	
	if attack_timing <= 0 {
		hand.attack(90)
	}
}

if hp <= 0 and !dead {
	dead = true
	vspeed = 0.5
	instance_destroy(hand)
	audio_group_stop_all(ag_musics)
	audio_play_sound(snd_scream, 100, 0)
	alarm[0] = 240
}

