anchorx = x;
anchory = y - 48;

var _enemiesInRange = [];

var _towerx = tilex;
var _towery = tiley;
var _towerRange = range;

if cooldown <= 0 {
	with obj_enemy {
		var _xdiff = tilex - _towerx;
		var _ydiff = tiley - _towery;
		if (_xdiff * _xdiff + _ydiff * _ydiff <= _towerRange * _towerRange) {
			var _i = 0;
			while (_i < array_length(_enemiesInRange) && _enemiesInRange[_i].path_position > path_position) {
				_i++;
			}
			array_insert(_enemiesInRange,_i,id);
			//image_blend = c_red;
		}
	}

	enemiesInRange = _enemiesInRange;
	
	attackFunction();
	
	cooldown = maxCooldown + irandom_range(-15,15);
}

if obj_controller.towersShoot {
	cooldown -= 1 + 3 * boostDuration;
	boostDuration -= 1/300;
	boostDuration = max(0,boostDuration);
}