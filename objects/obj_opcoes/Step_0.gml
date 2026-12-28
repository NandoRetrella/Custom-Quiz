/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//========================
// ATIVA A OPÇÃO DE NOVO APÓS DESLIGAR A OPÇÃO
//========================
opcoes[2] = true;

//========================
// AÇÕES AO CLICAR EM UM BOTÃO
//========================

var mouse_click = mouse_check_button_pressed(mb_left);
var botoes = botao.calc();

if(mouse_click && botoes != noone){
	
	opcoes[botoes] = !opcoes[botoes];
	
	switch(botoes){
		case 1: salvar_configs();
		break;
		
		case 2: clipboard_set_text(game_save_id);
		break;
	}
}

//========================
// ANIMAÇÃO DAS OPÇÕES SURGINDO
//========================

if (!opcoes[0]) {
    if (botao.dist > -64) botao.dist -= 4;
}
else {
    if (botao.dist < 15) botao.dist += 4;
}