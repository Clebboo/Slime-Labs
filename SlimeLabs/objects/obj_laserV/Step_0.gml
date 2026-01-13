if (global.pressed = true)
laser=false;
if (global.pressed = false)
laser = true;
if (laser=false)
{
	sprite_index = spr_laserV;
	image_index = 1;
	if (global.noise = true)
	{
	global.noise=false;
	}
}
if (laser = true)
{
	sprite_index = spr_laserV;
	image_index = 0;
	global.noise=true;
}