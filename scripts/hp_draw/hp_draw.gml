function hp_draw(show_bar = true, max_hp, hp,xoff = 0, yoff = 0, bar_width = 4, bar_height = 3, show_bg = 1 , back_color = c_black, show_border = 0, min_color = c_red, max_color = c_lime){
	if show_bar {
	original_valign = draw_get_valign()
	original_halign = draw_get_halign()
	prop = abs(sprite_width)/32
	height = sprite_height
	
	var pc;
	pc = (hp / max_hp) * 100;
	
	draw_set_valign(fa_bottom)
	draw_set_halign(fa_center)
	
	draw_healthbar((x-bar_width*prop)-xoff, (y-height)-yoff, (x+bar_width*prop)-xoff, (y-height-bar_height*prop)-yoff, pc, back_color, min_color, max_color,0, show_bg, show_border)

	draw_set_valign(original_valign)
	draw_set_halign(original_halign)
	}
	
	if variable_instance_exists(self, "hitting_actual_delay") {
	if (hitting_actual_delay < 20 || hitting_actual_delay > 40) && hitting_actual_delay != 1 {
	draw_self_color(c_white, 0.8)
	}
	}
}