///Enemy Movement


// Horizontal movement
dir=Edir;
hsp = dir * moveSpeed;

if (place_meeting(x+hsp, y, obj_wall))
{
    while(!place_meeting(x+dir, y, obj_wall))
	{
      x+=dir;
	}
      hsp=0;
	  Edir=-Edir;
}
if (fear==1 && place_meeting(x, y+1, obj_wall)
&& !position_meeting(x+(sprite_width/2*Edir) + Edir, y+sprite_height/2+2, obj_wall))
{
	Edir=-Edir;
}
x += hsp;

// Vertical movement

    vsp += grav;
    
dir = sign(vsp);

if (place_meeting(x, y+vsp, obj_wall))
{
    while (!place_meeting(x, y+dir, obj_wall))
       y+=dir;
       vsp=0;
}
y+=vsp;