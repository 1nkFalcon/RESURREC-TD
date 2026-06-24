mouseTilex = -1;
mouseTiley = -1;

//with obj_block_base {
//	sprite_index = spr_block_base
//}
var _coords = get_grid_coords(mouse_x,mouse_y);
if instance_exists(_coords[2]) {
	with _coords[2] {
		base_sprite = spr_block_base_b
		spr_custom = -1;
	}
}

if step % 30 == 0 {
	instance_create_depth(0,0,0,obj_enemy)
}

step++;