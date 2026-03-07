if instance_exists(obj_player) {
draw_set_halign(fa_left)
draw_set_valign(fa_top)

proportionx = display_get_gui_width()/192
proportiony = display_get_gui_height()/108


draw_sprite_ext(spr_heart_hud,0,1*proportionx,1*proportiony,proportionx,proportiony,0,c_black,0.5)
draw_sprite_ext(spr_heart_hud,0,0,0,proportionx,proportiony,0,c_white,1)
draw_set_font(fnt_hud)

draw_set_colour(c_black)
draw_set_alpha(0.5)
draw_text_transformed((17*proportionx) + (0.7*proportionx),proportiony+2, string(obj_player.hp), proportionx, proportiony,0)
draw_set_alpha(1.0)

draw_set_colour(c_white)
draw_text_transformed(17*proportionx,proportiony, string(obj_player.hp), proportionx, proportiony,0)

draw_set_halign(fa_right)
draw_set_valign(fa_top)

draw_set_colour(c_black)
draw_set_alpha(0.5)
draw_text_transformed(display_get_gui_width()-(17*proportionx) + (0.7*proportionx),proportiony+2, string(global.current_level_coins), proportionx, proportiony,0)
draw_set_alpha(1.0)

draw_set_colour(c_white)
draw_text_transformed(display_get_gui_width()-(17*proportionx),proportiony, string(global.current_level_coins), proportionx, proportiony,0)
}