if (tempEnem) {
	exit;
}
// Inherit the parent event
event_inherited();

if (count > 0) {
	count--;
	for (var i = 0; i < count; i++) {
		var spawn = instance_create_layer(x, y, "Instances", oEnemRifterSpider)
		spawn.xp = 0;
		spawn.baseXscale = baseXscale - 0.1;
		spawn.xScaleBonus = xScaleBonus;
		spawn.yScaleBonus = yScaleBonus;
		spawn.baseYscale = baseYscale - 0.1;
		spawn. enemyHP*=0.4;
		spawn.count = count;
		spawn.damage = damage*0.8;
	}
	
}