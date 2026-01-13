if (global.colour=3)
{
	if (grav > 0)
	{
		if (place_meeting(x , y + 1, obj_wall))
		{
		grav=-grav;
			audio_play_sound(snd_grav, 0, 0);
		}
	}
	if (grav < 0)
	{
		if (place_meeting(x , y - 1, obj_wall))
		{
			grav=-grav;
			audio_play_sound(snd_grav, 0, 0);
		}
	}
}