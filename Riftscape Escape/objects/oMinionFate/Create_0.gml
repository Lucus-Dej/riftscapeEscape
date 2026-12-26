event_inherited()
targetList = ds_list_create()
minionSpeed = 65;
follow = oTruePlayer;
bulletCoolDown = global.bullet_delay*0.5;
minionCrownSpeedBonus = 0;
minionCrownDmgBonus = 0;
minionChaseSpeed = global.playerReality*1.3 + 6;
minionRealitySpeedBonus = 0;
bulletDelay = bulletCoolDown;
accelSpeed = 0;
rot = 12 + global.playerReality;
xTo = x;
yto = y
target = noone;
fire = false;
fateBullet = -1;
damageArray = [];
damageTimerArray = [];
dmgRefreshTime = 40;
primed = false;
baseDmg = global.playerDamage;
damage = baseDmg;

mode = fateMinionMode.idle;