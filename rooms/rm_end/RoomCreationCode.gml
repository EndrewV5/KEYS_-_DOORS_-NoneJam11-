



audio_stop_sound(snd_gameplay); //para musica de gameplay
if !audio_is_playing(snd_end) audio_play_sound(snd_end, 1, true, 2, 0, 1); //musica de fim

obj_control.alarm[11]=60*26; //toca alarme do objeto controle|