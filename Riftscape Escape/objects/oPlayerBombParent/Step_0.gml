if (oItemManager.hasFireCharm) {
	var i = irandom_range(1, 40) + global.playerTime*0.6;
	if (i >= 40) {
		var fCount = 6;
		var spacing = 8;
		var startingAng = irandom_range(1, 360) - (spacing*fCount)/2;
		for (var f = 0; f < fCount; f++) {
			var ranSpeed = global.bullet_speed * (random_range(0.5, 1.5));
			fireFireFireCharm(x, y, startingAng, ranSpeed);
			startingAng += spacing;
		}
	}
}
if (oItemManager.hasLightningCharm) {
	var i = irandom_range(1, 40) + global.playerTime*0.6;
	if (i >= 40) {
		chainLightningAt(damage*0.1, id, , false)
	}
}

if (dragTimer > 0) {
    applyDrag(dragPower, dragDir, oWalls);
    dragTimer--;

    if (dragTimer <= 0) {
        path_timer = 0;
    }
}