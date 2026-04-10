if pressed image_index = 1
else image_index = 0

if place_meeting(x,y, [obj_player, obj_gravity_wall]) {
		if pressed == false{
			pressed = true

			if other_id != noone {
				other_id.activate()
			}
		}
} else if pressure {
	pressed = false;
	if other_id != noone {
	other_id.deactivate()
	}
}

