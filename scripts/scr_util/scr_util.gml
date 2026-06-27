function get_gui_coords(_x,_y) {
	var _camerax = camera_get_view_x(view_camera[0]);
	var _cameray = camera_get_view_y(view_camera[0]);
	
	var _cameraWidth = camera_get_view_width(view_camera[0])
	var _cameraHeight = camera_get_view_width(view_camera[0])
	
	var _guiWidth = display_get_gui_width();
	var _guiHeight = display_get_gui_width();
	
	_x = (_x - _camerax) * _guiWidth / _cameraWidth;
	_y = (_y - _cameray) * _guiHeight / _cameraHeight;
	
	return [_x,_y]
}