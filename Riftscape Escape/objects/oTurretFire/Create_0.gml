event_inherited();
cooldown = 90;
if (global.difficulty == 1) {
	cooldown = 180
} else if (global.difficulty >= 3) {
	cooldown = 60;
} 
delay = cooldown;
type = TURRET_TYPE.NULL;
dir = irandom(360);
lineLength = 1280;
lineSpacing = 64;
damage = 18;
lineInterval = 1;
image_angle = dir-90;