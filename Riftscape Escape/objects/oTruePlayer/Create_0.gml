inEssenceHuskCircle = false;
isLightExcluded = false;

slowPenaltyPercent = 0;
slowArray = [];
slowTimerArray = [];
slowMaxTimerArray = [];
slowTargetArray = [];
slowMult = 1;
hsp = 0;
vsp = 0;
immuneToContactDmg = false;
orbitCount = 0;
torzPower = 0;
hasDamaged = false;
inCircle = false;
visual = noone;
flash = 0;
damageArray = [];
damageTimerArray = [];
dmgRefreshTime = 40;
locked = false;
lockedTimer = 0;
trackerQueue = ds_queue_create();
trackerTimer = 0;
trackerDelay = 6;
trackerNodeLimit = 12;
if (oPlayerManager.hasVirstRune) {
	for (var i = 0; i < array_length(oItemManager.itemList); i++) {
		var byebyeItem = oItemManager.itemList[i];
		var r = findItemRarity(byebyeItem);
		refreshItem(r, byebyeItem)
		itemRemove(byebyeItem)
		var item = rollItem(true, itemSearchType.random);
		itemAdd(item);
		removeFromItemPool(item)
	}
}
runningTime = 0;
nearWallDist = -1;
line = instance_create_layer(x, y, "Instances", oLineCameraCheck);

if (oItemManager.hasRifterBug && !instance_exists(oRifterBugMinion)) {
	instance_create_layer(x, y, "Items", oRifterBugMinion);
}
