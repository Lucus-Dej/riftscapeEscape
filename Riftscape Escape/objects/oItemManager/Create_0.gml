searchItem = false;
runeCheck = false;
ritualRerollAvailable = false;
luck10Check = false;
itemsBought = 0;
enum itemSearchType {
	boss,
	simple,
	rune,
	foolsGold,
	iceSoup,
	random,
	basic,
}

enum slotRarity {
	reallyGood,
	good,
	neutral,
	bad,
	reallyBad,
}

doBrain = false;
bossSearch = false;
brainNum = -99999;
bigBrainNum = -99999;
chosenList = noone;
luckBonus = 0;
if (global.difficulty == 4) {
	luckBonus = -6;
}
harvestBlockerCount = 0;
lastBlocker = noone;
global.chargeItem = noone;
global.itemCharges = 0;
global.currentCharges = 0;
global.itemClearNum = 0;
sacDaggerPenalty = 1;
sacDaggerBonus = 1;
simpleMin = 0;
simpleMax = 0;
simplePool = 0;
connonMin = 0;
commonPool = 0;
commonMax = commonPool + simplePool;
rareMin = 0;
rarePool = 40;
rareMax = rarePool + commonMax;
powerfulMin = 0;
powerfulPool = 30; // 70
powerfulMax = powerfulPool + rareMax
mythicMin = 0;
mythicPool = 25; // 95
mythicMax = powerfulMax + mythicPool;
ultraMin = 0;
ultraPool = 20; // 115
ultraMax = mythicMax + ultraPool;
displayItemDuration = 90;
displayItemTimer = 0;
itemDesc = "placeholder";
itemDescLength = string_length(itemDesc);
currentChargeRaritySpr = noone;
rarity = 0;
randomise();

// rare passive
hasMetalDetector = false;
hasBrokenMagnet = false;
hasRifterBloodSample = false;
hasPropheticRune = false;
hasBottledLightning = false;
hasAntidote = false;
hasOilBarrel = false;
hasIceSoup = false;
iceSoupTriggered = false;
hasRareSeed = false;
hasHammer = false;
runeItemList = ds_list_create();
runeItemCopy = ds_list_create();
simpleItemList = ds_list_create();
simpleItemCopy = ds_list_create();
commonItemList = ds_list_create();
commonItemCopy = ds_list_create();
rareItemList = ds_list_create();
rareItemCopy = ds_list_create();
powerfulItemList = ds_list_create();
powerfulItemCopy = ds_list_create();
mythicItemList = ds_list_create();
mythicItemCopy = ds_list_create();
ultraItemList = ds_list_create();
ultraItemCopy = ds_list_create();
validItemLists = ds_list_create();
masterItemList = ds_list_create();
masterItemCopy = ds_list_create();
dustCount = 0;
bookList = ds_list_create()
ds_list_add(bookList, oFreedom, oFoolsGold, oDeathBook, oDictionaryCharge, oCriminalRecord,
	oBlackHoleCharge, oHarvestBook, oDreamsBook, oThePathForward);
item = oEnemSpider;
// freedom, death, black hole, harvest, dreams
// due to challenges: fools gold, dictionary, path forward
itemList = [];
rarityList = [];
raritySpriteList = [];
flash = 0;
tempFlash = 0;
shouldFlash = true;
flashRate = 0.05;
pageArray = [oFreedomPage, oDeathPage, oBlackHolePage, oHarvestPage, oDreamsPage, 
	oCriminalRecordPage, oPocketCasinoPage, oConductivityDummiesPage]

ds_list_add(runeItemList, oBloodCharm, oPoisonCharm, oIceCharm, oLightningCharm, oFireCharm, 
	oHeartPendent, oLaserPointer, oUnstableEnergy, oDirectorsNote, oDoubleOrNothing, oSlotCoin,
	oRuneCoin, oArenaCoin, oPurificationCoin, oShopCoin, oRitualCoin, oConfluxCoin, oBloodTransfusion);

ds_list_add(simpleItemList, oBloodySkull, oPottedPlant, oDeformedBrain,oTornPainting,oBurntBook,oBlueprint);

ds_list_add(commonItemList, oBrokenMagnet, oRadioactiveMaterial, oBottledLightning, oPocketCasino, oHarvestBook,
	oPropheticRune, oD2, oSmallSculpture, oBrokenBoomerang)
ds_list_add(rareItemList, oMetalDetector, oRifterBloodSample, oPlasmaOrb, 
	oAntidote, oWeightlessHourglass, oOilBarrel, oConductivityDummies,
	oCrackedEgg, oBlackHoleCharge, oBrokenBloodVial, oImageOfYou, oDirtyMirror);
ds_list_add(powerfulItemList, oElementalVortex, oYin, oYang, oFreedom, oStaticSocks, oCriminalRecord,
	oDeathBook, oMagnet, oBrainInAJar, oWhisperingCrystal, oBrokenSnowglobe, oMirrorShard);
