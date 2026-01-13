///Player Movement

//key_right = keyboard_check(vk_right);
key_right = keyboard_check(ord("D"));
key_left = keyboard_check(ord("A"));
key_jump = keyboard_check_pressed(vk_space);

// Horizontal movement

dir = key_right - key_left;
if (dir!=0)
face=dir;
if (dashDuration <= 0)
{
hsp = dir * moveSpeed;
}

//Sprites
if (keyboard_check(ord("D"))) 
{
	if (global.colour=0)
	{
		sprite_index = spr_slimeR;
		image_index = 0;
		face=1
	}
	if (global.colour=1)
	{
		sprite_index = spr_slimeR_red;
		image_index = 0;
		face=1
	}
	if (global.colour=2)
	{
		sprite_index = spr_slimeR_blue;
		image_index = 0;
		face=1
	}
	if (global.colour=3)
	{
		if (grav > 0)
		{
			sprite_index = spr_slimeR_yellow;
			image_index = 0;
		}
		if (grav < 0)
		{
			sprite_index = spr_slimeR_yellowU;
			image_index = 0;
		}
		face=1
	}
}
if (keyboard_check(ord("A"))) 
{
	if (global.colour=0)
	{
		sprite_index = spr_slimeL;
		image_index = 0;
		face=-1
	}
	if (global.colour=1)
	{
		sprite_index = spr_slimeL_red;
		image_index = 0;
		face=-1
	}
	if (global.colour=2)
	{
		sprite_index = spr_slimeL_blue;
		image_index = 0;
		face=-1
	}
	if (global.colour=3)
	{
		if (grav > 0)
		{
			sprite_index = spr_slimeL_yellow;
			image_index = 0;
		}
		if (grav < 0)
		{
			sprite_index = spr_slimeL_yellowU;
			image_index = 0;
		}
		face=-1
	}
}
if (global.colour=0)
{
	if (face=1)
	{
		sprite_index = spr_slimeR;
		image_index = 0;
	}
	if (face=-1)
	{
		sprite_index = spr_slimeL;
		image_index = 0;
	}
}
if (global.colour=1)
{
	if (face=1)
	{
		sprite_index = spr_slimeR_red;
		image_index = 0;
	}
	if (face=-1)
	{
		sprite_index = spr_slimeL_red;
		image_index = 0;
	}
}
if (global.colour=2)
{
	if (face=1)
	{
		sprite_index = spr_slimeR_blue;
		image_index = 0;
	}
	if (face=-1)
	{
		sprite_index = spr_slimeL_blue;
		image_index = 0;
	}
}
if (global.colour=3)
{
	if (face=1)
	{
		if (grav > 0)
		{
			sprite_index = spr_slimeR_yellow;
			image_index = 0;
		}
		if (grav < 0)
		{
			sprite_index = spr_slimeR_yellowU;
			image_index = 0;
		}
	}
	if (face=-1)
	{
		if (grav > 0)
		{
			sprite_index = spr_slimeL_yellow;
			image_index = 0;
		}
		if (grav < 0)
		{
			sprite_index = spr_slimeL_yellowU;
			image_index = 0;
		}
	}
}


//dash
if (global.colour=2)
dash = keyboard_check_pressed(vk_shift);
else
dash=0;
dashDuration = max(dashDuration - 1, 0);
if ((dash) && (dashes > 0)) {
    dashDuration = 10;
    hsp = face * dashSpd;
	dir=face;
	dashes-=1;
	audio_play_sound(snd_whoosh, 0, 0);
}
if (place_meeting(x , y + 1, obj_wall))
dashes=dashMax;
if (dashDuration > 0) 
vsp = 0;


if (place_meeting(x+hsp, y, obj_wall))
{
    while(!place_meeting(x+face, y, obj_wall))
      x+=face;
      hsp=0;
}
x += hsp;

// Vertical movement
if (grav>0)
{
	if (global.colour=1)
	{
		if (place_meeting(x , y + sign(grav), obj_wall))
		jumps=jumpsmax;
		if ((key_jump=1) && (jumps > 0))
		{
			jumps-=1;
			vsp = -jumpSpeed;
		}
		if (jumps>0)
		jump=1;
	}
	if (place_meeting(x , y + sign(grav), obj_wall))
	{
		vsp = key_jump * -jumpSpeed;
	}
}
if (grav<0)
{
	if (place_meeting(x , y + sign(grav), obj_wall))
	{
		if (dashDuration <= 0)
		vsp = key_jump * jumpSpeed;
	}
}
    if (dashDuration <= 0)
	vsp += grav;
dir = sign(vsp);
if (place_meeting(x, y+vsp, obj_wall))
{
    while (!place_meeting(x, y+dir, obj_wall))
       y+=dir;
       vsp=0;
	   jump=1;
}
y+=vsp;

if (place_meeting(x, y, obj_button))
{
	if (keyboard_check(ord("Q")))
	global.open=true;
}
if (place_meeting(x, y, obj_squareButton))
{
	if (keyboard_check(ord("Q")))
	global.pressed=true;
}
if (place_meeting(x, y, obj_squareButtonTimed))
{
	if (keyboard_check(ord("Q")))
	global.timed=true;
}
if (global.pressed = true)
{
	if (global.noise = true)
	audio_play_sound(snd_laser, 0, 0);
}

//colour pads
if(place_meeting(x, y + sign(grav), obj_colourPad))
{
global.colour = 0;
global.green=1;
}
if(place_meeting(x, y + sign(grav), obj_colourPadR))
{
global.colour = 1;
global.red=1;
}
if(place_meeting(x, y + sign(grav), obj_colourPadB))
{
global.colour = 2;
global.blue=1;
}
if(place_meeting(x, y + sign(grav), obj_colourPadY))
{
global.colour = 3;
global.yellow=1;
}