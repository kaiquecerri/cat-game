options = [
	[
		["Play", saves],
		["Options", option],
		["Exit", game_end]
	]
	,
	[
		["Sounds: " + string(round(audio_group_get_gain(ag_sounds) * 100)), sound],
		["Music: " + string( round(audio_group_get_gain(ag_musics) * 100)), music],
		["Fullscreen: " + (window_get_fullscreen() ? "true" : "false"), fullscreen],
		["Reset", reset],
		["Save and return", start_menu]
		
	],
	[
		["Save 1", load_save],
		["Save 2", load_save],
		["Save 3", load_save],
		["Return", start_menu]
		
	]
]

for(var i = 0; i <= 2; i++) {
	if !load_exist(i) {
		options[2][i][0] = "New Save"
	}
}
can_use = true
actual_menu = 0
selected = 0
delay = 0

function load_save(i) {
	can_use = false
	load_game(i)
}

function nothing() {
	show_debug_message("apertou")
}

function saves() {
	actual_menu = 2
	selected = 0
}


function option() {
	actual_menu = 1
	selected = 0
	options[1][0][0] = "Sounds: " + string(round(audio_group_get_gain(ag_sounds) * 100))
	options[1][1][0] = "Music: " + string(round(audio_group_get_gain(ag_musics) * 100))
	options[1][2][0] = "Fullscreen: " + (window_get_fullscreen() ? "true" : "false")
}

function controls(){
	room_goto(rm_controls)
}

function start_menu() {
	if actual_menu = 1
	save_config()
	
	actual_menu = 0
	selected = 0
}

function sound() {
	actual_gain = audio_group_get_gain(ag_sounds)
	
	actual_gain += 0.1
	
	if actual_gain > 1 {
		actual_gain = 0
	}
	
	audio_group_set_gain(ag_sounds, actual_gain, 0)
	options[1][0][0] = "Sounds: " + string(round(audio_group_get_gain(ag_sounds) * 100))
	
}

function music() {
	actual_gain = audio_group_get_gain(ag_musics)
	
	actual_gain += 0.1
	
	if actual_gain > 1 {
		actual_gain = 0
	}
	
	audio_group_set_gain(ag_musics, actual_gain, 0)
	options[1][1][0] = "Music: " + string(round(audio_group_get_gain(ag_musics) * 100))
	
}

function fullscreen() {
	window_set_fullscreen(!window_get_fullscreen()) 
	options[1][2][0] = "Fullscreen: " + (window_get_fullscreen() ? "true" : "false")
}

function reset() {
	window_set_fullscreen(0)
	audio_group_set_gain(ag_musics, 1, 0)
	audio_group_set_gain(ag_walk, 1, 0)
	start_menu()
}
