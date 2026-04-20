if pressed image_index = 1
else image_index = 0

if place_meeting(x,y, [obj_player, obj_gravity_wall]) {
		if pressed == false{
			pressed = true
			audio_play_sound(snd_button,1,0)

			if other_id != noone {
				other_id.activate()
			}
		}
} else if pressure {
	if pressed == true audio_play_sound(snd_button_reverse,1,0)
	pressed = false;
	if other_id != noone {
	other_id.deactivate()
	}
}

