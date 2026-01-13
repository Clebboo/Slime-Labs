if (global.colour!=0)
{
	global.green=0;
	play=false;
	sprite_index = spr_colourPad;
	image_index = 0;
	colourDuration = colourDurationMax;
}
if (global.green=1)
{
	if (play=false)
	{
	if (colourDuration > 0)
	{
		sprite_index = spr_colourPad;
		image_index = 1;
		colourDuration--;
	}
	if (colourDuration <= 0)
	{
		play=true
	}
	if (play=true)
	{
		sprite_index = spr_colourPad;
		image_index = 0;
		colourDuration = colourDurationMax;
	}
	}
}