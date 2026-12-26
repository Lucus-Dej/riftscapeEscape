global.gameSeconds ++;
if (global.gameSeconds < 10) {
	displaySeconds = "0"+string(global.gameSeconds);
} else {
	displaySeconds = global.gameSeconds;
}
if (global.gameSeconds >= 60) {
	global.gameSeconds = 0;
	global.gameMinutes++;
	if (global.gameMinutes < 10) {
		displayMinutes = "0"+string(global.gameMinutes);
	} else {
		displayMinutes = global.gameMinutes;
	}
	
	if (global.gameMinutes >= 60) {
		global.gameMinutes = 0;
		global.gameHours++;
	}
}

global.time = string_format(global.gameHours, 2, 0) + ":" + string_format(displayMinutes, 2, 0) + ":" + string_format(displaySeconds, 2, 0);
alarm[0] = 60;
