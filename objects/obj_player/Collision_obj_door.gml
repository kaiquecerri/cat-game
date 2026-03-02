if other.open and global.key_use and can_move {
	can_move = false
	transition(other.level, other.xx, other.yy)
}