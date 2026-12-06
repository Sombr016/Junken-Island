if(alarm[0] < 0) {
	alarm[0] = 5;
}

if(image_alpha < 1) {
	image_alpha = image_alpha + 0.05;
}

if(room == BattleRoom) {
	instance_destroy();
}