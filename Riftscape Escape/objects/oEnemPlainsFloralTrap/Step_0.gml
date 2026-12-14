event_inherited();
if (brainDead) {
    exit;
}

if (!canSeePlayer) {
	enemSpeed = initalSpeed;
	if (xScaleBonus > 0) {
		xScaleBonus -= 0.1;
		yScaleBonus -= 0.1;
	}
} else if (canSeePlayer) {
	if (xScaleBonus < maxScaleBonus) {
		xScaleBonus += 0.01;
		yScaleBonus += 0.01;
		
	}
	enemSpeed = 0;
}
// countdown
if (shoot_cooldown > 0 && canSeePlayer) {
    shoot_cooldown -= 1+1*xScaleBonus;
	var dist = point_direction(x, y, oTruePlayer.x, oTruePlayer.y);
	time = (clamp(dist / bullet_speed, 0, 30))+18;
	targetDir = point_direction(x, y, oTruePlayer.x, oTruePlayer.y);
	image_angle = targetDir-90;
}

// fire when ready
if (shoot_cooldown <= 0) {
	enemSpeed = 0;
	chargeTime--;
	if (chargeTime <= 0) {
		bulletFire(x, y, targetDir, bullet_speed, damage, oBossBullet, id);
	chargeTime = chargeCooldown;
    shoot_cooldown = shoot_delay;
	}
}