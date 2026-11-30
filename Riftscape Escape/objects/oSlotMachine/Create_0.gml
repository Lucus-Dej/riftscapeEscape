enum slotRarity {
	reallyGood,
	good,
	neutral,
	bad,
	reallyBad,
}
reallyGoodArray = ["newItem", "lotsPowerup"];
goodArray = ["specialRoomUp", "ranStatUp", "freePage", "freePowerupsSmall"];
neutralArray = ["dust", "itemForPowerups", "powerupsForItems", "freeCharge"];
badArray = ["ranStatDown", "xpDown", "dmgLmao"];
reallyBadArray = ["loseItem", "rune"];
reallyGoodCount = 96;
goodCount = 80;
neutralCount = 60;
badCount = 20;
reallyBadCount = 4;
rarity = slotRarity.neutral;
count = array_length(neutralArray);

rarityArray = ["test"];

collisionCooldown = 60;
collisionTimer = 0;
displayDuration = collisionTimer;
txt = "";

function cloneEffectArray (_sourceArray) {
	array_delete(rarityArray, 0, array_length(rarityArray))
	array_copy(rarityArray, 0, _sourceArray, 0, array_length(_sourceArray))
}