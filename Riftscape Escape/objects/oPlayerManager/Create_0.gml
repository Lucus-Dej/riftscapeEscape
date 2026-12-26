
show_debug_message(irandom(100));
show_debug_message(irandom(100));
show_debug_message(irandom(100));

flash = 0;
tempFlash = 0;
flashRate = 0.05;
global.playerFate = 1; //damage
global.playerReality = 1; //speed
global.playerThought = 1; //cooldown
global.playerLife = 1; //health
global.playerTime = 1; //luck
global.playerEssence = 1; //lifesteal
event_user(0);
global.damageNumbers = [];
global.playerContactDmg = false;
global.playerCanFly = false;
global.Grid = mp_grid_create(0,0, room_width/ 32, room_height/32, 32, 32);
mp_grid_add_instances(global.Grid, oSuperwalls, true);
mp_grid_add_instances(global.Grid, oIndestructable, true);
global.damageCheck = false;
global.flyGrid = mp_grid_create(0,0, room_width/ 32, room_height/32, 32, 32);
mp_grid_add_instances(global.flyGrid, oIndestructable, true)
lastDamaged = noone;
//weird enemy / damage stuff
tookDamage = false;
incombat = false;
lastKilled = noone;
lastKilledX = 0;
lastKilledY = 0;
fireRate = 0;
fireRateCap = 10;
global.bossBarCount = 0;
global.activeRoom = false;
global.initEvilRoom = false;
bloodyGemCooldown = 12;
bloodyGemTimer = bloodyGemCooldown;
trueCrit = false;
gridDebugPressed = keyboard_check_pressed(vk_decimal)
toggleGrid = false;



iframes = 0;
if (global.difficulty == 1) {
	iframeTotal = 60;
} else if (global.difficulty == 2) {
	iframeTotal = 40;
} else if (global.difficulty >= 3) {
	iframeTotal = 24;
}


	
	
	


global.activeEssenceClones = 0;

enum fateMinionMode {
	idle,
	primed,
	attacking,
	returning,
	recharging
}
swordJabTimerArray = [];
swordJabObjArray = [];
swordJabDuration = 600;
swordReleaseTime = 11;
swordHoldCount = 0;
// health stuff
healthTotal = 100;
max_hp = healthTotal;
uiHealth = 100;
healthRatio = 1;
overhealthSuperCooldown = 1800;
overhealthSuperTotal = overhealthSuperCooldown;
overhealthEffec = 0;
overhealthCooldownUI = 0;
overhealthSuperTimer = 2100;
if (global.difficulty == 1) {
	overhealthSuperTimer = 208 - global.playerEssence*8
} else if (global.difficulty == 2) {
	overhealthSuperTimer = 405 - global.playerEssence*5
} else if (global.difficulty >= 3) {
	overhealthSuperTimer = 605 - global.playerEssence*5
}
overhealthTimer = 20;
overhealthCooldown = overhealthTimer;
overHealthOverheated = false
overheatBar = noone;
overhealthFlag = true;

//xp
xpMult = 1;
if (global.difficulty == 4) {
	xpMult = 0.75;
}
xpTotal = 0;
xpLevel = 1;
totalXP = 0;
xpProgress = 200;
xpUI = 100;
overXP = 0;
canLevel = false;
levelKey = "Tab";
levelPressed = false;
leveling = false;
doneLeveling = false;
levelsPending = 0;
inLevelMenu = false;
levelMenuLayer = "levelingMenu";
inTokenMenu = false;
tokenMenuLayer = "tokenMenu";
checkTokenMenu = layer_get_visible(tokenMenuLayer);
checkLevelLayer = layer_get_visible(levelMenuLayer);


startX = 22;
startY = 48;
yIncrement = 10;
spacing = 28;

abilityActive = [initate_sword, initDodge, initCrystal, initCircle, initHusk];

abiltyCharge = [sword_charge, dodgeCharge, crystalCharge, circleCharge, huskCharge];

abilityKey = ["Right Click", dodgeKey, crystalKey, circleKey, huskKey];

spriteCharging = [10, 4, 8, 0, 6];
spriteReady = [11, 5, 9, 1, 7];

abilityColor = [c_blue, c_orange, c_aqua, c_aqua, c_purple];




