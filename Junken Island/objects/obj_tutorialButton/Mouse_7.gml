if(instance_exists(obj_blackScreen)) {
	global.isTutorial = true;
	obj_blackScreen.blackScreen = 1;
	obj_blackScreen.opacity = 0;
	obj_blackScreen.animation = "fade";
	alarm[0] = 1/obj_blackScreen.opacityRate;
}
else {
	global.isTutorial = true;
	room_goto(TutorialRoom);
}