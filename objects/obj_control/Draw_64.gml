


//tamanho x e y da gui
var _wgui=display_get_gui_width();
var _hgui=display_get_gui_width();

//definindo pivo no centro da fonte
draw_set_halign(1);

draw_set_font(fnt_kitchen_sink); //definindo fonte

var _txt="endrew_dev"; //texto

//se não estive na room menu ou da room fim
if (room!=rm_menu and room!=rm_end){
	draw_text_transformed(_wgui/2, 4, "press R for room restart",
	0.8, 0.8, 0); //desenha texto
	
	draw_text_transformed(_wgui/2, 64, global.level, 1.2, 1.2, 0); //desenha ~úmero de level
}

//maquina de sala
switch(room){
	case rm_menu: //room menu
		_txt="KEYS & DOORS" //texto 1
		draw_text_transformed(_wgui/2, (_hgui/2)-60, _txt, 3, 3, 0); //desenha texto 1
		
		_txt="press C or X for start" //texto 2
		draw_text_transformed(_wgui/2, _hgui-70, _txt, 1.2, 1.2, 0); //desenha texto 2
	break;
		
	case rm_end: //room fim
		_txt="END" //texto 1
		draw_text_transformed(_wgui/2, (_hgui/2)-txt_y, _txt, 3, 3, 0); //desenha texto 1
		
		var _1="programming - endrewv5\n\n\n\n" //t1
		var _2="art - paisleypug\n\n" //t2
		var _3="text font - polyducks, retroshark\n\n" //t3
		var _4="sound effects - dabolka\n\n" //t4
		var _5="music - chillmindscapes\n\n" //t5
		
		_txt="CREDITS:\n\n"+_1+"FREE ITCH.IO ASSETS:\n\n"+_2+_3+_4+_5; //texto 2
		draw_text_transformed(_wgui/2, (_hgui+8)-txt_y, _txt, 1, 1, 0); //desenha texto 2
	break;
	
	case rm_1:
		_txt="move <- ->\njump C" //texto 3
		draw_text_transformed(_wgui/2, _hgui-75, _txt, 1.2, 1.2, 0); //desenha texto 3
	break;
	
	case rm_7:
		_txt="pickup and throw bomb X\n" //texto 3
		draw_text_transformed(_wgui/2, _hgui-70, _txt, 1.2, 1.2, 0); //desenha texto 3
	break;
}