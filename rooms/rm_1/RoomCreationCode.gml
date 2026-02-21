


global.level=1; //número de level 1

audio_stop_sound(snd_menu); //para musica do menu

//se a musica de gameplay não estive tocando
if !audio_is_playing(snd_gameplay){
	audio_play_sound(snd_gameplay, 1, true, 4, 0, 0.8); //toca musica de gameplay
}