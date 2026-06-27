global.guiMousex = 0;
global.guiMousey = 0;

enum InteractionLayers {
	Game,
	Wheel,
	Tutorial
}

global.interactionLayer = InteractionLayers.Game;

global.TileWidth = 16;
global.TileLength = 8;
global.TileHeight = 14;

global.WorldTileWidth = ceil(room_width / global.TileWidth)
global.WorldTileLength = ceil(room_height / global.TileLength)

enemyMouseBuffer = 0.8;
enemyWorldBuffer = 512;

global.SpriteShadow = spr_block_shadow;

for (var _i = 0; _i <= global.WorldTileWidth; _i += 2) {
		for (var _j = 0; _j <= global.WorldTileLength; _j += 2) {
		with instance_create_depth(0,0,0,obj_block_base) {
			tilex = _i;
			tiley = _j;
		};
		with instance_create_depth(0,0,0,obj_block_base) {
			tilex = _i + 1;
			tiley = _j + 1;
		}
	}
}

with obj_block_base {
	event_user(0)
}

var _invisibleLayers = ["Tiles_Type","Tiles_Elevation","Decals"]
for (var _i = 0; _i < array_length(_invisibleLayers); _i++) {
	layer_set_visible(layer_get_id(_invisibleLayers[_i]),false)
}

mouseTilex = -1;
mouseTiley = -1;

//show_debug_message(layer_get_all_elements(layer_get_id("Decals")))

var _decalsLayer = layer_get_id("Decals")
var _decals = layer_get_all_elements(_decalsLayer);

for (var _i = 0; _i < array_length(_decals); _i++) {
	with instance_create_depth(0,0,0,obj_decal) {
		x = layer_sprite_get_x(_decals[_i])
		y = layer_sprite_get_y(_decals[_i])
		y -= grid_elevation_get_point(x,y);
		sprite_index = layer_sprite_get_sprite(_decals[_i])
	}
}

with obj_decal {
	event_user(0)
}

instance_create_depth(0,0,0,obj_controller);
instance_create_depth(0,0,0,obj_tutorial);

if !variable_global_exists("Setup") {
	var _pathCount = path_get_number(pth_enemy);

	var _lay_id = layer_get_id("Tiles_Elevation");
	var _map_id = layer_tilemap_get_id(_lay_id);

	var _pathLength = path_get_length(pth_enemy)

	global.PathElevationChanges = [];
	var _lastElevation = -1;

	for (var _i = 0; _i < _pathLength; _i += 4;) {
		var _progress = _i/_pathLength
		var _x = path_get_x(pth_enemy,_progress);
		var _y = path_get_y(pth_enemy,_progress);
		var _currentElevation = grid_elevation_get_point(_x,_y);
		if _lastElevation != _currentElevation {
			array_push(global.PathElevationChanges,[_progress,_currentElevation]);
		}
		_lastElevation = _currentElevation;
	}

	for (var _i = 0; _i < _pathCount; _i++) {
		var _x = path_get_point_x(pth_enemy,_i)
		var _y = path_get_point_y(pth_enemy,_i)
		_y -= grid_elevation_get_point(clamp(_x,0,room_width),clamp(_y,0,room_height));
		var _spd = path_get_point_speed(pth_enemy,_i)
		path_change_point(pth_enemy,_i,_x,_y,_spd)
	}

	global.PathDepthChanges = [];
	var _lastDepth = -1;

	for (var _i = 0; _i < _pathLength; _i += 4;) {
		var _progress = _i/_pathLength
		var _x = path_get_x(pth_enemy,_progress);
		var _y = path_get_y(pth_enemy,_progress);
		var _gridPos = get_grid_coords(_x,_y+8)
		if instance_exists(_gridPos[2]) {
			var _currentDepth = _gridPos[2].depth-2;
			if _lastDepth != _currentDepth {
				array_push(global.PathDepthChanges,[_progress,_currentDepth]);
			}
			_lastDepth = _currentDepth;
		}
	}
}

highlightedBlocks = [];
highlightedColor = c_white;

playerEnergy = 0;
playerEnergyMax = 50;

