function hp_create(t_hp_max = 3, t_hitting_delay = 60, t_hp = t_hp_max, sound_ = noone){
	hp_max = t_hp_max;
	hp = t_hp;
	hitting_delay = t_hitting_delay;
	hitting_actual_delay = 1;
	
	function decrease_hp(hp_decreased) {
	hp -= hp_decreased
	if hp < 0 hp = 0
	}

	function increase_hp(hp_increased) {
		hp += hp_increased
		if hp > hp_max
		hp = hp_max
	}
	
	function hit(hit_force, sound_) {
		if hitting_actual_delay == 1 {
		decrease_hp(hit_force)
		hitting_actual_delay = hitting_delay
		if sound_ != noone {
			audio_play_sound(sound_, 1, 0, , ,random_range(0.8,1.2))
		}
		}
	}
	
	function death() {
		if hp <= 0 {
			instance_destroy(self)
		}
	}
}

