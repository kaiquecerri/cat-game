player_meet = place_meeting(x,y, obj_lm_player)
if global.key_jump and player_meet {
	transition(rm_load_level, 0, 0)
}