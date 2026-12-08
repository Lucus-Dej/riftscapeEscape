enum slotRarity {
	reallyGood,
	good,
	neutral,
	bad,
	reallyBad,
}
reallyGoodArray = ["newItem", "lotsPowerup", "shatterRune", "maxHealthFull"];
goodArray = ["specialRoomUp", "ranStatUp", "freePage", "freePowerupsSmall", "freeReroll", "grantReroll"];
neutralArray = ["dust", "itemForPowerups", "powerupsForItems", "freeCharge", "maxHealthUp"]
badArray = ["ranStatDown", "xpDown", "dmgLmao"];
reallyBadArray = ["loseItem", "rune"];
reallyGoodCount = 100;
goodCount = 95;
neutralCount = 80;
badCount = 20;
reallyBadCount = 6;
rarity = slotRarity.neutral;
count = array_length(neutralArray);

rarityArray = ["test"];

failChance = 2.5;
exploded = false;

collisionCooldown = 60;
collisionTimer = 0;
displayDuration = collisionTimer;
txt = "";

function cloneEffectArray (_sourceArray) {
	array_delete(rarityArray, 0, array_length(rarityArray))
	array_copy(rarityArray, 0, _sourceArray, 0, array_length(_sourceArray))
}