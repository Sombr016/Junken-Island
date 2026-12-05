///@description Some breathing room before the game restarts.

for(var i = 0; i < maxItemsOnBoard; i++) {
	instance_create_layer(x,y,"Instances",obj_itemOnBoard, {
		boardPosition : global.itemsOnBoard[i][0],
		itemNumber : global.itemsOnBoard[i][1]
	});
}
	
stopTurns = false;
global.turnReady = true;
immediatelyStartTurn = true;


//A copy of event[0], but done instantly.
if(global.playerTurn >= players && !stopTurns) {
		global.playerTurn = 0;
		global.turnNumber++;
}
if(!stopTurns) {
	global.playerTurn++;
	displayTurnText = true;
	alarm[4] = textDisplayDuration;
}

show_debug_message("obj_boardGame: UE[0] Line 12:  Player "+string(global.playerTurn+1)+" is now up!");
