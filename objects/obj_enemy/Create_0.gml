maxHp = 6;
hp = 6;

path_start(pth_enemy,0.5,path_action_stop,true);

step = 0;

tilex = 0;
tiley = 0;

elevation = -1;
elevationIndex = 0;

depth = -20000;
depthIndex = 0;

effectOffsetx = 0;
effectOffsety = -16;

anchorx = x;
anchory = y - 16;

slowed = false;

vulnerableDuration = 0;
vulnerable = false;

damageModifier = 1;

dropsOrb = true;
generatesPower = true;

stopped = false;
oldSpeed = 0;

frontSprite = spr_enemy;
backSprite = spr_enemy;
orientedSprite = false;
basexScale = 1;

function take_damage(_dmg) {
	hp -= _dmg * damageModifier;
}