if (tempEnem) {
	egg.diff = spawnWeight;
	instance_destroy();
}
doDot = false;
dotDmg = 0;
dotTicks = 0;
dotDelay = 0;
dotT = dotType.fire;
xScaleBonus = 0;
yScaleBonus = 0;
baseXscale = 1;
baseYscale = 1;
path = -1;
jabbed = false;
canPathfind = true;
damagedByArray = [];
links = [];
maxLinks = global.playerTime;
checkCircleFlag = false;
if (instance_exists(oCricleOfFate)) {
	with (oCricleOfFate) {
		if (!playerLeftCircle) {
			other.checkCircleFlag = true;
		}
	}
}
RoomID = 0;
damage = 0;
pathTarget = oTruePlayer;
target = oTruePlayer;
initalSpeed = 0;
speedBonus = 0;
tempSpeedMult = 1;
tempSlowMult = 1;

baseSpeed = 0;
enemSpeed = 0;

hasLimbs = false;
isLimb = false;
head = noone;
hostDmgResist = 1; // this num is multiplied for values, so 1 is nothing, 0.5 is half, etc
perfectParryTimer = 0;
Manager = noone;
invincible = false;
flying = false;
bossBarIndex  = 0;
isLightExcluded = false;
path_cooldown = 15;
path_timer = path_cooldown;
hasDamaged = false;
lastDamagedBy = noone;
dragTimer = 0;
dragPower = 0;
dragDir = 0;
targetResetTime = 60;
flash = 0;
canSeePlayer = false;
brainDead = false;
bossed = false;
contactIframe = 0;
contactIframeCount = 120;
contactDamage = 17.5;
primeContact = false;
startCount = false;
isBoss = false;
bossModApplied = false;
sub = false;
genHealth = 0;
// boss stats
hpMult = 1;
speedMult = 1;
dmgMult = 1;
cooldownMult = 1;
 enemyHP = 1;
damage = 1;
shoot_delay = 1;
pushTimer = 60;
denyHP = false;
event_inherited();
maxHP = 1;
maxHPSet = false;
respawnTimer = 30;
effectHorsePest = false;
bossRuneChecked = false;
slowPenaltyPercent = 0;
slowMult = 1;
slowArray = [];
slowTimerArray = [];
slowMaxTimerArray = [];
slowTargetArray = [];
slowPenaltyWashoff = 0;
healthTotal =  0;

