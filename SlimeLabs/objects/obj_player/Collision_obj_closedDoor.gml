if (global.open=true)
{
	if (room != Testing)
	global.complete=true;
	if (room = Testing)
	room_restart();
	if (sound=true)
	{
		alarm_set(0, 100);
		audio_play_sound(snd_levelComplete, 0, 0);
		sound=false;
	}
}