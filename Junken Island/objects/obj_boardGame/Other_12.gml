///@description Regenerates items on board.

#region Adding items to board. Also used in UE[2].
//clamp.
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

#endregion
