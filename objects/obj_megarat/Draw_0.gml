draw_sprite(spr_megarat_backeyes,image_index,x,y)
if instance_exists(obj_player)
draw_sprite(spr_megarat_eyes,image_index,x+(obj_player.x-x)/32,y)
draw_self()