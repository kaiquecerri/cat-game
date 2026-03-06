draw_self()
draw_set_colour(c_white)
draw_set_halign(fa_center)
draw_set_valign(fa_top)
draw_set_font(fnt_hud)
if player_meet {
	draw_text_ext(x,y+4, name, 6, 60)
}