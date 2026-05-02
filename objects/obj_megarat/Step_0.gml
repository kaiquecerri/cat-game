if battle_started == true {
	if !instance_exists(obj_megarat_hand)
	   hand = instance_create_depth(64,3280,349,obj_megarat_hand)
	
	attack_timing -= 1;
	
	if attack_timing <= 0 {
		hand.attack(90)
	}
}