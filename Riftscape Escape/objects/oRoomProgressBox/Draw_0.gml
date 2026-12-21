draw_self();
draw_set_colour(c_white);
draw_set_font(fLevels);
draw_set_alpha(image_alpha)
if (doDraw != noone) {
	draw_text_ext_transformed(x - string_width(draw.title), y-sprite_height*0.4, draw.title, 4, 1024, 2, 2, 0);
	draw_text_ext_transformed(x - string_width(draw.tier), y-sprite_height*0.3, draw.tier, 4, 1024, 1.5, 1.5, 0);
	draw_text_ext_transformed(x - sprite_width*0.4, y-sprite_height*0.2, draw.currency, 4, 1024, 1.5, 1.5, 0);
	draw_text_ext_transformed(x, y+sprite_height*0.1, draw.tillNextLevel, 4, 1024, 1.5, 1.5, 0);
	var barLength = 256;
	draw_healthbar(x - barLength, y- sprite_height*0.03, x +barLength, y + sprite_height*0.03, draw.percent, c_black, c_aqua, c_blue, 0, true, true);
	
	var initYOffest = 128+64;
	var xScale = 12;
	var yScale = 1.25;
	var spacing = 48*yScale;
	
	for (var i = 0; i < 3; i++) {
		var yStart = y+initYOffest+spacing*i
		if (i < draw.tierNum) {
			draw_sprite_ext(sButtonLevel, 0, x, yStart, xScale, yScale, 0, c_white, 1)
			draw_text_ext_transformed(x - string_width(draw.descs[i]), yStart-30, draw.descs[i], 4, 1024, 2, 2, 0);
		} else {
			draw_sprite_ext(sButtonLocked, 0, x, yStart, xScale, yScale, 0, c_white, 1)
			draw_text_ext_transformed(x - string_width("LOCKED"), yStart-30, "LOCKED", 4, 1024, 2, 2, 0);
		}
	}
	//var yStart = y+initYOffest+spacing*4;
	//draw_sprite_ext(sButtonLevel, 0, x, yStart, 6, 1.5, 0, c_white, 1)
	//if (global.lifestats.dust > 0) {
	//	draw_text_ext_transformed(x - string_width(dustTxt), yStart-30, dustTxt, 4, 1024, 1, 1, 0);
	//}
	

	//draw_text_ext_transformed(x - string_width(draw.title) * 0.75, y-sprite_height*0.2, draw.title, 4, 1024, 1.5, 1.5, 0);
	//draw_text_ext_transformed(x - string_width(draw.title) * 0.75, y-sprite_height*0.2, draw.title, 4, 1024, 1.5, 1.5, 0);
}
draw_set_alpha(1)

