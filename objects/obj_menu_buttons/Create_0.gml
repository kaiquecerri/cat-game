options = [
	[
		["Play", nothing],
		["Options", option],
		["Exit", game_end]
	]
	,
	[
		["Fullscreen: " + (window_get_fullscreen() ? "true" : "false"), fullscreen],
		["Back", start_menu]
	]
]

actual_menu = 0
selected = 0

function nothing() {
	show_debug_message("apertou")
}

function option() {
	actual_menu = 1
	selected = 0
}

function start_menu() {
	actual_menu = 0
	selected = 0
}

function fullscreen() {
	window_set_fullscreen(!window_get_fullscreen()) 
	options[1][2][0] = "Fullscreen: " + (window_get_fullscreen() ? "true" : "false")
}