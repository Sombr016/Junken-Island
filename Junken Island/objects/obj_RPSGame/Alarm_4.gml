///@description Takes the game back to the board and cleans up all used variables. Hopefully.

//Destroy both players.
instance_destroy(battlePlayer1);
instance_destroy(battlePlayer2);

//Set RPS players back to default, and move the players back to the board.
global.RPSPlayers = [-1,-1];
global.movePlayersBack = true;


//Access obj_boardGame to set the alarm to restart the boardGame.
if(instance_exists(obj_boardGame)) {
	with(obj_boardGame) {
		alarm[3] = other.startGameAgainTimer*(1/global.speedMult);
	}
}
//BLACKSCREEN NONSENSE
if(instance_exists(obj_blackScreen)) {
	obj_blackScreen.animation = "fade";
	obj_blackScreen.opacity = 1.5;
	obj_blackScreen.blackScreen = false;
}
if(global.isTutorial) {
room_goto(TutorialRoom);
}
else {
	room_goto(BoardRoom);
}