if paused == true
{
if !surface_exists(paused_surf)
    {
    if paused_surf == -1
        {
        instance_deactivate_all(true);
		instance_create_layer(544, 448, "Pause", obj_play);
		instance_create_layer(128, 448, "Pause", obj_home);
		instance_create_layer(960, 448, "Pause", obj_levelMenu);
		instance_create_layer(265.5, 190, "Pause", obj_pausedText);
		instance_activate_object(obj_play);
		instance_activate_object(obj_levelMenu);
		instance_activate_object(obj_home);
        }
    paused_surf = surface_create(room_width, room_height);
    surface_set_target(paused_surf);
    draw_surface(application_surface, 0, 0);
    surface_reset_target();
    }
	else
    {
    draw_surface(paused_surf, 0, 0);
    draw_set_alpha(0.5);
    draw_rectangle_colour(0, 0, room_width, room_height, c_black, c_black, c_black, c_black, false);
    draw_set_alpha(1);
    draw_set_halign(fa_center);
    draw_set_halign(fa_left);
    }
}