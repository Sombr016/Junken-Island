//The two player decisions as to what object they threw (Rock, Paper, or Scissors)
RPSDecisions = ["Nothing","Nothing"];

//Checks to see if the RPS game is active.
isInRPS = false;


//See UE[0].
event_user(0);

if(instance_exists(obj_blackScreen)) {
	obj_blackScreen.blackScreen = false;
	obj_blackScreen.animation = "doorOpen";
	obj_blackScreen.startAnimation = true;
	obj_blackScreen.opacity = 1;
	obj_blackScreen.xLeft = -80*global.speedMult;
	obj_blackScreen.xRight = -80*global.speedMult;
	obj_blackScreen.yUp = 0;
	obj_blackScreen.movingRate = 20*global.speedMult;
}