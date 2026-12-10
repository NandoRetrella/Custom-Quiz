/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

//FUNÇÕES DOS BOTÕES
var click = mouse_check_button_pressed(mb_left);
var botoes;

if(!opcoes[0]){
	if(botao.dist>-64) botao.dist -= 4;
}
else{
	if(botao.dist<15) botao.dist += 4;
}

if(!opcoes[2]) opcoes[2] = true;

if(click){
	botoes = botao.calc();
	
	if(botoes != noone)opcoes[botoes] = !opcoes[botoes];
	
	if(botoes == 2) clipboard_set_text(game_save_id);
	
	salvar_configs();
}