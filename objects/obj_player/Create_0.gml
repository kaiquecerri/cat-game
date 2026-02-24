grv_create()
hp_create(3)

spd = 2;
jump_force = 6;

status = "idle";


#region attack
atk_delay = 60
atk_delay_act = 0
atk_force = 1

function attack() {
	if atk_delay_act <= 0 {
		atk_delay_act = atk_delay;
		status = "attack";
		image_index = 0;
		create_particle(x,y,layer,image_xscale,spr_particle_player_attack)
		var list = ds_list_create()
		atk_col = collision_rectangle_list(x,y,x+(13*image_xscale), y-12, all, false, true, list,true)
		if atk_col > 0 {
			for(var i = 0; i < atk_col; i++) {
			if variable_instance_exists(list[| i],"hit")
			list[| i].hit(1, self)
			}
		}
		ds_list_destroy(list);
	}
}

#endregion