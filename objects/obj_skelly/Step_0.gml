wheelRotation += wheelSpeed;
wheelSpeed -= 0.01;

obj_ex.evilProgress += abs(wheelSpeed) / 10000;

if global.interactionLayer == InteractionLayers.Game && mouse_check_button_pressed(mb_left) && point_distance(wheelx,wheely,mouse_x,mouse_y) < 128 {
	wheelSpeed = max(-0.5,wheelSpeed);
}