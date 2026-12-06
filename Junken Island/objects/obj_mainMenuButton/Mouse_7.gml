global.isTutorial = false;
if(instance_exists(obj_blackScreen)) {
	obj_blackScreen.blackScreen = 1;
	obj_blackScreen.opacity = 0;
	obj_blackScreen.animation = "fade";
	obj_blackScreen.opacityRate = 0.03;
	alarm[0] = (1/obj_blackScreen.opacityRate + 20);
}
else {
	room_goto(MainMenu)
}