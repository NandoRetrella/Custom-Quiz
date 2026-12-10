/// @description Resposta correta
// Você pode escrever seu código neste editor

show_message(perguntas_ia[questao].Explicacao)
global.lista++
cor = c_black

if global.lista < array_length(perguntas_ia){
	questao = lista_questao[global.lista]
	correct = perguntas_ia[questao].respostas[0]
	array_shuffle_ext(perguntas_ia[questao].respostas)
}