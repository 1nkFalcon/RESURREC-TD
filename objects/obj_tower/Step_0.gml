var _enemiesInRange = [];

var _towerx = tilex;
var _towery = tiley;
var _towerRange = range;

if cooldown <= 0 {
	with obj_enemy {
		var _xdiff = tilex - _towerx;
		var _ydiff = tiley - _towery;
		if (_xdiff * _xdiff + _ydiff * _ydiff <= _towerRange * _towerRange) {
			array_push(_enemiesInRange,id);
			image_blend = c_red;
		}
	}

	enemiesInRange = _enemiesInRange;
	
	attackFunction();
	
	cooldown = maxCooldown;
}

cooldown--;