if(global.playerWon == 1) {
	sprite_index = spr_winscreen;
}
else {
	sprite_index = spr_losescreen;
}

if(instance_exists(obj_blackScreen)) {
	obj_blackScreen.blackScreen = false;
	obj_blackScreen.animation = "fade";
	obj_blackScreen.opacity = 1;
	obj_blackScreen.opacityRate = 0.02;
}