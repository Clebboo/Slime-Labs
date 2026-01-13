if(global.timed = true)
{
	draw_set_color(c_maroon);
	var barWidth;
	barWidth=500;
	draw_rectangle(422, 30, 422+(timer/maxTime)*barWidth, 30+30, false);
	draw_set_color(c_black);
	draw_rectangle(422, 30, 422+barWidth, 30+30, true);
}