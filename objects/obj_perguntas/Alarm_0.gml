/// @description Após qualquer resposta
// Você pode escrever seu código neste editor

show_message(perguntas_ia[questao].Explicacao)
global.lista++

if global.lista < array_length(perguntas_ia) proxima_pergunta();
else finalizar();