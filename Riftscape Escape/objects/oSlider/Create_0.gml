depth = -9999
var left = x;
var setter = noone;
marker = 0;
if (controlsMusic) {
	setter = global.musicAudio;
	marker = 1;
} else if (controlsSFX) {
	setter = global.sfxAudio;
	marker = 2;
}
spawnX = left + (sprite_width * setter);



drawText = noone;
createChildSlider = function () {
	child = instance_create_layer(spawnX, y, "Instances", oButtonSlider, {ID: marker });
	display = true;
	child.owner = id;
	child.depth = -10000;
}
createChildSlider();