ds_list_add(mythicItemList, oCondensedRift, oPetrifiedHeart, oMolotov,  oTesseract, oBloodyGem, 
oElectricKite, oGunpowder, oMetalOrb, oActionFigure);
ds_list_add(ultraItemList, oDreamsBook, oHauntedGravestone, oElectricDartGun, oPoorFingerPainting);

//item unlocks
if (global.meta.challenges.gotItemItemsPlus) {
	ds_list_add(powerfulItemList, oItemsPlus);
}
if (global.meta.challenges.gotItemReflectiveGem) {
	ds_list_add(commonItemList, oReflectiveGem);
}
if (global.meta.challenges.gotItemPaychecks) {
	ds_list_add(commonItemList, oIceSoup);
	ds_list_add(rareItemList, oWeeklyPaycheck);
}
if (global.meta.challenges.gotItemHammer) {
	ds_list_add(commonItemList, oHammer);
}
if (global.meta.challenges.gotItemRareseed) {
	ds_list_add(commonItemList, oRareSeed);
}
if (global.meta.challenges.gotItemGenStone) {
	ds_list_add(rareItemList, oGenStone);
}
if (global.meta.challenges.gotItemRifterBug) {
	ds_list_add(rareItemList, oRifterBug);
	rifterBugCheck = false;
} else {
	rifterBugCheck = true;
}

if (global.meta.challenges.gotItemPiggyBank) {
	ds_list_add(rareItemList, oPiggyBank);
}
if (global.meta.challenges.gotItemFlipside) {
	ds_list_add(rareItemList, oFlipsideBook);
	array_push(pageArray, oFlipsidePage);
}
if (global.meta.challenges.gotItemFlipside) {
	ds_list_add(rareItemList, oFoolsGold);
	array_push(pageArray, oFoolsGoldPage);
}
if (global.meta.challenges.gotItemHollowedDice) {
	ds_list_add(rareItemList, oHollowedDice);
}
if (global.meta.challenges.gotItemLilFurnace) {
	ds_list_add(powerfulItemList, oLilFurnacePickup);
}
if (global.meta.challenges.gotItemFallenCrown) {
	ds_list_add(powerfulItemList, oLostCrown);
}
if (global.meta.challenges.gotItemWaterdamagedNote) {
	ds_list_add(powerfulItemList, oWaterDamagedNote);
}
if (global.meta.challenges.gotItemTetheredSoul) {
	ds_list_add(powerfulItemList, oTetheredSoulPickup);
}
if (global.meta.challenges.gotItemGoldCoin) {
	ds_list_add(mythicItemList, oGoldCoin);
}
if (global.meta.challenges.gotItemSacDagger) {
	ds_list_add(mythicItemList, oSacDagger);
}
if (global.meta.challenges.gotItemSingularity) {
	ds_list_add(mythicItemList, oSingularity);
}
if (global.meta.challenges.gotItemDictionary) {
	ds_list_add(mythicItemList, oDictionaryCharge);
	array_push(pageArray, oDictionaryPage);
}
if (global.meta.challenges.gotItemPathForward) {
	ds_list_add(mythicItemList, oThePathForward);
	array_push(pageArray, oPathForwardPage);
}
if (global.meta.challenges.gotItemScytheDeath) {
	ds_list_add(ultraItemList, oHorseDeath);
}
if (global.meta.challenges.gotItemSickleFamine) {
	ds_list_add(ultraItemList, oHorseFamine);
}
if (global.meta.challenges.gotItemPestDagger) {
	ds_list_add(ultraItemList, oHorsePest);
}
if (global.meta.challenges.gotItemJavelinWar) {
	ds_list_add(ultraItemList, oHorseWar);
}
if (global.meta.challenges.gotItemSwordConquest) {
	ds_list_add(ultraItemList, oHorseConquest);
}
if (global.meta.challenges.beatRunWithKrostRune) {
	ds_list_add(runeItemList, oKrostEssence);
}
if (global.meta.challenges.beatRunWithVeriRune) {
	ds_list_add(runeItemList, oVeribroseEssence);
}
if (global.meta.challenges.beatRunWithAlextraRune) {
	ds_list_add(runeItemList, oAlextraEssence);
}
if (global.meta.challenges.beatRunWithTorzRune) {
	ds_list_add(runeItemList, oTorzolEssence);
}
if (global.meta.challenges.beatRunWithSifterRune) {
	ds_list_add(runeItemList, oSifterEssence);
}
if (global.meta.challenges.beatRunWithVirstRune) {
	ds_list_add(runeItemList, oVirstEssence);
}



ds_list_copy(runeItemCopy, runeItemList);
ds_list_copy(commonItemCopy, commonItemList);
ds_list_copy(simpleItemCopy, simpleItemList);
ds_list_copy(rareItemCopy, rareItemList);
ds_list_copy(powerfulItemCopy, powerfulItemList);
ds_list_copy(mythicItemCopy, mythicItemList);
ds_list_copy(ultraItemCopy, ultraItemList);


