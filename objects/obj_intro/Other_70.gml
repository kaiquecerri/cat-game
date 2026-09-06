var _type = async_load[?"type"];
if (_type == "video_end") {
    display_video = false;
    video_close();
	audio_sound_gain(msc_intro, 0, 500)
    room_goto(rm_load_game);
}   