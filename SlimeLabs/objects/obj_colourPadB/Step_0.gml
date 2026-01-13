if (global.colour!=2)
{
	global.blue=0;
	play=false;
	bloop = false;
	sprite_index = spr_colourPadBlue;
	image_index = 0;
	colourDuration = colourDurationMax;
}
if (global.blue=1)
{
	if (play=false)
	{
	if (colourDuration > 0)
	{
		sprite_index = spr_colourPadBlue;
		image_index = 1;
		colourDuration--;
	}
	if (colourDuration <= 0)
	{
		play=true
	}
	if (play=true)
	{
		sprite_index = spr_colourPadBlue;
		image_index = 0;
		colourDuration = colourDurationMax;
	}
	}
	if (bloop=false)
	{
		audio_play_sound(snd_colour, 0, 0);
		bloop=true;
	}

}