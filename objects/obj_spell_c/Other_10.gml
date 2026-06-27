// Inherit the parent event
event_inherited();

var _spellx = tilex;
var _spelly = tiley;
var _spellRange = range;

with obj_enemy {
	var _xdiff = tilex - _spellx;
	var _ydiff = tiley - _spelly;
	if (_xdiff * _xdiff + _ydiff * _ydiff <= _spellRange * _spellRange) {
		take_damage(hp / 2);
	}
}

truex = x;
truey = y - 64;

audio_play_sound(snd_cleave,0,false,,,PITCH);

var _holeTiles = find_tiles_radius(tilex,tiley,range-2);

for (var _i = 0; _i < array_length(_holeTiles); _i++) {
	var _tile = _holeTiles[_i];
	with instance_create_depth(0,0,0,obj_cleavezone) {
		x = _tile.x;
		y = _tile.y;
		depth = _tile.depth - 1;
		lifespan = (_tile.tilex - _spellx) + 10;
	}
}