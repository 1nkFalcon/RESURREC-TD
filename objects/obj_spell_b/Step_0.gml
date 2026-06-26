// Inherit the parent event
event_inherited();

if cooldown <= 0 {
	var _spellx = tilex;
	var _spelly = tiley;
	var _spellRange = range;
	var _spellDamage = 0.2;

	with obj_enemy {
		var _xdiff = tilex - _spellx;
		var _ydiff = tiley - _spelly;
		if (_xdiff * _xdiff + _ydiff * _ydiff <= _spellRange * _spellRange) {
			/*var _i = 0;
			while (_i < array_length(_enemiesInRange) && _enemiesInRange[_i].path_position > path_position) {
				_i++;
			}
			array_insert(_enemiesInRange,_i,id);*/
			take_damage(_spellDamage);
		}
	}
	cooldown = 30;
}

cooldown --;