draw_set_font(fnt_menu)
draw_set_halign(fa_left)
draw_set_valign(fa_middle)
draw_set_colour(c_gray)
draw_set_alpha(1)

for(var i=0; i < array_length(options[actual_menu]); i++) {
	x_pos = 0
	y_pos = 54 + (i - (array_length(options[actual_menu])-1)/2) * 16
	
	if i == selected {
		draw_set_colour(c_white)
		x_pos += 2
		}
	else draw_set_colour(c_gray)
	
	draw_text(4 + x_pos, y_pos, options[actual_menu][i][0])
}