ds_list_clear(masterItemList);

var lists = [runeItemList, commonItemList, rareItemList, powerfulItemList, mythicItemList,ultraItemList, simpleItemList];
var totalItemCount = 0;
for (var i = 0; i < array_length(lists); i++) {
	var list = lists[i];
	totalItemCount += ds_list_size(list);
	for (var j = 0; j < ds_list_size(list); j++) {
		ds_list_add(masterItemList, list[| j]);
	}
}
show_debug_message("THERE ARE CURRENTLY "+string(totalItemCount)+" ITEMS ON THIS ACCOUNT")
ds_list_copy(masterItemCopy, masterItemList);

deniedItemArray = [];
virstTargetArray = [];
donArray = [];
searchItem = false;
dropID = noone;
brainTime = 60;

seedStart = false;
seedFailed = false;
seedCombatCheck = false

hasDeal = false;
rifterBugCheck = false;
piggyBankLuck = 1;
hasPiggyBank = false;
hasRadioactiveMaterial = false;
hasBottleOil = false;
hasD2 = false;
hasWeeklyPaycheck = false;
hasBloodyGem = false;
hasGenStone = false;
hasRifterBug = false;
hasSmallSculpture = false;
hasBloodVial = false;
sculptureActive = false;
sculptureTimer = 0;
snapshotSpeed = global.player_speed/oPlayerManager.sculptureBonus;
sculptureTimer = 0;
hasBrokenBoomerang = false;
hasWaterDamagedNote = false;
hasHollowedDice = false;
spawnSimple = false;
hasDirtyMirror = false;
hasReflectiveGem = false;
flagNextShopItemDiscount = false;
flagNextShopItemFree = false;
reflectiveGemLuckBonus = 0;
reflectiveGemFlag = false;
show_debug_message("ItemManager CREATED in room: " + string(room));

// powerful passiv
portalbook = {
	portal1: noone,
	portal2: noone
}
hasItemsPlus = false
hasElementalVortex = false;
hasCrystalIce = false;
hasCrystalFire = false;
hasCrystalPois = false;
hasCrystalBlood = false;
hasCrystalLightning = false;
elementalAuraKillThreshold = 400;
elementalAuraPointsOnKill = 50;
elementalAuraPoints = 0;
hasPlasmaOrb = false;
hasYin = false;
hasYang = false;
hasConRift = false;
hasMolotov = false;
hasDoubleOrNothing = false;
hasStaticSocks = false;
hasWeightlessHourglass = false;
hasCrackedEgg = false;
hasActionFigure = false;
actionFigurePower = 0
actionFigureTargetX = 0;
actionFigureTargetY = 0;
hasLostCrown = false;
hasHeartPendent = false;
hasLilFurnace = false;
hasFoolsGold = false;
hasBookFreedom = false;
freedomFlyFlag = false;
yinFireRateBonus = 0;
effectiveYinBonus = 0;
effectiveYangBonus = 0;
yangDmgBonus = 0;

hasGoldCoin = false;
foolsGoldItem = noone;
foolsGoldTimer = 1;
hasSingularity = false;
hasMagnet = false;
hasMirrorShard = false;
hasMetalOrb = false;
hasGunpowder = false;
hasImageOfYou = false;

hasSifterEssence = false;
sifterLinkArray = [];
sifterLinks = [];
sifterEssenceRange = 240;
sifterEssenceDmg = global.playerEssence/20;
sifterCooldown = 60;
sifterTimer = sifterCooldown;
hasAlextraEssence = false;
alextraTimer = 360;
alextraCooldown = 360;
alextraEntry = [];
alextraDone = [];
hasTorzolEssence = false;
hasVirstEssence = false;
hasVeribroseEssence = false;
torzTimer = 0;
torzCooldown = 60;
veriFlagTP = false;
veriRoom = veribroseItemRoom;
savedRoom = noone;
hasKrostEssence = false;
hasBloodTranfusion = false;

//mythic passive
hasLaserPointer = false;
hasHauntedGravestone = false;
hasPetrifiedHeart = false
hasTesseract = false;
hasTetheredSoul = false;
hasBrokenSnowglobe = false;
hasUnstableEnergy = false;
hasDartGun = false;

hasIceCharm = false;
hasLightningCharm = false;
hasFireCharm = false;
hasPoisonCharm = false;
hasBloodCharm = false;

hasShopCoin = false;
hasArenaCoin = false;
hasRitualCoin = false;
hasConfluxCoin = false;
hasRuneCoin = false;
hasPurificationCoin = false;
hasSlotCoin = false;

hasHorseWar = false;
hasHorseDeath = false;
hasHorseFamine = false;
hasHorsePest = false;
hasHorseCon = false;

conquestPower = 0;
