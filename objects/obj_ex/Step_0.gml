mouseTilex = -1;
mouseTiley = -1;

//with obj_block_base {
//	sprite_index = spr_block_base
//}
var _coords = get_grid_coords(mouse_x,mouse_y);
if instance_exists(_coords[2]) {
	_coords[2].sprite_index = spr_block_base_b
}