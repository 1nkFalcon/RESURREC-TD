collected = false;

flash = 0;

maxLifespan = 600;
lifespan = maxLifespan;

speed = 0;

function move_gui_coords() {
	var _camerax = camera_get_view_x(view_camera[0]);
	var _cameray = camera_get_view_y(view_camera[0]);
	
	var _cameraWidth = camera_get_view_width(view_camera[0])
	var _cameraHeight = camera_get_view_width(view_camera[0])
	
	var _guiWidth = display_get_gui_width();
	var _guiHeight = display_get_gui_width();
	
	x = (x - _camerax) * _guiWidth / _cameraWidth;
	y = (y - _cameray) * _guiHeight / _cameraHeight;
}

audio_play_sound(snd_orbspawn,0,false,,,PITCH);