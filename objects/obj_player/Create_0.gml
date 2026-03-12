hp_create(global.hp_max, 60, global.hp)
grv_create()

instance_create_layer(x,y,layer, obj_hud)


can_move = true;
walk_sound = audio_play_sound(snd_grass_walk,1,1,0)

snd_hurt = snd_cat_hurt

spd = 2;
jump_force = 6;

status = "idle";

#region attack
atk_delay = 20
atk_delay_act = 0
atk_force = 1

function attack() {
	if atk_delay_act <= 0 {
		atk_delay_act = atk_delay;
		status = "attack";
		image_index = 0;
		create_particle(x,y,layer,image_xscale,spr_particle_player_attack)
		audio_play_sound(snd_cat_anger,1,0, , ,random_range(0.8,1.2))
		var list = ds_list_create()
		atk_col = collision_rectangle_list(x,y,x+(15*image_xscale), y-12, all, false, true, list,true)
		if atk_col > 0 {
			for(var i = 0; i < atk_col; i++) {
			if variable_instance_exists(list[| i],"hit")
			list[| i].hit(1, list[| i].snd_hurt, self) //self in the end to gravity_wall
			}
		}
		ds_list_destroy(list);
	}
}

#endregion