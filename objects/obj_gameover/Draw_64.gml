gui_width =display_get_gui_width()
gui_height = display_get_gui_height()
xprop = gui_width/192
yprop = gui_height/108
draw_set_colour(c_black)
draw_set_alpha(0.5)
draw_rectangle(0,0,gui_width,gui_height,false)
draw_set_alpha(1)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_color(c_red)
draw_text_transformed(gui_width/2, gui_height/2-25*yprop, "GAME OVER", xprop, yprop,0)

if selected == 0 {
	draw_set_colour(c_white)
	draw_text_transformed(gui_width/2, gui_height/2, "Retry", xprop, yprop,0)
	draw_set_colour(c_grey)
	draw_text_transformed(gui_width/2, gui_height/2+10*yprop, "Menu", xprop, yprop,0)
} else {
	draw_set_colour(c_grey)
	draw_text_transformed(gui_width/2, gui_height/2, "Retry", xprop, yprop,0)
	draw_set_colour(c_white)
	draw_text_transformed(gui_width/2, gui_height/2+10*yprop, "Menu", xprop, yprop,0)
	
}