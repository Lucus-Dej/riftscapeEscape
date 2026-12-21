global.gameSteps++;
restartRunKey = keyboard_check(ord("L"));
if (instance_exists(oTruePlayer)) {
	audio_listener_position(oTruePlayer.x, oTruePlayer.y, 0);
} else {
	audio_listener_position(x, y, 0);
}
if (restartRunKey) {
	restartRunCurrent++;
	if (instance_exists(oLightManager)) {
		oLightManager.darkLevelRestartMod += 0.01;
	}
	if (restartRunCurrent > restartRunTime) {
		quickRestart();
		restartRunCurrent = 0;
	}
} else {
	if (instance_exists(oLightManager)) {
		oLightManager.darkLevelRestartMod = 0;
	}
	
	restartRunCurrent = 0;
}
if (drawChallenge) {
	if (mouse_wheel_up()) {
		/*challengeMenu.currentIndex++;
		if (challengeMenu.currentIndex >= challengeMenu.challengeSize) {
			challengeMenu.currentIndex = 0;
		}*/
		challengeMenu.scrollTarget -= challengeMenu.challengeSpacing;
		
	}
	if (mouse_wheel_down()) {
		/*challengeMenu.currentIndex--;
		if (challengeMenu.currentIndex < 0) {
			challengeMenu.currentIndex = challengeMenu.challengeSize - 1;
		}*/
		challengeMenu.scrollTarget += challengeMenu.challengeSpacing;
	}
	challengeMenu.scrollTarget = clamp(challengeMenu.scrollTarget, 320, maxScroll);
	challengeMenu.scrollPosition += (challengeMenu.scrollTarget - challengeMenu.scrollPosition) * 0.2;
}

