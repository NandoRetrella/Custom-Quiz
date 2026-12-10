/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var _div_h = 1280 / 20;
var _div_v = 720 / 20;

var _meio_h = room_width / 2;
var _meio_v = room_height / 2;

var _scale;
	
var _c1 = #35354C;
var _c2 = #E5E5D8;
var cores_fundo = [_c1, _c2];
	
draw_set_colour(cores_fundo[obj_opcoes.opcoes[1]]);

draw_rectangle(-50, -50, room_width + 50, room_height + 50, false)

draw_set_colour(cor)
	
if(perguntas_ia == noone) exit;

draw_set_halign(fa_center);
draw_text_ext_transformed(_meio_h, (_div_v * 4) - 20, string(perguntas_ia[questao].pergunta), 80, 3000, 0.4, 0.4, 0);
draw_set_halign(fa_left);

draw_text_transformed(1280/40, 720/40, "Perguntas: \n" + string(global.lista) + " / " + string(array_length(perguntas_ia)), 0.4, 0.4, 0);

// 2. Adicionar os números de 1 a 4
for (var i = 0; i <= 3; i++) {
	
	draw_set_colour(cor)
	_scale = 0.3
	
	if alarm[0] > 0{
		if (perguntas_ia[questao].respostas[i] == correct){
			cor = c_green;
			_scale = 0.3 * 1.3;
		}
		else{
			cor = c_red;
		}
	}
	
	var _resp = draw_and_click_button(perguntas_ia[questao].respostas[i], _meio_h, (_div_v * 7) + _div_v * 2 * i, _scale)
	
	if mouse_check_button_pressed(mb_left) and _resp and alarm[0] <= 0{
		if perguntas_ia[questao].respostas[i] == correct{
			audio_play_sound(snd_correto, 100, false)
		}
		else{
			
			audio_play_sound(snd_errado, 100, false);
			erroList += $"\n{perguntas_ia[questao].pergunta}";
			erroQt++;
		}
		
		alarm[0] = 60
	}
	
	cor = (obj_opcoes.opcoes[1])? c_black : c_white;
}
draw_set_colour(c_white);

