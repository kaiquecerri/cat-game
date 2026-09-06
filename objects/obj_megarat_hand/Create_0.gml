event_inherited();
attacking = false;
attacked = false;

last_pos = [x,x,x,x,x,x,x,x,x,x,x,x,x,x,x];

function attack(timing) {
	if attacking = false {
	audio_play_sound(snd_punch,1,0)
	strength = 1
	attacking = true
	alarm[1] = 5
	alarm[0] = timing;
	}
}

function hit() {
	if attacking == true and attacked == false {
		obj_megarat.hp -= 1
		attacked = true
	}
}
