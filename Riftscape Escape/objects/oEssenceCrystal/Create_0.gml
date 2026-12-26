event_inherited()

damage = 0.6 + global.playerDamage * 0.6 + sqrt(global.playerEssence) * 1.1
chaseSpeed = (global.playerTime+global.playerThought)/2;
type = bombTypes.blood;