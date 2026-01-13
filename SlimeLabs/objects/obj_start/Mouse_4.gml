if (global.unlockedLevels = 0)
{
	room = Story_1
}
if (global.unlockedLevels = 1)
room = Level1;
if (global.unlockedLevels = 2)
room = Level2;
if (global.unlockedLevels = 3)
room = Level3;
if (global.unlockedLevels = 4)
room = Level4;
if (global.unlockedLevels = 5)
room = Level5;
if (global.unlockedLevels = 6)
room = Level6;
if (global.unlockedLevels = 7)
room = Level7;
if (global.unlockedLevels = 8)
room = Level8;
if (global.unlockedLevels = 9)
room = Level9;
if (global.unlockedLevels >= 10)
room = Level10;
audio_play_sound(snd_pause, 0, 0);