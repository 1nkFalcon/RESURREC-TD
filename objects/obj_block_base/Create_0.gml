perlin_choice = function(_x,_y) {
	return irandom(1);
}

tilex = 0;
tiley = 0;
tilez = irandom(3);

z = 0;

init = false;

tileType = 0;

if !variable_global_exists("BlockTextureGroups") {
	global.BlockTextureGroups = [
		[spr_block_a_0,spr_block_a_1],
		[spr_block_c_0],
		[spr_block_b_0],
		[spr_block_d_0]
	]
}

placeable = false;

base_sprite = 0;

spr_custom = -1;

attachedTower = noone;