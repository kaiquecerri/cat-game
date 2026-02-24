function grv_create(){
	spd = 0;
	grv = 0.4;
	jump_force = 0;
	hspd = 0;
	vspd = 0;
	last_dir = 1;

	function jump() {
		if place_meeting(x, y+1, obj_wall) {
		vspd += jump_force * -1
		}
	}
}