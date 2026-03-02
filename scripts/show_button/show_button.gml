function show_button_player(_self, button,xx,yy, height = 0, _sep = 10, _w = 48){	//NEED PLAYER_MEETING VARIABLE IN OBJECT
	_button = button_name(button)
	if instance_exists(obj_player){
		if place_meeting(xx,yy, obj_player) {
			if !instance_exists(obj_text_alert){
			alert = instance_create_depth(xx, yy+height, -1, obj_text_alert)
			alert._message = "Press " + _button +" to use."
			alert.sep = _sep
			alert.w = _w
			alert._self = _self
			}
		}
	} 
}

