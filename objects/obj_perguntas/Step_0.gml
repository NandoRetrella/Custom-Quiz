/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var click = mouse_check_button_pressed(mb_left);

if(click){
	var lado = ((setas.calc() == 2) - (setas.calc() == 0));
	
	json_index += lado;
	json_index = clamp(json_index, 0, array_length(json_list)-1);
	
	if(setas.calc() == 1) QuestLoad(json_list[json_index]);
}

if(keyboard_check_pressed(vk_enter)){
	
}

if(perguntas_ia == noone) exit;

if keyboard_check_pressed(ord("R")){
	instance_create_depth(x, y, depth, obj_perguntas)
	instance_destroy()
}
if keyboard_check_pressed(ord("L")){
	global.lista = array_length(perguntas_ia)
}

if global.lista >= array_length(perguntas_ia){
	
	if(erroQt) > 0{
		
		// Script que salva a correção
		correcaoFile(crFile);
		
		erroList += $"\n Quantidade de erros: {erroQt}"
		
		// Mostra as questões incorretas e corrigidas na tela
		show_message(erroList)
	}
	else{
		show_message("Parabéns, você acertou tudo!!!\n reiniciando lista de exercicios.")
	}
	
	global.lista = 0
	game_restart()
}

