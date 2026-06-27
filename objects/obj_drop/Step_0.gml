if !collected {
	if lifespan <= 0 {
		instance_destroy();
	}
	
	if global.interactionLayer == InteractionLayers.Game &&  point_distance(mouse_x,mouse_y,x,y) < 128 {
		collected = true;
		audio_play_sound(snd_orbget,0,false,,,PITCH);
		move_gui_coords();
	}
	
	flash += 2*pi/360*(maxLifespan-lifespan)/5;
	image_alpha = (1+sin(flash))/2
} else {
	direction = point_direction(x,y,obj_ui_bar_spell.x,obj_ui_bar_spell.y)
	speed += 0.2;
	if point_distance(x,y,obj_ui_bar_spell.x,obj_ui_bar_spell.y) <= speed {
		obj_game.spellProgress += 0.05;
		audio_play_sound(snd_orbcollect,0,false,,,PITCH);
		instance_destroy();
	}
	image_alpha = 1;
}

if obj_controller.orbsDespawn {
	lifespan--;
}