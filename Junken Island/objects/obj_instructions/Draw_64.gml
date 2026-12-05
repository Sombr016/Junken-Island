///@description Instructions for the game


var basicInstructions = @"How to Play:
1. Roll Die
2. Players move that many spaces from the die
3. If two players occupy the same space, they move to Battle Room
4. In Battle Room, choose a button in the top of the Battle Room (Rock, Paper, Scissors)
5. Best choice wins (Paper beats Rock, Rock beats Scissors, Scissors beat Paper)
6. Play two rounds of Rock, Paper, Scissors in Battle Room
7. Utilize items by opening the inventory before rolling your dice. (Disabled in tutorial, sorry)
8. Press Q to return to Main Menu"

var itemInstructions = @"Item Instructions:
1.) The weighed die makes it so you have a much higher chance to get 4, 5, or 6 for yourself only.
2.) The cursed die negates a targeted player's chance to get a 4, 5, or 6.
3.) The spring board moves a player up by 4 spaces.
4.) The wind gust moves a targeted player back 4 spaces.

These items are distributed randomly across the board.
You gather an item once you land on your final desination in a turn.
"
var instructions = basicInstructions;
if(instance_exists(obj_itemInventory)) {
	if(obj_itemInventory.showInventory) {
		instructions = itemInstructions
	}
	else {
		instructions = basicInstructions
	}
}
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
var prevFont = draw_get_font();
draw_set_font(TurnTextFont);
draw_set_color(c_white)
draw_text_transformed(display_get_gui_width()/2, display_get_gui_height()/4, instructions,
0.8,0.8,0)
draw_set_font(prevFont);

