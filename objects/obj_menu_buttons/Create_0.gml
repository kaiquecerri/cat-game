options = [
	[
		["Play", start_game],
		["Options", option],
		["Exit", game_end]
	]
	,
	[
		["Fullscreen: " + (window_get_fullscreen() ? "true" : "false"), fullscreen],
		["Save and return", start_menu]
	]
]

actual_menu = 0
selected = 0

function nothing() {
	show_debug_message("apertou")
}

function start_game() {
	room_goto(rm_1_1)
}	

function option() {
	actual_menu = 1
	selected = 0
}

function start_menu() {
	if actual_menu = 1
	save_config()
	
	actual_menu = 0
	selected = 0
}

function fullscreen() {
	window_set_fullscreen(!window_get_fullscreen()) 
	options[1][0][0] = "Fullscreen: " + (window_get_fullscreen() ? "true" : "false")
}