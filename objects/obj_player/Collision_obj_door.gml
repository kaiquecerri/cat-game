var key_use = gamepad_button_check_pressed(0, gp_face4)
if other.open and key_use and can_move {
	can_move = false
	transition(other.level, other.xx, other.yy)
}