collected = false;

flash = 0;

maxLifespan = 600;
lifespan = maxLifespan;

speed = 0;

function move_gui_coords() {
	var _coords = get_gui_coords(x,y);
	x = _coords[0];
	y = _coords[1];
}

audio_play_sound(snd_orbspawn,0,false,,,PITCH);