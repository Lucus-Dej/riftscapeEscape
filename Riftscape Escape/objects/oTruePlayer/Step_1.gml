
if (oPlayerManager.hasEssenceHusk) {
	inEssenceHuskCircle = false;
}
slowPenaltyPercent = 0;

var weightedSlows = [];
var percent = 100;
for (var i = array_length(slowArray) - 1; i >= 0; i--) {
	if (--slowTimerArray[i] <= 0) {
		array_delete(slowArray, i, 1);
		array_delete(slowTimerArray, i, 1);
		array_delete(slowMaxTimerArray, i, 1);
		array_delete(slowTargetArray, i, 1);
		continue;
	}
	percent = slowTimerArray[i] / slowMaxTimerArray[i];
	var weightedSlow = {
		penalty : slowArray[i],
		prioScore : slowArray[i] * power(percent, 1.5)
	};

	array_push(weightedSlows, weightedSlow);
	//array_push(weightedSlows,{penalty : slowArray[i], priority : slowArray[i] * power(percent, 1.5)});
}

array_sort(weightedSlows, function(a, b) {
    return b.prioScore - a.prioScore;
});

var weight = 1;

for (var i = 0; i < array_length(weightedSlows); i++) {
	slowPenaltyPercent += weightedSlows[i].penalty * weight * percent;
	weight *= 0.65;
}

slowPenaltyPercent = clamp(slowPenaltyPercent, 0, 95);

slowMult = (1 - slowPenaltyPercent / 100);