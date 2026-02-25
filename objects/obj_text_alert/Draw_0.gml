old_valigin = draw_get_valign()
old_haligin = draw_get_halign()

draw_set_valign(fa_bottom)
draw_set_halign(fa_center)
draw_set_font(fnt_hud)
draw_set_colour(c_white)
old_depth = depth
depth = 0
draw_text_ext(x,y, _message , sep, w)
depth = old_depth
			
			

draw_set_valign(old_valigin)
draw_set_halign(old_haligin)