function energy_modify(_amount) {
	if _amount > 0 {
		playerEnergy += _amount;
		playerEnergy = min(playerEnergyMax,playerEnergy);
	} else {
		if -_amount > playerEnergy {
			return false;
		}
		playerEnergy += _amount;
	}
	return true;
}

function tower_type(_sprite,_object,_name,_description,_icon,_range=10) constructor {
	sprite = _sprite;
	icon = _icon;
	object = _object;
	name = _name;
	description = _description;
	range = _range;
}

global.TowerTypes = [
	new tower_type(
		spr_tower_a,
		obj_tower_a,
		"Generator",
		"Generates energy from up to 10 nearby enemies.",
		spr_tower_a_icon),
	new tower_type(
		spr_tower_b,
		obj_tower_b,
		"Artillery",
		"Shoots at up to 3 nearby enemies, dealing low damage.",
		spr_tower_b_icon),
	new tower_type(
		spr_tower_c,
		obj_tower_c,
		"Tar Spiller",
		"Slows an area around a random enemy, slowing enemies.",
		spr_tower_c_icon),
	new tower_type(
		spr_tower_d,
		obj_tower_d,
		"Mortar",
		"Hits a random single enemy within range, dealing high damage on a long cooldown.",
		spr_tower_d_icon)
]

global.TowerQueue = [];

towerProgress = 0;
towerCount = 0;

function add_tower(_num) {
	array_push(global.TowerQueue,variable_clone(global.TowerTypes[_num]))
}

function spell_type(_sprite,_object,_name,_description,_range=10) constructor {
	sprite = _sprite;
	object = _object;
	name = _name;
	description = _description;
	range = _range;
}

global.SpellTypes = [
	new spell_type(
		spr_spell_a,
		obj_spell_a,
		"Boost",
		"Boosts nearby towers for a short duration."),
	new spell_type(
		spr_spell_b,
		obj_spell_b,
		"Fracture",
		"Deals damage in an area for a short duration."),
	new spell_type(
		spr_spell_c,
		obj_spell_c,
		"Cleave",
		"Deals damage equal to half of the enemy's current hp."),
	new spell_type(
		spr_spell_d,
		obj_spell_d,
		"Ruin",
		"Enemies within range take +50% damage for a short duration.")
]

global.SpellQueue = [];

spellProgress = 0;

function add_spell(_num) {
	array_push(global.SpellQueue,variable_clone(global.SpellTypes[_num]))
}

evilProgress = 0;

global.ParticleSystem = part_system_create()

//prt_main
var _ps = global.ParticleSystem;

// Spark
global.ParticleTypeElectric = part_type_create();
part_type_shape(global.ParticleTypeElectric, pt_shape_disk);
part_type_size(global.ParticleTypeElectric, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeElectric, 0.2, 0.2);
part_type_speed(global.ParticleTypeElectric, 5, 5.5, -0.2, 0);
part_type_direction(global.ParticleTypeElectric, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeElectric, 0.5, 270);
part_type_orientation(global.ParticleTypeElectric, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeElectric, $00D8FF, $FFE500, $00B2FF);
part_type_alpha3(global.ParticleTypeElectric, 1, 1, 0);
part_type_blend(global.ParticleTypeElectric, true);
part_type_life(global.ParticleTypeElectric, 10, 20);

// Trail
global.ParticleTypeTrail = part_type_create();
part_type_shape(global.ParticleTypeTrail, pt_shape_pixel);
part_type_size(global.ParticleTypeTrail, 1, 1, 0, 0);
part_type_scale(global.ParticleTypeTrail, 1, 1);
part_type_speed(global.ParticleTypeTrail, 1, 1.5, -0.1, 0);
part_type_direction(global.ParticleTypeTrail, 0, 360, 0, 0);
part_type_orientation(global.ParticleTypeTrail, 0, 360, 0, 0, false);
part_type_colour1(global.ParticleTypeTrail, $FFFFFF);
part_type_alpha3(global.ParticleTypeTrail, 1, 1, 0);
part_type_blend(global.ParticleTypeTrail, true);
part_type_life(global.ParticleTypeTrail, 60, 60);

