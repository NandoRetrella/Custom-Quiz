/// @description Desenho da interface do questionário
// DRAW

var tema_escuro = obj_opcoes.opcoes[1];

// ==================================================
// PLANO DE FUNDO
// ==================================================

var cFundo = (tema_escuro)? #35354C : #E5E5D8;

draw_rectangle_colour(-50, -50, room_width + 50, room_height + 50, cFundo, cFundo, cFundo, cFundo, false);

if (perguntas_ia == noone) exit;


// ==================================================
// CONTADOR DE QUESTÕES
// ==================================================

draw_set_halign(fa_left); draw_set_valign(fa_top);
draw_set_colour((tema_escuro) ? c_white : c_black);

var qtPerguntas = "Perguntas: \n" + string(global.lista + 1) + " / " + string(array_length(perguntas_ia));
draw_text_transformed(25, 20, qtPerguntas, 0.4, 0.4, 0);

// ==================================================
// TEXTO DA PERGUNTA
// ==================================================

// FUNÇÃO QUE DESENHA AS PERGUNTAS NA TELA
var txPgt = string(perguntas_ia[questao].pergunta);
draw_questions(txPgt);

// ==================================================
// RESPOSTAS
// ==================================================

var _corPadrao = (tema_escuro) ? c_white : c_black;
var espaco = 30;
var respX = 470 + (room_width - 470) / 2;
var respY = 150

for (var i = 0; i < 4; i++) {

    var txResp = perguntas_ia[questao].respostas[i];

    var _certa = (txResp == correct);
    var pgtCorrecao = (alarm[0] > 0);

    var _cor = _corPadrao;

    if (pgtCorrecao) {
        _cor = (_certa) ? c_green : c_red;
    }
	
	var altura = string_height_ext(txResp, 70, 2000) * 0.3;

	var resp = draw_and_click_button(txResp, respX, respY + altura / 2, i, _cor, 70, 2000);

	respY += altura + espaco;

    if (resp && alarm[0] <= 0) {

        if (_certa) audio_play_sound(snd_correto, 100, false);
        else {
            audio_play_sound(snd_errado, 100, false);

            erroList += $"\n{perguntas_ia[questao].pergunta}";
            erroQt++;
        }

        alarm[0] = 60;
    }
}