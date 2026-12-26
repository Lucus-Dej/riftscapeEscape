iframe = 12;
pauseTime = 0;
canFriendlyFireOwner = false;
owner = noone;
rotate = false;
rotateSpeed = 0;
flash = 0;
canFlash = false;
flashRate = 0.1;
orbitAngle = 0;
orbitRadius = 0;
orbitCenter = self;
orbitCatchUpRate = 1;
ignorePlayerFrames = 0;
canBounce = false;
bounceTarget = noone;
ignoreWall = noone;
tracking = 0;
canAccel = false;
accelRate = 0.2;
canDecel = false;
decelRate = 0.2;
canHome = false;
homingTarget = noone;
homeDuration = 0;
homeSpeed = 0;
turnSpeed = 0;
isGhost = false;
existance = 300;
baseSpeed = 0;
currentSpeed = baseSpeed;
isGhosting = false;
decelLockedToZero = false;
dotTarget = noone;
dotDamage = 0;
dotTicks = 0;
dotDelay = 0;
type = dotType.poison;
source = 0;
inCircle = false;
solidBullet = false;
canExplode = false;
explodeObj = noone;
explodeTimer = 99;
canGrow = false;
growRate = 0;
doLineCollCheck = false;
hitPlayer = function () {
	other.flash = 1;
	instance_create_layer(x, y, "Instances", oBoom);
	if (oPlayerManager.dodgeLifeBonus > 0) {
		if (dotDamage > 0 && instance_exists(dotTarget)) {
			callDOT(dotTarget, dotDamage, dotTicks, dotDelay, type, source);
		}
		oPlayerManager.dodgeLifeBonus -= damage;
	} else {
		if (dotDamage > 0 && instance_exists(dotTarget)) {
			callDOT(dotTarget, dotDamage, dotTicks, dotDelay, type, source);
		}
		playerTakeDamage(damage);
		//global.player_health -= damage;
	}
	oPlayerManager.tookDamage = true;
	instance_destroy();
	z = 0;
	audio_play_sound_at(aBoom, x, y, z, 1, 1, 1, false, 0, global.sfxAudio)
}