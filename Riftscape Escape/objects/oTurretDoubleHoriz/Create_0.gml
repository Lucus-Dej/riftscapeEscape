event_inherited();
cooldown = 240;
if (global.difficulty == 1) {
	cooldown = 320;
} else if (global.difficulty >= 3) {
	cooldown = 200;
}
delay = cooldown;
type = TURRET_TYPE.NULL;
image_angle = 90;