// Fire
global.ParticleTypeFire = part_type_create();
part_type_shape(global.ParticleTypeFire, pt_shape_disk);
part_type_size(global.ParticleTypeFire, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeFire, 0.2, 0.2);
part_type_speed(global.ParticleTypeFire, 1, 1.5, -0.05, 0);
part_type_direction(global.ParticleTypeFire, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeFire, 0, 270);
part_type_orientation(global.ParticleTypeFire, 90, 270, 0, 0, false);
part_type_colour2(global.ParticleTypeFire, $423418, $17130C);
part_type_alpha3(global.ParticleTypeFire, 1, 1, 0);
part_type_blend(global.ParticleTypeFire, true);
part_type_life(global.ParticleTypeFire, 60, 180);

// Spark
global.ParticleTypeExplosion = part_type_create();
part_type_shape(global.ParticleTypeExplosion, pt_shape_disk);
part_type_size(global.ParticleTypeExplosion, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeExplosion, 0.2, 0.2);
part_type_speed(global.ParticleTypeExplosion, 5, 10.5, -0.05, 0);
part_type_direction(global.ParticleTypeExplosion, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeExplosion, 0.5, 270);
part_type_orientation(global.ParticleTypeExplosion, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeExplosion, $00D8FF, $FFE500, $00B2FF);
part_type_alpha3(global.ParticleTypeExplosion, 1, 1, 0);
part_type_blend(global.ParticleTypeExplosion, true);
part_type_life(global.ParticleTypeExplosion, 10, 20);

// Stim
global.ParticleTypeStim = part_type_create();
part_type_shape(global.ParticleTypeStim, pt_shape_disk);
part_type_size(global.ParticleTypeStim, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeStim, 0.2, 0.2);
part_type_speed(global.ParticleTypeStim, 2, 2.5, 0.1, 0);
part_type_direction(global.ParticleTypeStim, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeStim, 0, 270);
part_type_orientation(global.ParticleTypeStim, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeStim, $0000FF, $00FF11, $00B2FF);
part_type_alpha3(global.ParticleTypeStim, 1, 1, 0);
part_type_blend(global.ParticleTypeStim, true);
part_type_life(global.ParticleTypeStim, 60, 180);

// Cleave
global.ParticleTypeCleave = part_type_create();
part_type_shape(global.ParticleTypeCleave, pt_shape_disk);
part_type_size(global.ParticleTypeCleave, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeCleave, 0.2, 0.2);
part_type_speed(global.ParticleTypeCleave, 5, 5.5, -0.1, 0);
part_type_direction(global.ParticleTypeCleave, 45, 135, 0, 10);
part_type_gravity(global.ParticleTypeCleave, 0, 270);
part_type_orientation(global.ParticleTypeCleave, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeCleave, $FFFFFF, $00FFFF, $00FFFF);
part_type_alpha3(global.ParticleTypeCleave, 1, 1, 0);
part_type_blend(global.ParticleTypeCleave, true);
part_type_life(global.ParticleTypeCleave, 60, 180);

// Fire
global.ParticleTypeRuin = part_type_create();
part_type_shape(global.ParticleTypeRuin, pt_shape_disk);
part_type_size(global.ParticleTypeRuin, 0.1, 0.1, 0, 0);
part_type_scale(global.ParticleTypeRuin, 0.2, 0.2);
part_type_speed(global.ParticleTypeRuin, 2, 2.5, -0.1, 0);
part_type_direction(global.ParticleTypeRuin, 70, 110, 0, 30);
part_type_gravity(global.ParticleTypeRuin, 0, 270);
part_type_orientation(global.ParticleTypeRuin, 90, 270, 0, 0, false);
part_type_colour3(global.ParticleTypeRuin, $00D8FF, $0090FF, $00B2FF);
part_type_alpha3(global.ParticleTypeRuin, 1, 1, 0);
part_type_blend(global.ParticleTypeRuin, true);
part_type_life(global.ParticleTypeRuin, 60, 180);

step = 0;
gameTime = 0;

colorFootprintGood = 0x94ff8f;
colorFootprintBad = 0xff7a75;
colorRangeGood = 0xA1FFC0;
colorRangeBad = 0xFFA1A1;

playerLives = 100;

deathcard = -display_get_gui_height();
wincard = -display_get_gui_height();

gameEnd = false;

layer_set_visible("UILayer_1",true);

global.Setup = true;