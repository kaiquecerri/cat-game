draw_sprite(spr_megarat_backeyes,image_index,x,y)
if instance_exists(obj_player) and !dead
draw_sprite(spr_megarat_eyes,image_index,x+(obj_player.x-x)/32,y)
draw_self()
hp_draw(true, 5, hp, 0, -28, 12,1,true,c_black,true,c_red,c_purple)