//basic player stat calcs
staticItemDmgPercent  = 1;
superCoolCooldownBonus = 0;
cooldownRate = 0;
baseCooldown = global.playerThought;
statCooldown = 0;
overHealthCooldownBuff = 0;
tesseractSpeedBonus = 0;
krostEssenceSpeedBouns = 0;
deltaItemBuff = 0;
global.playerInvis = false;
invisTimer = 0;
enum damageType {
	playerFire,
	playerPois,
	playerIce,
	playerBlood,
	playerLightning,
	
	dotFire,
	dotPois,
	dotBlood,
	dotIce,
	dotLightning,
	
	sword,
	dodge,
	husk,
	bomb,
	torzMinion,
	
	basic,
	contact,
	
	enemHoming,
}

global.contactDmg = 0;
dodgeContactDmg = 0;
addHPBonus = 0;
baseSpeed = 8.5;
statSpeed = 0;
dodgeSpeed = 0;
overHealthSpeedBonus = 0;
circleDmgBonus = 1;
global.bullet_delay = 30;
baseBulletDelay = global.bullet_delay;
overHealthBulletDelay = 0;
statBulletDelay = 0;
statBulletDebuff = 0;

baseDamage = 0.95;
fateDamageBuff = 0;
overHealthDamageBuff = 0;

global.healthPenalty = 1;
global.playerSpeedPenalty = 0;
global.player_speed = baseSpeed;
global.playerSword = false;
global.playerKilled = false;
global.grid_cool = false;
global.lifesteal = global.playerEssence/10;
global.tempHP = 0;
global.playerDamage = 0;
global.upLife = false;
global.playerSpawned = false;
global.bigGo = "up";
global.bullet_cooldown = 0;
global.chosenBullet = oBullet;
global.explosionBullet = oBoom;
global.bullet_speed = 5+ global.playerReality;

lifeLeveled = 0;
fateLeveled = 0;
thoughtLeveled = 0;
timeLeveled = 0;
realityLeveled = 0;
essenceLeveled = 0;

canRich = false;
canPierce = false;
inOverhealth = false;
global.player_health = 100;
canDestroyRune = false;

//item specific things
boomerangDmg = 0;
directorsDebuff = 1;
hasBrainInAJar = false;
brainJarBonus = 1;
tesseractBonusDamage = 0;
sculptureBonus = 1;
tesseractSpeed = 0;


debug = false;
uiX = 16;
uiY = 192+64;
uiLine = 0;
resW = 1366;
resH = 768;

// level stuff
levelArray = [caves0, caves01, f3, desert0, desert01, d3, wasteland0, wasteland02, w1, plains0, plains01, p3, theEnd, itemRoom]
levelIndex = 0;
currentLevl = levelArray[levelIndex]
nextLevel = levelArray[levelIndex +1];
confluxCost = 2;
xpThreshdolds = [200];

//rune stuff
validRuneArray = [oWarRune, oDeathRune, oFamineRune, oPestRune, oBloodRune, oPowerUpRune, oBossRune, oTrapRune, oVeribroseRune, oVirstRune, oTorzolRune, oAlextraRune, oKrostRune, oSifterRune, oLifestealRune, oOverhealthRune, oBulletRangeRune, oBossDropRune, oExplosiveRune, oLuckRune, oXPReducedRune];
spawnedRuneArray = [];
activeRuneArray = [];
hasWarRune = false;
hasDeathRune = false;
hasFamineRune = false;
hasPestRune = false;
hasConquestRune = false;
hasBloodRune = false;
hasFirstPRune = false;
hasHauntedRune = false;
hasItemDenyRune = false;
hasPowerUpRune = false
hasBossRune = false;
hasTrapRune = false;
hasKrostRune = false;
hasAlextraRune = false;
hasVirstRune = false;
hasTorzolRune = false;
hasSifterRune = false;
hasVeribroseRune = false;
hasLifestealRune = false;
hasOverhealthRune = false;
hasBulletRangeRune = false;
hasBossDropRune = false;
hasExplosiveRune = false;
hasLuckRune = false;
hasXPRune = false;
virstRuneSavedItem = noone;
hasSifterRune = false;
displayRuneDuration = 0;
runeTxt = "";
xpRuneReduction = 1;
krostRuneDebuff = 1;
lockAbilities = false;
decayAbilites = false;
siferRunePauseCooldown = 180;
sifterRunePauseTimer = 0;
bloodRuneCooldown = 16;
bloodRuneTimer = 0;


hpSoftCap = max_hp;

global.specialRoomBonus = {
	allRooms: 0,

	rune: 0,
	pure: 0,
	ritual: 0,
	arena: 0,
	shop: 0,
	slots: 0,

	conflux: 0,
}
