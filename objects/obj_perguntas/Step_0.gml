/// @description Controle do questionário
// STEP

// ==================================================
// SELEÇÃO DOS ARQUIVOS JSON
// ==================================================

if (perguntas_ia == noone) {

    var click = mouse_check_button_pressed(mb_left);

    if (click && array_length(json_list) > 0) {

	    var seta = setas.calc();
	    var lado = ((seta == 2) - (seta == 0));

	    json_index += lado;

	    json_index = clamp(json_index, 0, array_length(json_list) - 1);

	    if (seta == 1) {
	        carregar_questionario(json_list[json_index]);
	    }
	}

    exit;
}


// ==================================================
// ATALHOS DE TECLADO
// ==================================================

if (keyboard_check_pressed(ord("R"))) game_restart();
if (keyboard_check_pressed(ord("L"))) finalizar();
