if (global.open = true)
{
	sprite_index = spr_openDoor;
	image_index = 0;
	if (sound=true)
	{
		audio_play_sound(snd_open, 0, 0);
		sound=false;
	}
}