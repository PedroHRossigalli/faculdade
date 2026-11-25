
/* 
    PERGUNTAS FREQUENTES fiz com ajuda do chapgpt :D
*/

// localiza a seção de dúvidas frequentes
const secaoFAQ = document.querySelector("main section:nth-of-type(2)");


// verifica se a seção existe nesta página
if (secaoFAQ) {

    // localiza todas as perguntas dentro da seção
    const perguntas = secaoFAQ.querySelectorAll("h3");

    // percorre cada pergunta
    perguntas.forEach(function(pergunta) {

        // localiza a resposta que vem logo depois da pergunta
        const resposta = pergunta.nextElementSibling;

        // verifica se o elemento seguinte é um parágrafo
        if (resposta && resposta.tagName === "P") {

            // esconde a resposta primeiro
            resposta.hidden = true;

            // permite que a pergunta seja clicada
            pergunta.style.cursor = "pointer";

            // adiciona a ação de clique
            pergunta.addEventListener("click", function() {

                // muda pra mostrar lá
                resposta.hidden = !resposta.hidden;

            });

        }

    });

}


