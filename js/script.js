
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



// VALIDAÇÃO DO FORMULÁRIO DE ORÇAMENTO

const formulario = document.getElementById("form-orcamento");

if (formulario) {
    const campoNome = document.getElementById("nome");
    const campoTelefone = document.getElementById("telefone");
    const campoProduto = document.getElementById("produto");
    const campoQuantidade = document.getElementById("quantidade");
    const campoPersonalizacao = document.getElementById("personalizacao");
    const campoData = document.getElementById("data");

    // Mostra uma mensagem abaixo do campo
    function mostrarErro(campo, mensagem) {
        const aviso = document.getElementById("erro-" + campo.id);
        if (aviso) {
            aviso.textContent = mensagem;
        }

        campo.setAttribute("aria-invalid", "true");
    }

    // Apaga a mensagem de erro de um campo
    function limparErro(campo) {
        const aviso = document.getElementById("erro-" + campo.id);
        if (aviso) {
            aviso.textContent = "";
        }

        campo.removeAttribute("aria-invalid");
    }

    // Formata o telefone como (00)00000-0000
campoTelefone.addEventListener("input", function() {
    // Deixa somente os números que a pessoa digitou
    let numeros = campoTelefone.value.replace(/\D/g, "");

    // Limita o telefone a 11 números
    numeros = numeros.substring(0, 11);

    // Depois do DDD e dos 5 números, coloca o hífen
    if (numeros.length > 7) {
        numeros = numeros.replace(
            /^(\d{2})(\d{5})(\d{1,4})$/,
            "($1)$2-$3"
        );
    } else if (numeros.length > 2) {
        // Coloca os parênteses em volta do DDD
        numeros = numeros.replace(
            /^(\d{2})(\d{1,5})$/,
            "($1)$2"
        );
    } else if (numeros.length > 0) {
        // Enquanto a pessoa digita o DDD
        numeros = "(" + numeros;
    }

    // Mostra o telefone já formatado no campo
    campoTelefone.value = numeros;

    // Apaga o aviso antigo, se houver
    limparErro(campoTelefone);
    });

    // Limpa o aviso do campo quando a pessoa começa a corrigir
    campoNome.addEventListener("input", () => limparErro(campoNome));
    campoProduto.addEventListener("change", () => limparErro(campoProduto));
    campoQuantidade.addEventListener("input", () => limparErro(campoQuantidade));
    campoPersonalizacao.addEventListener("input", () => limparErro(campoPersonalizacao));
    campoData.addEventListener("change", () => limparErro(campoData));

    // Verifica os campos antes de enviar
    formulario.addEventListener("submit", function(event) {
        let formularioValido = true;

        // Limpa os avisos anteriores
        [
            campoNome,
            campoTelefone,
            campoProduto,
            campoQuantidade,
            campoPersonalizacao,
            campoData
        ].forEach(limparErro);

        // Valida o nome
        if (campoNome.value.trim().length < 5) {
            mostrarErro(campoNome, "Digite seu nome completo, com pelo menos 5 caracteres.");
            formularioValido = false;
        }

        // Valida o telefone
        const telefoneNumeros = campoTelefone.value.replace(/\D/g, "");

        if (telefoneNumeros.length !== 11) {
            mostrarErro(campoTelefone, "Digite um telefone com DDD e 11 números.");
            formularioValido = false;
        }

        // Valida o produto
        if (campoProduto.value === "") {
            mostrarErro(campoProduto, "Selecione um produto.");
            formularioValido = false;
        }

        // Valida a quantidade
        const quantidade = Number(campoQuantidade.value);

        if (!Number.isInteger(quantidade) || quantidade < 1 || quantidade > 100) {
            mostrarErro(campoQuantidade, "Digite uma quantidade inteira de 1 a 100.");
            formularioValido = false;
        }

        // Valida a personalização
        if (campoPersonalizacao.value === "") {
            mostrarErro(campoPersonalizacao, "Descreva como gostaria que fosse a personalização do produto.");
            formularioValido = false;
        }

        // Valida a data
        if (campoData.value === "") {
            mostrarErro(campoData, "Selecione uma data desejada.");
            formularioValido = false;
        } else {
            const hoje = new Date();
            hoje.setHours(0, 0, 0, 0);

            const dataSelecionada = new Date(campoData.value + "T00:00:00");

            if (dataSelecionada < hoje) {
                mostrarErro(campoData, "A data desejada não pode estar no passado.");
                formularioValido = false;
            }
        }

        // Impede o envio se houver algum erro
        if (!formularioValido) {
            event.preventDefault();
        }
    });
}




