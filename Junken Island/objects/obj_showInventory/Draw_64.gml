draw_self();
draw_set_halign(fa_left);
if(!inventoryOpen && show) {draw_text(x,y+10+sprite_height,"Inventory Items: "+string(ds_list_size(obj_itemInventory.currentPlayerInventory)))};

