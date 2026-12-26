show_debug_message("SPAWNING BOMB")
if (oItemManager.hasLightningCharm) {
	instance_create_layer(x, y, "Items", oLightningCircle);
}
damage = 0;
target = instance_nearest(x, y, oEnemy);
chaseSpeed = (global.playerTime+global.playerThought)/2;
path = -1;
if (oPlayerManager.hasCrystalThought) {
	target = instance_nearest(x, y, oEnemy);
	if (instance_exists(target)) {
		pathfind(global.Grid, target, chaseSpeed, id);
	}
}
pathTimer = 10;
dragTimer = 0;
dragPower = 0;
enum bombTypes {
	basic,
	basicChild,
	blood,
	bloodChild,
}
type = bombTypes.basic;
