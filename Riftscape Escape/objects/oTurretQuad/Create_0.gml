event_inherited();
cooldown = 240;
if (global.difficulty == 1) {
	cooldown = 320;
} else if (global.difficulty >= 3) {
	cooldown = 200;
} 
cooldown *= 2;
delay = cooldown;
type = TURRET_TYPE.NULL;