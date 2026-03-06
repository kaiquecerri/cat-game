player_meet = place_meeting(x,y, obj_lm_player)
if global.key_jump and player_meet {
	global.level = level_room
	transition(rm_load_level, 0, 0)
}