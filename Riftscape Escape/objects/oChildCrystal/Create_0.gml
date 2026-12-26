event_inherited()
damage = 1.4 + global.playerDamage * 0.5 + sqrt(global.playerTime) * 1.1;
chaseSpeed = (global.playerTime+global.playerThought)/10;
type = bombTypes.basicChild;