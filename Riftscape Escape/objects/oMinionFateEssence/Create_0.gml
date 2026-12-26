event_inherited()
targetList = ds_list_create()
minionSpeed = 65;
follow = oTruePlayer;
bulletCoolDown = global.bullet_delay*0.65;
minionCrownSpeedBonus = 0;
minionCrownDmgBonus = 0;
minionChaseSpeed = global.playerReality*0.9 + 5;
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
baseDmg = global.playerDamage*0.6;
damage = baseDmg;
mode = fateMinionMode.idle;
oPlayerManager.essenceMinionCount++