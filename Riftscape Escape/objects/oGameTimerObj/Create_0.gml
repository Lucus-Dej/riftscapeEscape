displaySeconds = "0"+string(global.gameSeconds);
displayMinutes = "0"+string(global.gameMinutes);

global.time = string_format(global.gameHours, 2, 0) + ":" + string_format(displayMinutes, 2, 0) + ":" + string_format(displaySeconds, 2, 0);

alarm[0] = 60;