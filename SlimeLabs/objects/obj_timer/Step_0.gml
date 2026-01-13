if (global.timed = true)
{
	if (timer > 0)
	{
		timer=timer-delta_time/1000000;
		global.pressed=true;
	}
	else
	{
		timer=0;
		global.pressed=false;
		global.timed=false;
		timer=maxTime;
	}
}