if (drawChallenge && array_length(global.metaChallengeArray.textBoxArray) > 0) {
	if (!instance_exists(challengeMenu.returnButton)) {
		challengeMenu.returnButton = instance_create_layer(display_get_gui_width()*0.275, 64, "Instances", oButtonStartMenu, 
			{buttonID: 8, image_yscale: 1.5, image_xscale: 4})
		challengeMenu.returnButton.drawText = "RETURN"; 
	}
	for (var i = 0; i < challengeMenu.challengeSize; i++) {
		var index = i + challengeMenu.currentIndex;
		if (index > challengeMenu.challengeSize-1) {
			index -= challengeMenu.challengeSize;
		}
		if (index < 0) {
			index += challengeMenu.challengeSize;
		}
		var textBox = global.metaChallengeArray.textBoxArray[index];
		//textBox.y = 160 - (i*-96)

	}
	
	if (instance_exists(challengeMenu.activeBox)) {
		var currentIndex = challengeMenu.activeBox.buttonID;
		var key = challengeMenu.challengeKeys[currentIndex];
		var challenge = global.metaChallengeArray.challenges[$ key];
		
		
		if (!instance_exists(challengeMenu.imageBox)) {
			challengeMenu.imageBox = instance_create_layer(display_get_gui_width()*0.75, display_get_gui_height()*0.4, "Instances", oChallengeMenuImgBox, {image_xscale: 8, image_yscale: 8})
		} else {
			var sprite = sMystery;
			var sIndex = 0;
			if (global.meta.challenges[$ key]) {
				sprite = challenge.spr;
				sIndex = challenge.sprIndex;
			}
			challengeMenu.imageBox.img = sprite;
			challengeMenu.imageBox.index = sIndex;
		}
		if (!instance_exists(challengeMenu.hintBox)) {
			challengeMenu.hintBox = instance_create_layer(display_get_gui_width()*0.75, display_get_gui_height()*0.8, "Instances", oChallengeMenuHintBox, 
			{image_xscale: 10, image_yscale: 1.5})
		} else {
			var txt = "";
			var newSpr = sButtonLevel;
			if (global.meta.challenges[$ key] || variable_struct_exists(global.lifestats.hintsBought, key)) {
			    txt = challenge.desc;
				newSpr = sChallengeTextbox;
			} else {
			    txt = challenge.hint;
			}
			challengeMenu.hintBox.drawText = txt;
			//challengeMenu.hintBox.sprite_index = newSpr;
		}
		if (!variable_struct_exists(global.lifestats.hintsBought, key) && !global.meta.challenges[$ key]) {
			if (!instance_exists(challengeMenu.buyBox)) {
				challengeMenu.buyBox = instance_create_layer(display_get_gui_width()*0.75, display_get_gui_height()*0.9, "Instances", oChallengeMenuBuyHintBox, 
				{image_xscale: 6, image_yscale: 1.5, key: key})
			} else {
				
				//challengeMenu.hintBox.sprite_index = newSpr;
			}
		} else if (instance_exists(challengeMenu.buyBox)) {
			instance_destroy(challengeMenu.buyBox)
		}
	}
}
if (drawRoomProgress) {
    var guiW = display_get_gui_width();
    var guiH = display_get_gui_height();
	

    for (var i = 0; i < roomMenu.roomCount; i++) {
        if (!instance_exists(roomMenu.buttons[i])) {
            var key = roomMenu.roomKeys[i];
            var currentRoom = roomMenu.roomData[$ key];

            var roomName = string(key);
			roomName = currentRoom.title;

            var buttonX = guiW * 0.2;

			var buttonSpacing = 96;
			var totalHeight = (roomMenu.roomCount - 1) * buttonSpacing;
			var startY = (guiH - totalHeight) * 0.5;

			var buttonY = startY + i * buttonSpacing;

            roomMenu.buttons[i] = instance_create_layer(buttonX, buttonY, "Instances", oButtonStartMenu, {
                    buttonID: i,
                    image_xscale: 8,
                    image_yscale: 1.5
                }
            )
            roomMenu.buttons[i].drawText = roomName;
        }
    }
	
	if (!instance_exists(roomMenu.returnButton)) {
		roomMenu.returnButton = instance_create_layer(display_get_gui_width()*0.275, 64, "Instances", oButtonStartMenu, 
			{buttonID: 8, image_yscale: 1.5, image_xscale: 4})
		roomMenu.returnButton.drawText = "RETURN"; 
	}
	
    // Check which room button is being hovered over
    
    for (var i = 0; i < roomMenu.roomCount; i++) {
        var button = roomMenu.buttons[i];

        if (instance_exists(button)) {
			with (button) {
				if (place_meeting(x, y, oMouseTracker)) {
	                other.roomMenu.activeIndex = i;
	                break;
	            }
			}
            
        }
    }



    // Display the information for the hovered room
    if (roomMenu.activeIndex != -1) {
        var key = roomMenu.roomKeys[roomMenu.activeIndex];
        var currentRoom = roomMenu.roomData[$ key];

        var roomName = string(key);

        roomName = currentRoom.title;
		
        var tier = currentRoom.tier;
		//show_debug_message(tier)
		var currency = currentRoom.howTo + string(currentRoom.amount);
		
        if (!instance_exists(roomMenu.infoBox)) {
            roomMenu.infoBox = instance_create_layer(guiW * 0.7, guiH * 0.3, "Instances", oRoomProgressBox, {
				image_xscale: 10,
                image_yscale: 6
            })
        }
		with (roomMenu.infoBox) {
			draw.key = key;
			draw.title = roomName;
			draw.tier = "Tier: "+string(tier);
			draw.currency = currency;
			draw.descs = currentRoom.descs
			draw.tierNum = tier;
			if (tier == 3) {
				draw.tillNextLevel = "Maximum Tier Aquired";
				draw.percent = 100;
			} else {
				var neededToNextTier = currentRoom.threshHolds[tier]-currentRoom.amount;
				draw.tillNextLevel = string(neededToNextTier) + " Until Next Tier";
				draw.percent = (currentRoom.amount/currentRoom.threshHolds[tier])*100
			}
			
		}
		if (!instance_exists(roomMenu.buyBox)) {
			roomMenu.buyBox = instance_create_layer(display_get_gui_width()*0.7, display_get_gui_height()*0.8, "Instances", oChallengeMenuBuyHintBox, 
			{image_xscale: 8.5, image_yscale: 1.5});
			roomMenu.buyBox.dustType = dustBuyType.roomUpgrades;
		} else {
			roomMenu.buyBox.buyID = key;
		}

    } else {
        if (instance_exists(roomMenu.infoBox)) {
            instance_destroy(roomMenu.infoBox);
            roomMenu.infoBox = noone;
        }
    }


} else {
    for (var i = 0; i < roomMenu.roomCount; i++) {
        if (instance_exists(roomMenu.buttons[i])) {
            instance_destroy(roomMenu.buttons[i]);
        }

        roomMenu.buttons[i] = noone;
    }

    if (instance_exists(roomMenu.infoBox)) {
        instance_destroy(roomMenu.infoBox);
        roomMenu.infoBox = noone;
    }

    roomMenu.activeIndex = -1;
}
if ((drawChallenge || drawRoomProgress)) {
	if (!instance_exists(dustBox)) {
		dustBox = instance_create_layer(display_get_gui_width()*0.1, display_get_gui_height()*0.07, "Instances", oMenuDustBox)
	}
} else if (instance_exists(dustBox)) {
	instance_destroy(dustBox)
}