if(debug) {
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	switch(global.playerTurn) {
		case 1:
			if(ds_list_size(player1Inventory) > 0) {
				draw_set_alpha(0.2)
				draw_set_color(c_green)
				draw_rectangle(10,(display_get_gui_height()/3 - 10),700,(display_get_gui_height()/3 + ds_list_size(player1Inventory)*40),false)
				draw_set_alpha(1)
				draw_set_color(c_white);
				for(var i = 0; i < ds_list_size(player1Inventory); i++) {
					draw_text(10,display_get_gui_height()/3+(i*40),
					string(ds_list_find_value(player1Inventory,i).name)
					);
					draw_text_transformed(50,display_get_gui_height()/3+(i*40)+20,
					string(ds_list_find_value(player1Inventory,i).description),
					0.75,0.75,0);
				}
			}
			break;
		case 2:
			if(ds_list_size(player2Inventory) > 0) {
				draw_set_alpha(0.2)
				draw_set_color(c_white)
				draw_rectangle(10,(display_get_gui_height()/3 - 10),700,(display_get_gui_height()/3 + ds_list_size(player2Inventory)*40),false)
				draw_set_alpha(1)
				draw_set_color(c_white);
				for(var i = 0; i < ds_list_size(player2Inventory); i++) {
					draw_text(10,display_get_gui_height()/3+(i*40),
					string(ds_list_find_value(player2Inventory,i).name)
					);
					draw_text_transformed(50,display_get_gui_height()/3+(i*40)+20,
					string(ds_list_find_value(player2Inventory,i).description),
					0.75,0.75,0);
				}
			}
			break;
		case 3:
			if(ds_list_size(player3Inventory) > 0) {
				draw_set_alpha(0.2)
				draw_set_color(c_gray)
				draw_rectangle(10,(display_get_gui_height()/3 - 10),700,(display_get_gui_height()/3 + ds_list_size(player3Inventory)*40),false)
				draw_set_alpha(1)
				draw_set_color(c_white);
				for(var i = 0; i < ds_list_size(player3Inventory); i++) {
					draw_text(10,display_get_gui_height()/3+(i*40),
					string(ds_list_find_value(player3Inventory,i).name)
					);
					draw_text_transformed(50,display_get_gui_height()/3+(i*40)+20,
					string(ds_list_find_value(player3Inventory,i).description),
					0.75,0.75,0);
				}
			}
			break;
		case 4:
			if(ds_list_size(player4Inventory) > 0) {
				draw_set_alpha(0.2)
				draw_set_color(c_red)
				draw_rectangle(10,(display_get_gui_height()/3 - 10),700,(display_get_gui_height()/3 + ds_list_size(player4Inventory)*40),false)
				draw_set_alpha(1)
				draw_set_color(c_white);
				for(var i = 0; i < ds_list_size(player4Inventory); i++) {
					draw_text(10,display_get_gui_height()/3+(i*40),
					string(ds_list_find_value(player4Inventory,i).name)
					);
					draw_text_transformed(50,display_get_gui_height()/3+(i*40)+20,
					string(ds_list_find_value(player4Inventory,i).description),
					0.75,0.75,0);
				}
			}
			break;
			
	}
}