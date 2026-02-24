if is_solid {
	sprite_index = spr_temporary_wall_active
} else {
	sprite_index = spr_temporary_wall_desactive
}

if place_meeting(x, y-1, obj_player) and is_solid == true {
	player_step = true
}

if player_step == true and is_solid == true {
	timer -= 1
}

if timer <= 0 {
	is_solid = false	
}

if is_solid == false {
	mask_index = spr_empty
	timer += 0.5
}

if timer >= timing {
	if !place_meeting(x, y, obj_player){
	is_solid = true
	player_step = false
	timer = timing
	mask_index = spr_temporary_wall_active
	}
}

if place_meeting(x,y, obj_player)
mask_index = spr_empty


