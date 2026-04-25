if open	image_index = 1 
else image_index = 0

if open {
	if !place_meeting(x,y, obj_player) player_meeting = false 
	else {
		player_meeting = true
		show_button_player(self, global.keys.use, x,y, -16)
	}
}

