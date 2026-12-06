///@description Various Square Checks



#region //Checks if the game is won. If so, determine the winner and stop all turns.
for(var i = 0; i < array_length(global.playerTilePositions); i++) {
	if(global.playerTilePositions[i] >= global.numberOfSquares && !gameWon) {
		stopTurns = true;
		global.turnReady = false;
		gameWon = true;
		playerWon = i+1;
		global.playerWon = playerWon;
		show_debug_message("obj_boardGame: UE[1] Line 11: "+string(playerWon)+" has won the game!");
		if(instance_exists(obj_blackScreen) && !global.isTutorial) {
			obj_blackScreen.blackScreen = true;
			obj_blackScreen.animation = "fade";
			obj_blackScreen.opacity = 0;
			//obj_blackScreen.yUp = display_get_gui_height()
			obj_blackScreen.opacityRate = 0.01;
			alarm[6] = 100;
			
		}
		global.UIVisibility = false;
	}
}
#endregion
#region //Square overlap check.

//Checks to see if two players share the same square. If so, stop the game and print a debug message.
if(doOverlapCheck) {
	for (var i = 0; i < array_length(global.playerTilePositions); i++) {
		for (var k = 0; k < array_length(global.playerTilePositions); k++) {
			if(global.playerTilePositions[i] != 0) {
				if(global.playerTilePositions[i] == global.playerTilePositions[k] && (i != k)) { //Overlap check
					//Goes through and checks if any player is moving.
					for (var p = 0; p < instance_number(obj_playerBase); ++p)
					{
						playersRef = instance_find(obj_playerBase,p);
						if(playersRef.positionsToMove != 0 and scr_isPlayerAtGate(playersRef.playerBoardPosition,3) == 0) {
							global.isPlayerMoving = true;
						}
					}
					if(!global.isPlayerMoving) {
						//Hey, stop those turns immediately!
						global.turnReady = false;
						stopTurns = true;
						displayTurnText = false;
						//global.playerTurn = -1;
						if(alarm[2] < 0 && room == BoardRoom) {
							show_debug_message("obj_boardGame: UE[1] Line 22: Stopped turns from progressing.");
							show_debug_message("obj_boardGame: UE[1] Line 23: Going to the Battle Room.");
							global.RPSPlayers = [i+1,k+1];
							show_debug_message("obj_boardGame: UE[1] Line 26: RPSPlayers are: "+string(global.RPSPlayers[0])+" "+string(global.RPSPlayers[1]));
							alarm[2] = goingToBRTimer*(1/global.speedMult);
							//BLACKSCREEN STUFF
							if(instance_exists(obj_blackScreen)) {
								obj_blackScreen.blackScreen = true;
								obj_blackScreen.animation = "fade";
								obj_blackScreen.opacity = 0;
								//obj_blackScreen.yUp = display_get_gui_height()
								obj_blackScreen.opacityRate = 1/goingToBRTimer*(global.speedMult);
							}
							//Goes through each player object and sets a flag to check if they are a human-controlled object.
							audio_play_sound(snd_battle, 1, false)
							for (var p = 0; p < instance_number(obj_playerBase); ++p)
								{
								    playersRef = instance_find(obj_playerBase,p);
									playersRef.setGlobalIsPlayer = true;
								}
						
						}
						else if(alarm[2] < 0 && room == TutorialRoom) {
							show_debug_message("obj_boardGame: UE[1] Line 23: Going to the Battle Room.");
							global.RPSPlayers = [i+1,k+1];
							show_debug_message("obj_boardGame: UE[1] Line 26: RPSPlayers are: "+string(global.RPSPlayers[0])+" "+string(global.RPSPlayers[1]));
							alarm[2] = goingToBRTimer*(1/global.speedMult);
							//Goes through each player object and sets a flag to check if they are a human-controlled object.
							audio_play_sound(snd_battle, 1, false)
							for (var p = 0; p < instance_number(obj_playerBase); ++p)
							{
								playersRef = instance_find(obj_playerBase,p);
								playersRef.setGlobalIsPlayer = true;
							}
					}
				}
			}
		}
	}
}
}
#endregion


