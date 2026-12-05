global.isTutorial = false;
if(instance_exists(obj_blackScreen)) {
	obj_loadgame.loadSave = true
	obj_blackScreen.blackScreen = 1;
	obj_blackScreen.opacity = 0;
	obj_blackScreen.animation = "fade";
	alarm[0] = 1/obj_blackScreen.opacityRate;
}
else {
	room_goto(BoardRoom)
}