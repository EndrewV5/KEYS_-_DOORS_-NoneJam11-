


//se porta estive aberta
if (open_door){
	
	if (!stop){
		sprite_index=spr_door_open;
		alarm[0]=30;
		stop=true;
	}
	
	//se sprite for luz da porta
	if(sprite_index==spr_door_light){
		//se termina animação
		if (image_index>image_number-1) sprite_index=spr_door_open; //volta para sprite normal
	} 
}
else{sprite_index=spr_door_close} //imagem da porta fechada