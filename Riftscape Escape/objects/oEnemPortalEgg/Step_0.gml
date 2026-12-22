existance--;
if (existance <= 0 && instance_exists(Manager)) {
	var enem = instance_create_layer(Spawner.x, Spawner.y, "Instances", enemHatchling);
	enem.RoomID = RoomID;
	enem.Manager = Manager;
	if (challengeEgg) {
		enem.xp *= 1.25;
	}
	if (bossEgg) {
		enem.xp *= 2.5;
		bossMod(enem);
	}
	if (room == tutorial) {
		enem.enemyHP /= 5;
		enem.xp *= 6000;
	}
	if (Manager.object_index == oWavebasedManager && !bossEgg) {
		enem.xp *= 0.85;
	}
	
	instance_destroy();
}