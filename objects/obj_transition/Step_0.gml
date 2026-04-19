if half_complete == false {
	if image_alpha >= 1.2 {
		half_complete = true
	} else {
		image_alpha += 0.03
	}
}

if image_alpha >= 1 {
	gc_collect() //apaga tudo que é desnecessario da memoria
	if room != next_level
	room_goto(next_level)
	if instance_exists(obj_player) {
	obj_player.x = next_x
	obj_player.y = next_y
	}
}

if half_complete == true {
	if image_alpha <= 0 {
		if instance_exists(obj_player) {
		obj_player.can_move = true
		}
		instance_destroy(self)
	} else {
		image_alpha -= 0.03
	}
}

