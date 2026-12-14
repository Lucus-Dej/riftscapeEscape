var aim = oPlayer.image_angle;
image_angle = aim  - 90;

if (oItemManager.hasBloodCharm) {	
	var spill = instance_create_layer(x, y, "Items", oBloodSpill)
	spill.dmg = damage;
	var scale = random_range(0.5, 0.75);
	scale = (image_xscale*0.5)*scale;
	spill.image_xscale = scale;
	spill.image_yscale = scale;
}



if (currentJabRadius < maxJabRadius && !flipped) {
	currentJabRadius += increaseRate;
	//increaseRate++;
	if (currentJabRadius >= maxJabRadius) {
		increaseRate = -4;
		maxJabRadius = -32;
		flipped = true;
	}
} else if (currentJabRadius > maxJabRadius && flipped) {
	currentJabRadius += increaseRate;
	increaseRate--;
	if (currentJabRadius <= maxJabRadius) {
		instance_destroy()
	}
}
//currentJabRadius = lerp(currentJabRadius, orbitTargetRadius, 0.1);

x = oTruePlayer.x + lengthdir_x(currentJabRadius, aim);
y = oTruePlayer.y + lengthdir_y(currentJabRadius, aim);