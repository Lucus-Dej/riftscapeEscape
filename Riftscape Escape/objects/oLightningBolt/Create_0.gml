damage = global.playerDamage*0.65
existence = 40;
damageArray = [];
damageTimerArray = [];
dmgRefreshTime = 60;
flash = 1;
audio_play_sound_at(aLightning, x, y, 0, global.maxHearingDist, global.dropOffStarting, global.audioMultiplier, false, 1, global.sfxAudio)