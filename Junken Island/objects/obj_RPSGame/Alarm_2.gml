///@description Round Won Check.

//Checks to see who has won the round.


if RPSDecisions[0] == "Rock" && RPSDecisions[1] == "Scissors" { playersHealth[1]--; }
if RPSDecisions[0] == "Paper" && RPSDecisions[1] == "Rock" { playersHealth[1]--; }
if RPSDecisions[0] == "Scissors" && RPSDecisions[1] == "Paper" { playersHealth[1]--; }

if RPSDecisions[1] == "Rock" && RPSDecisions[0] == "Scissors" { playersHealth[0]--; }
if RPSDecisions[1] == "Paper" && RPSDecisions[0] == "Rock" { playersHealth[0]--; }
if RPSDecisions[1] == "Scissors" && RPSDecisions[0] == "Paper" { playersHealth[0]--; }


#region changing weights
if (!battlePlayer1.isPlayer) {
	switch(RPSDecisions[1]) {
		case "Rock":
			global.playerWeights[global.RPSPlayers[0]-1][0] = clamp((global.playerWeights[global.RPSPlayers[0]-1][0] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][1] = clamp((global.playerWeights[global.RPSPlayers[0]-1][1] + global.playerLearningRate[global.RPSPlayers[0]-1]),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][2] = clamp((global.playerWeights[global.RPSPlayers[0]-1][2] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			break;
		case "Paper":
			global.playerWeights[global.RPSPlayers[0]-1][0] = clamp((global.playerWeights[global.RPSPlayers[0]-1][0] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][1] = clamp((global.playerWeights[global.RPSPlayers[0]-1][1] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][2] = clamp((global.playerWeights[global.RPSPlayers[0]-1][2] + global.playerLearningRate[global.RPSPlayers[0]-1]),0,1);
			break;
		case "Scissors":
			global.playerWeights[global.RPSPlayers[0]-1][0] = clamp((global.playerWeights[global.RPSPlayers[0]-1][0] + global.playerLearningRate[global.RPSPlayers[0]-1]),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][1] = clamp((global.playerWeights[global.RPSPlayers[0]-1][1] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[0]-1][2] = clamp((global.playerWeights[global.RPSPlayers[0]-1][2] - global.playerLearningRate[global.RPSPlayers[0]-1]/2),0,1);
			break;
		default:
			show_debug_message("WEIGHTS WERE NOT CHANGED!");
	}
}
if (!battlePlayer2.isPlayer) {
	switch(RPSDecisions[0]) {
		case "Rock":
			global.playerWeights[global.RPSPlayers[1]-1][0] = clamp((global.playerWeights[global.RPSPlayers[1]-1][0] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][1] = clamp((global.playerWeights[global.RPSPlayers[1]-1][1] + global.playerLearningRate[global.RPSPlayers[1]-1]),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][2] = clamp((global.playerWeights[global.RPSPlayers[1]-1][2] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			break;
		case "Paper":
			global.playerWeights[global.RPSPlayers[1]-1][0] = clamp((global.playerWeights[global.RPSPlayers[1]-1][0] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][1] = clamp((global.playerWeights[global.RPSPlayers[1]-1][1] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][2] = clamp((global.playerWeights[global.RPSPlayers[1]-1][2] + global.playerLearningRate[global.RPSPlayers[1]-1]),0,1);
			break;
		case "Scissors":
			global.playerWeights[global.RPSPlayers[1]-1][0] = clamp((global.playerWeights[global.RPSPlayers[1]-1][0] + global.playerLearningRate[global.RPSPlayers[1]-1]),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][1] = clamp((global.playerWeights[global.RPSPlayers[1]-1][1] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			global.playerWeights[global.RPSPlayers[1]-1][2] = clamp((global.playerWeights[global.RPSPlayers[1]-1][2] - global.playerLearningRate[global.RPSPlayers[1]-1]/2),0,1);
			break;
		default:
			show_debug_message("WEIGHTS WERE NOT CHANGED!");
	}
}

#endregion
//If player1's health reaches zero, then stop the RPS game, move back the player a set amount of tiles, and start the transition alarm (alarm[4])
//between the two different boards (RPSFightRoom->BoardGame)
if(playersHealth[0] == 0) {
	isInRPS = false;
	waitForPlayerInput = true;
	show_debug_message("Player 1 loses!");
	scr_movePlayerBack(global.RPSPlayers[0],tilePositionsToMoveBack);
	alarm[4] = 50*(1/global.speedMult);
}
//If player2's health reaches zero, then stop the RPS game, move back the player a set amount of tiles, and start the transition alarm (alarm[4])
//between the two different boards (RPSFightRoom->BoardGame)
else if(playersHealth[1] == 0) {
	isInRPS = false;
	waitForPlayerInput = true;
	show_debug_message("Player 2 loses!");
	scr_movePlayerBack(global.RPSPlayers[1],tilePositionsToMoveBack);
	alarm[4] = 50*(1/global.speedMult);
}

if(playersHealth[1] == 0 or playersHealth[0] == 0) {
	if(instance_exists(obj_blackScreen)) {
		obj_blackScreen.animation = "doorOpen";
		obj_blackScreen.blackScreen = true;
		obj_blackScreen.xLeft = display_get_gui_width()/2+50*global.speedMult;
		obj_blackScreen.xRight = display_get_gui_width()/2+50*global.speedMult;
		obj_blackScreen.opacity = 1;
		obj_blackScreen.movingRate = obj_blackScreen.movingRate * global.speedMult;
	}
}
//If the game is still going, then redisplay the player buttons.
if(isInRPS) {
	if(global.RPSisPlayer[0]) {
		rockButton1 = instance_create_layer(buttonStartX,buttonStartY1, "Instances",obj_Rock);
		paperButton1 = instance_create_layer(buttonStartX+200,buttonStartY1, "Instances",obj_Paper);
		scissorsButton1 = instance_create_layer(buttonStartX+400,buttonStartY1, "Instances",obj_Scissors);
	}
	if(global.RPSisPlayer[1]) {
		rockButton2 = instance_create_layer(buttonStartX,buttonStartY2, "Instances",obj_Rock);
		paperButton2 = instance_create_layer(buttonStartX+200,buttonStartY2, "Instances",obj_Paper);
		scissorsButton2 = instance_create_layer(buttonStartX+400,buttonStartY2, "Instances",obj_Scissors);
	}
}

//Set the reveal flag to be false, and reset the RPS decisions.
revealDecisions = false;
RPSDecisions = ["Nothing","Nothing"];