function create_particle(xx,yy, _layer, side, sprite){
	obj = instance_create_layer(xx,yy, _layer, obj_particle)
	obj.sprite_index = sprite
	obj.image_xscale = side
}