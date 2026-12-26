event_inherited()

damage = 0.3 + global.playerDamage * 0.4 + sqrt(global.playerEssence) * 1.1;
type = bombTypes.bloodChild;
chaseSpeed = (global.playerTime+global.playerThought)/10;
