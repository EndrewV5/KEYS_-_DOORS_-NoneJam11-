


//variaveis do player
colid_ts=layer_tilemap_get_id("Ts_Colid"); //pega tileset

hspd=0; //velocidade x
vspd=0; //velocidade y
walk_spd=0.7; //velocidade

jump_pw=2; //força do pulo
grav=0.12; //gravidade

sprite_state="Idle"; //estado do sprite

holding_bomb=noone; //id da bomba

hp=3; //vidas
imune_time=0; //tempo de imunidade

image_xscale=dir; //direção que esta olhando

//função controle do player
player_control=function(){ //INICIO

//controle do player
var _left, _right, _jump, _interaction;

_left=keyboard_check(vk_left);
_right=keyboard_check(vk_right);
_jump=keyboard_check_pressed(ord("C"));
_interaction=keyboard_check_pressed(ord("X"))


hspd=(-_left+_right)*walk_spd //move esquerda e direita

//limita velocidade y
if (vspd>3) vspd=3;


//se estive no chão
var _ground=place_meeting(x, y+1, [colid_ts, obj_block_broken]); //variavel chão
if (_ground){
	//pula
	if (_jump){
		vspd-=jump_pw;
		audio_play_sound(sfx_jump, 1, false, 0.2, 0, 0.8); //som de pulo
	}
	
	//não está parado
	if (hspd!=0){sprite_state="Run"}//estado corre
	else{sprite_state="Idle"}//estado parado
}else{
	vspd+=grav;
	sprite_state="Jump";
} //gravidade


//colisão x
if place_meeting(x+hspd, y, [colid_ts, obj_block_broken]){
	while !place_meeting(x+sign(hspd), y, [colid_ts, obj_block_broken]){x+=sign(hspd)}
	hspd=0
}x+=hspd;

//colisão y
if place_meeting(x, y+vspd, [colid_ts, obj_block_broken]){
	while !place_meeting(x, y+sign(vspd), [colid_ts, obj_block_broken]){y+=sign(vspd)}
	vspd=0;
}y+=round(vspd);


//interagir
 if (_interaction){
	var _bomb=instance_place(x, y, obj_bomb); //bomba
	
	//se ja estou com uma bomba
	if (holding_bomb!=noone and instance_exists(holding_bomb)){
		holding_bomb.carried=false;
		holding_bomb.hspd=2*dir;
		holding_bomb.vspd=-2;
		holding_bomb.draw_dist=true;
		
		//se estou colidindo com outra, pego ela
		if (_bomb!=noone and _bomb!=holding_bomb){
			holding_bomb=_bomb;
			holding_bomb.carried=true;
		}else{holding_bomb=noone}
	//se não tenho bomba, pego a que estou colidindo
	}else if (_bomb!=noone){
		holding_bomb=_bomb;
		holding_bomb.carried=true;
	}
}

//se estou segurando bomba, faz ela seguir o player
if instance_exists(holding_bomb){
	holding_bomb.x=x;
	holding_bomb.y=y-9;
}


//se tempo de imunidade for maior que 0
if (imune_time>0)imune_time--; // diminuir tempo de imunidade
else image_blend=c_white; //cor do sprite normal

} //FIM


//perde vida
down_hp=function(){ //INICIO

//se tempo de imunidade for maior que 0 contiua
if (imune_time>0) return;


//se tive vida
if (hp>0){
	imune_time=60*1; //reserta tempo de imunidade
	hp--; //diminuir vida
	vspd=0; //zera velocidade y
	vspd=-jump_pw; //pula
	
	image_blend=c_red; //cor do sprite vermelhor
	audio_play_sound(sfx_hit, 1, false, 0.2, 0, 1.2); //som de dano
}
//perde
if (hp<=0){
	obj_control.alarm[0]=60*1;
	instance_destroy();
}

} //FIM


//desenha sprite
draw_spr=function(_spr, _repeat=1, _dist_x, _y, _size){ //INICIO

_dist_x=-16; //distancia

//repetir
repeat(_repeat){
	_dist_x+=40; //aumenta distancia
	draw_sprite_ext(_spr, 0, _dist_x, _y, _size, _size, 0, c_white, 1); //desenha sprite
}

} //FIM