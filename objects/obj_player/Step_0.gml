



player_control();//função do controle do player

//não está parado
if (hspd!=0){
	dir=sign(hspd); //dir vai ser 1 ou -1
	image_xscale=dir; //vira imagem
}


//limita dentro da room
x=clamp(x, 4, room_width-4);
y=clamp(y, 4, room_height);



//maquina de estado do sprite
switch(sprite_state){
	
	case "Idle": //parado
		sprite_index=spr_player_idle;
	break;
	
	case "Run": //correndo
		sprite_index=spr_player_run;
	break;
	
	case "Jump": //pulando
		sprite_index=spr_player_jump;
	break;
}