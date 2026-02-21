


//controle
var _start, _restart, _exit;

_start=keyboard_check_pressed(ord("X")) or keyboard_check_pressed(ord("C")); //começa
_restart=keyboard_check_pressed(ord("R")); //reinicia
_exit=keyboard_check_pressed(vk_escape); //sai


//se clica ESC
if (_exit) game_restart(); //reinicia jogo

//se não estive na room menu and room fim
if (room!=rm_menu and room!=rm_end){
	//se clica R
	if (_restart) room_restart(); //reinicia level
}


//maquina de sala
switch(room){
	case rm_menu: //room menu
		//se clica X ou C
		if (_start) room_goto(rm_1); //ir para level 0
	break;
	
	case rm_end: //room fim
		txt_y+=0.5; //subindo texto
	break;
}