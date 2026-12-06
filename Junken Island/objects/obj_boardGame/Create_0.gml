#region //Turn logic variables.
//These ones are pretty obvious.
players = 4;
global.playerTurn = 1;

global.turnNumber = 0; //Counts the total amount of turns in a game.

immediatelyStartTurn = false; //A flag to bypass alarm[0] and immediately start the turn.


turnRequested = false; //Each player requests to end the turn after they perform their actions. This flag helps with that

global.turnReady = true; //Checks to see if the dice is ready to be rolled.
/* The idea for this flag is for the camera object to pan over to the next player,
   and after the camera is situated the turn can begin.
*/

stopTurns = false; //Checks to see if turns need to be stopped.

gameWon = false; //A flag to check if the game has been won.

playerWon = 0; //A variable to signify which player won.


displayTurnText = true; // A flag to display which player's turn it is.

#endregion


#region //Squares and tiles.

global.playerTilePositions = array_create(players,0); //An array of all player positions.

if(global.isTutorial) {
	global.numberOfSquares = 9;
}
else {
global.numberOfSquares = 43; //The amount of squares that are on the board.
}

#endregion

#region //Gate Logic.

if(!global.isTutorial) {
	
global.gatesActive = [true,true,true] //Gates for each part of the board. As of 11/12, non-functional.

global.gatesPosition = [14,28,42];
}
else{
	global.gatesActive = [];
	global.gatesPosition = [];
}
#endregion




#region //Battle Room Globals and timings.
goingToBRTimer = 90; //The amount of time that alarm[2] needs before going to the BattleRoom.

global.RPSPlayers = [-1,-1] //The global representation of both RPS players.

global.RPSisPlayer = [false,false] //A flag to check if one or both of the RPS players are human-controlled.

global.movePlayersBack = true; //Checks to see if each player has to move back to their respective square.

global.maxPlayerHealth = array_create(players,2); //An array representation of player health, 
// which determines how many rounds are needed to lose.

global.playerColors = [c_green,c_gray,c_white,c_red];
//Player colors. Yes, this is stupid. No, I don't care. -N

global.playerWeights = array_create(players,[0.34,0.33,0.33]);

global.playerWeights[1] = [0.2,0.6,0.2]

global.playerWeights[2] = [0.6,0.2,0.2]

global.playerWeights[3] = [0.2,0.2,0.6]

global.playerLearningRate = array_create(players,0.05);


//Sets the default player weights for each player. 
//W[0] -> Rock W[1] -> Paper W[2] -> Scissors

#endregion


#region Global Item Variables.

global.isNextDieWeighed = false; //A flag to check if the next die is Weighed.

global.nextDieFaces = 6; //A global flag to indicate the amount of faces for the next die.

global.whosCursed = [false,false,false,false];
global.cursedWeights = [0.5,0.3,0.2,0,0,0];

global.weighedDieWeights = [0,0,0,0.5,0.3,0.2];


#endregion
//Misc variables that don't fit in any of these regions.
global.speedMult = 1.5; //A global speed multipler that speeds up the game.

global.isPlayerMoving = false;
global.isCameraMoving = false; //Is the camera moving? I dunno.

global.playerWon = -1;
//Loads game if resume button is pressed on main menu
itemsPreGenerated = false;
if(instance_exists(obj_loadgame)){
	if(obj_loadgame.loadSave){
		if(alarm[0] < 0 and alarm[2] < 0 and alarm[3] < 0) {
			itemsPreGenerated = true;
			Load_game();
			stopTurns = false;
			global.turnReady = true;
			gameWon = false;
			playerWon = -1;
			alarm[5] = 5;
		}
		if(instance_exists(obj_blackScreen)) {
			obj_blackScreen.opacity = 1+ obj_blackScreen.opacityRate*20;
		}
	}
	instance_destroy(obj_loadgame)
}

#region Adding items to board. Also used in UE[2].
//clamp.
if(!global.isTutorial) {
	if(!itemsPreGenerated) {
		maxItemsOnBoard = clamp(maxItemsOnBoard, 0, global.numberOfSquares);
		//Array representation of where each item is on the board.
		global.itemsOnBoard = array_create(maxItemsOnBoard,[0,0]);
		kValues = scr_getUniqueNumbers(maxItemsOnBoard,firstItemAppearance,lastItemAppearance);
		for(var i = 0; i < maxItemsOnBoard; i++) {
			global.itemsOnBoard[i] = [kValues[i],irandom_range(0,3)];
			instance_create_layer(x,y,"Instances",obj_itemOnBoard, {
				boardPosition : global.itemsOnBoard[i][0],
				itemNumber : global.itemsOnBoard[i][1]
			});
		}
		itemsPreGenerated = false;
	}

	array_sort(global.itemsOnBoard, function(current, next)
	{
	    return current[0] - next[0];
	});


	for(var i = 0; i < array_length(global.itemsOnBoard); i++) {
		instance_create_layer(x,y,"Instances",obj_itemOnBoard, {
			boardPosition : global.itemsOnBoard[i][0],
			itemNumber : global.itemsOnBoard[i][1]
		});
		show_debug_message("Space "+string(global.itemsOnBoard[i][0])+" has item "+string(global.itemsOnBoard[i][1]));
	}
}
else {
	if(!itemsPreGenerated) {
		maxItemsOnBoard = clamp(maxItemsOnBoard, 0, global.numberOfSquares);
		maxItemsOnBoard = 4;
		//Array representation of where each item is on the board.
		global.itemsOnBoard = [[4,1],[4,2],[4,3],[4,0]];
		for(var i = 0; i < maxItemsOnBoard; i++) {
			instance_create_layer(x,y,"Instances",obj_itemOnBoard, {
				boardPosition : global.itemsOnBoard[i][0],
				itemNumber : global.itemsOnBoard[i][1],
				boardPathReference : TutorialPath
			});
		}
		itemsPreGenerated = false;
	}
	array_sort(global.itemsOnBoard, function(current, next)
	{
	    return current[0] - next[0];
	});
}

#endregion

#region Black Screen stuff.
if(instance_exists(obj_blackScreen)) {
	obj_blackScreen.blackScreen = false;
	obj_blackScreen.animation = "fade";
	obj_blackScreen.opacityRate = obj_blackScreen.opacityRate * global.speedMult;
}
#endregion


#region Tutorial Edge Cases
if(global.isTutorial) {
	global.isNextDieWeighed = true;
	global.weighedDieWeights = [0,0,0,1,0,0];
	global.whosCursed = [false,true,false,false];
	global.cursedWeights = [0,0,0,1,0,0];
	global.playerWeights[1] = [0,1,0];
}

global.UIVisibility = uiVisibility;