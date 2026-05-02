if !instance_exists(obj_player) exit

var _cam_width = camera_get_view_width(view_camera[0])
var _cam_height = camera_get_view_height(view_camera[0])

var _camX = obj_player.x - _cam_width/2.2
var _camY = round((obj_player.y - _cam_height/1.7)/1.2)*1.2

_camX = clamp(_camX, 0, room_width - _cam_width)
_camY = clamp(_camY, 0, room_height - _cam_height)
camera_set_view_pos(view_camera[0], _camX, _camY)

