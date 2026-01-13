if global.pause = true {
    paused = true;
}
    if paused == false
        {
        instance_activate_all();
        surface_free(paused_surf);
                paused_surf = -1;
		with(obj_play) instance_destroy();
		with(obj_levelMenu) instance_destroy();
		with(obj_home) instance_destroy();
        }
if global.pause = false
{
	paused = false
}
if paused == true
    {
    alarm[0]++;
    }
if (global.complete = true)
{
	if (room = Level1)
	{
		if (global.unlockedLevels <= 1)
		global.unlockedLevels ++;
	}
	if (room = Level2)
	{
		if (global.unlockedLevels <= 2)
		global.unlockedLevels ++;
	}
	if (room = Level3)
	{
		if (global.unlockedLevels <= 3)
		global.unlockedLevels ++;
	}
	if (room = Level4)
	{
		if (global.unlockedLevels <= 4)
		global.unlockedLevels ++;
	}
	if (room = Level5)
	{
		if (global.unlockedLevels <= 5)
		global.unlockedLevels ++;
	}
	if (room = Level6)
	{
		if (global.unlockedLevels <= 6)
		global.unlockedLevels ++;
	}
	if (room = Level7)
	{
		if (global.unlockedLevels <= 7)
		global.unlockedLevels ++;
	}
	if (room = Level8)
	{
		if (global.unlockedLevels <= 8)
		global.unlockedLevels ++;
	}
	if (room = Level9)
	{
		if (global.unlockedLevels <= 9)
		global.unlockedLevels ++;
	}
	if (room = Level10)
	{
		if (global.unlockedLevels <= 10)
		global.unlockedLevels ++;
	}
}

if (musicRoom = 1)
{
	if (global.music != 1)
	{
		audio_stop_sound(snd_levels);
		audio_stop_sound(snd_story);
		audio_play_sound(snd_menu, 0, 1);
		global.music = 1;
	}
}
if (musicRoom = 2)
{
	if (global.music != 2)
	{
		audio_stop_sound(snd_menu);
		audio_stop_sound(snd_levels);
		audio_play_sound(snd_story, 0, 1);
		global.music = 2;
	}
}
if (musicRoom = 3)
{
	if (global.music != 3)
	{
		audio_stop_sound(snd_menu);
		audio_stop_sound(snd_story);
		audio_play_sound(snd_levels, 0, 1);
		global.music = 3;
	}
}